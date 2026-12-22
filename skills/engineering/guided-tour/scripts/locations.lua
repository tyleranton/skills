-- RPC supplies entries directly. A fresh terminal starts with -S and a data path.
local items = ...
local api, fn = vim.api, vim.fn
if items == nil then
  local path = assert(vim.env.GUIDED_TOUR_ENTRIES, "Missing guided tour entries")
  vim.env.GUIDED_TOUR_ENTRIES = nil
  items = vim.json.decode(table.concat(fn.readfile(path), "\n"))
else
  vim.cmd.tabnew()
end
assert(#items > 0, "No locations")
local win = api.nvim_get_current_win()
fn.setloclist(win, {}, " ", { title = "Guided tour", items = items })
local id = fn.getloclist(win, { id = 0 }).id
local group = api.nvim_create_augroup("GuidedTour" .. win, {})
local float, mark
local mapped
local saved = {}
local keys = { f = "lprevious", d = "lnext" }

-- Neovim has buffer-local mappings, so release them even when switching
-- windows that display the very same buffer.
local function unbind()
  if mapped and api.nvim_buf_is_valid(mapped) then
    for _, m in ipairs(api.nvim_buf_get_keymap(mapped, "n")) do
      if keys[m.lhs] and m.desc == group .. ":tour:" .. m.lhs then
        vim.keymap.del("n", m.lhs, { buffer = mapped })
        if saved[m.lhs] then
          api.nvim_buf_call(mapped, function() fn.mapset("n", false, saved[m.lhs]) end)
        end
      end
    end
  end
  mapped = nil
  saved = {}
end

local function bind()
  if mapped or api.nvim_get_current_win() ~= win then return end
  local list = fn.getloclist(win, { id = 0, idx = 0, items = 0 })
  local item = list.items[list.idx]
  if list.id ~= id or not item or item.bufnr ~= api.nvim_get_current_buf() then return end
  for key in pairs(keys) do
    local previous = fn.maparg(key, "n", false, true)
    if previous.buffer == 1 then saved[key] = previous end
  end
  mapped = item.bufnr
  for key, command in pairs(keys) do
    vim.keymap.set("n", key, "<Cmd>silent! " .. command .. "<CR>", {
      buffer = mapped, nowait = true, desc = group .. ":tour:" .. key,
    })
  end
end

local function clear()
  if float and api.nvim_win_is_valid(float) then api.nvim_win_close(float, true) end
  if mark and api.nvim_win_is_valid(win) then fn.matchdelete(mark, win) end
  float, mark = nil, nil
end

local function annotate()
  if not api.nvim_win_is_valid(win) or api.nvim_get_current_win() ~= win then return end
  clear()
  local list = fn.getloclist(win, { id = 0, idx = 0, items = 0 })
  local item = list.items[list.idx]
  if list.id ~= id or not item or item.bufnr ~= api.nvim_get_current_buf() then
    unbind()
    return
  end
  if item.lnum ~= fn.line(".") then return end
  vim.cmd("normal! zz")
  mark = fn.matchaddpos("Visual", { item.lnum })
  local title = (" %d/%d "):format(list.idx, #list.items)
  if mapped then title = title .. " f back · d next " end
  -- Neovim chooses a side before subtracting the two border rows.
  local width = math.min(68, math.max(10, api.nvim_win_get_width(win) - 6))
  local rows = math.ceil(fn.strdisplaywidth(item.text) / width) + 2
  local _, popup = vim.lsp.util.open_floating_preview({ item.text }, "plaintext", {
    anchor_bias = fn.winline() > rows and "above" or "below",
    border = "rounded", title = title, focusable = false, wrap = true,
    max_width = width,
    close_events = { "BufLeave", "WinLeave", "InsertEnter" },
  })
  float = popup
end

local function refresh()
  if api.nvim_get_current_win() == win then
    bind()
    vim.schedule(annotate)
  end
end
api.nvim_create_autocmd({ "CursorMoved", "BufEnter", "WinEnter" }, { group = group, callback = refresh })
api.nvim_create_autocmd("QuickFixCmdPost", { group = group, pattern = "l*", callback = refresh })
api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, { group = group, callback = function()
  if api.nvim_get_current_win() == win then
    unbind()
    clear()
  end
end })
api.nvim_create_autocmd("WinClosed", { group = group, pattern = tostring(win), callback = function()
  unbind()
  clear()
  api.nvim_del_augroup_by_id(group)
end })
vim.cmd.lfirst()
refresh()
