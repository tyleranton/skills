-- Run with nvim -l. Only the disposable editor receives navigation keys.
local fn = vim.fn
local editor = fn.exepath("nvim") -- Preserve project wrappers, including Nix environments.
local helper = fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h") .. "/locations.lua"
local usage = "Usage: nvim -l tour.lua [--check | --server ADDRESS] FILE [-- TERMINAL ARGS...]"
local check = arg[1] == "--check"
local address = arg[1] == "--server" and arg[2] or nil
local path = arg[address and 3 or check and 2 or 1]

local function read(pathname)
  return table.concat(fn.readfile(pathname), "\n")
end

local function remote(channel, code, ...)
  return vim.rpcrequest(channel, "nvim_exec_lua", code, { ... })
end

local function connect(socket)
  local ch = fn.sockconnect("pipe", socket, { rpc = true })
  assert(ch > 0, "Cannot connect to " .. socket)
  return ch
end

-- Snapshot only modified targets. The real editor keeps its buffers untouched.
local snapshot = [[
  local result = {}
  for _, file in ipairs(...) do
    local b = vim.fn.bufnr(file)
    if b > 0 and vim.api.nvim_buf_is_loaded(b) and vim.bo[b].modified then
      result[file] = vim.api.nvim_buf_get_lines(b, 0, -1, false)
    end
  end
  return result
]]

local function validate(items, server)
  assert(vim.islist(items) and #items > 0, "Expected a nonempty JSON array")
  local files = {}
  for i, item in ipairs(items) do
    local prefix = "Stop " .. i .. ": "
    assert(type(item) == "table" and type(item.filename) == "string"
      and item.filename:sub(1, 1) == "/", prefix .. "expected absolute filename")
    assert(type(item.text) == "string" and item.text:find("%S")
      and not item.text:find("[\r\n]"), prefix .. "expected one line of text")
    for key in pairs(item) do
      assert(key == "filename" or key == "lnum" or key == "col" or key == "text",
        prefix .. "unknown field " .. tostring(key))
    end
    files[item.filename] = true
  end
  local targets = vim.tbl_keys(files)
  local edits = server and remote(server, snapshot, targets) or {}
  local lines = {}
  local locations = {}
  for i, item in ipairs(items) do
    local file, line, col = item.filename, item.lnum, item.col == nil and 1 or item.col
    local prefix = ("Stop %d (%s): "):format(i, file)
    if not lines[file] then
      assert(edits[file] or fn.filereadable(file) == 1, prefix .. "unreadable file")
      lines[file] = edits[file] or fn.readfile(file)
    end
    local source = lines[file][line]
    assert(source, prefix .. "invalid line " .. tostring(line))
    assert(type(col) == "number" and col % 1 == 0 and col >= 1
      and col <= math.max(1, #source) and not source:sub(col, col):match("[\128-\191]"),
      prefix .. "invalid byte column")
    locations[i] = { filename = file, lnum = line, col = col, text = item.text }
  end
  return locations, edits, targets
end

-- Ask the editor what it actually displays, independently of the helper.
local inspect = [[
  local i, expected = ...
  local f, a = vim.fn, vim.api
  if f.getloclist(0, {idx=0}).idx ~= i then return "location index" end
  if f.bufnr(expected.filename) ~= f.bufnr() or f.line(".") ~= expected.lnum
    or f.col(".") ~= expected.col then return "cursor" end
  for key, cmd in pairs({ d = "lnext", f = "lprevious" }) do
    if not f.maparg(key, "n"):find(cmd, 1, true) then return "mapping " .. key end
  end
  for _, w in ipairs(a.nvim_tabpage_list_wins(0)) do
    if a.nvim_win_get_config(w).relative ~= "" then
      local text = a.nvim_buf_get_lines(a.nvim_win_get_buf(w), 0, 1, false)[1]
      if text == expected.text then return "" end
    end
  end
  return "annotation"
]]

local function verify(ch, items, i)
  local reason
  local ready = vim.wait(3000, function()
    reason = remote(ch, inspect, i, items[i])
    return reason == ""
  end, 25)
  assert(ready, ("Stop %d: could not verify %s"):format(i, reason or "editor"))
end

local function test(options, items, edits)
  local cmd = vim.list_extend({ editor, "--headless", "--embed", "--cmd", "set nomore" }, options)
  if not address then vim.list_extend(cmd, { "-S", helper }) end
  local ch = fn.jobstart(cmd, { rpc = true })
  assert(ch > 0, "Cannot start test editor")
  local ok, err = pcall(function()
    assert(vim.wait(5000, function()
      return remote(ch, "return vim.v.vim_did_enter") == 1
    end, 25), "Editor startup timed out")
    remote(ch, [[
      for file, lines in pairs(...) do
        local b = vim.fn.bufadd(file)
        vim.fn.bufload(b)
        vim.api.nvim_buf_set_lines(b, 0, -1, false, lines)
        vim.bo[b].modified = false
      end
    ]], edits)
    if address then
      remote(ch, read(helper), items)
    end
    verify(ch, items, 1)
    for i = 2, #items do
      vim.rpcrequest(ch, "nvim_input", "d")
      verify(ch, items, i)
    end
    for i = #items - 1, 1, -1 do
      vim.rpcrequest(ch, "nvim_input", "f")
      verify(ch, items, i)
    end
  end)
  fn.jobstop(ch)
  if not ok then error(err, 0) end
end

-- Keep the editor and its arguments separate from the terminal's launch prefix.
local function terminals()
  if arg[2] == "--" then return { vim.list_slice(arg, 3) } end
  local choices = {}
  if vim.env.TMUX then
    table.insert(choices, { "tmux", "new-window", "-c", fn.getcwd() })
  end
  if vim.env.DISPLAY or vim.env.WAYLAND_DISPLAY then
    local ghostty = { "ghostty", "+new-tab", "-e" }
    if vim.env.TERM_PROGRAM == "ghostty" then table.insert(choices, ghostty) end
    table.insert(choices, { "xdg-terminal-exec" })
    table.insert(choices, { "x-terminal-emulator", "-e" })
    if vim.env.TERM_PROGRAM ~= "ghostty" then table.insert(choices, ghostty) end
    if vim.env.DISPLAY then table.insert(choices, { "xterm", "-e" }) end
  end
  return choices
end

local function launch(options, items)
  local function fallback(reason)
    local cmd = { "env", "GUIDED_TOUR_ENTRIES=" .. fn.fnamemodify(path, ":p"), editor }
    vim.list_extend(cmd, options)
    vim.list_extend(cmd, { "-S", helper })
    error(reason .. "\nOpen in a terminal: " .. table.concat(vim.tbl_map(fn.shellescape, cmd), " "), 0)
  end
  local reason = "No automatic terminal available."
  for _, cmd in ipairs(terminals()) do
    if fn.executable(cmd[1]) == 1 then
      local socket = fn.tempname()
      vim.list_extend(cmd, { "env", "GUIDED_TOUR_ENTRIES=" .. vim.env.GUIDED_TOUR_ENTRIES, editor })
      vim.list_extend(cmd, options)
      vim.list_extend(cmd, { "--listen", socket, "-S", helper })
      -- A terminal may return success before the editor starts. Only retry on definite failure.
      local failed = false
      local job = fn.jobstart(cmd, {
        detach = true,
        on_exit = function(_, status) failed = status ~= 0 end,
      })
      if job > 0 then
        vim.wait(10000, function() return failed or vim.uv.fs_stat(socket) ~= nil end, 30)
        if vim.uv.fs_stat(socket) then
          verify(connect(socket), items, 1)
          return
        end
        if not failed then
          fallback("No response from " .. cmd[1] .. ". Check for an open tour before retrying.")
        end
      end
      reason = "Could not start " .. cmd[1]
    elseif arg[2] == "--" then
      reason = "Terminal unavailable: " .. cmd[1]
    end
  end
  fallback(reason)
end

local function main()
  local explicit = not address and not check and arg[2] == "--" and #arg >= 3
  assert((explicit or #arg == (address and 3 or check and 2 or 1))
    and path and path:sub(1, 2) ~= "--", usage)
  local server = address and connect(address)
  local items, edits, targets = validate(vim.json.decode(read(path)), server)
  -- Neovim owns this private directory and removes it on exit.
  vim.env.GUIDED_TOUR_ENTRIES = fn.tempname()
  fn.writefile({ vim.json.encode(items) }, vim.env.GUIDED_TOUR_ENTRIES)
  local options = { "-n", "-R", "-i", "NONE" }
  local ok, err = pcall(test, options, items, edits)
  if not ok then
    if server then error(err, 0) end
    print("Configured editor failed: " .. tostring(err) .. "\nRetrying with --clean")
    table.insert(options, "--clean")
    test(options, items, edits)
  end
  print(("Verified %d stop%s"):format(#items, #items == 1 and "" or "s"))
  if check then return end
  if server then
    assert(vim.deep_equal(edits, remote(server, snapshot, targets)), "Buffers changed during verification")
    remote(server, read(helper), items)
    verify(server, items, 1)
  else
    launch(options, items)
  end
  print("Opened tour at stop 1")
end

local ok, err = pcall(main)
if not ok then
  io.stderr:write(tostring(err) .. "\n")
  vim.cmd("cquit 1")
end
