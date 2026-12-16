local gl = require('gitlinker')

gl.setup({
    add_current_line_on_normal_mode = false
})

local function git_range_url(opts)
    opts = opts or {}
    local add_current_line_on_normal_mode = opts.add_current_line_on_normal_mode or false
    local in_browser = opts.in_browser or false
    local mode = opts.mode or 'n'

    local action_callback = opts.action_callback
        or (in_browser and gl.actions.open_in_browser or nil)

    return function()
        gl.get_buf_range_url(mode,
            { add_current_line_on_normal_mode = add_current_line_on_normal_mode, action_callback = action_callback })
    end
end

vim.keymap.set('n', '<leader>gw',
    git_range_url({ in_browser = true, mode = 'n' }), { silent = true, desc = "web" })
vim.keymap.set('v', '<leader>gw',
    git_range_url({ in_browser = true, mode = 'v' }), { silent = true, desc = "web" })
-- the default gy for visual mode is fine, but in normal mode I don't want a line number
vim.keymap.set('n', '<leader>gy',
    git_range_url({ mode = 'n' }), { silent = true, desc = "web" })
vim.keymap.set('n', '<leader>gY',
    gl.get_repo_url, { silent = true, desc = "copy repo url" })
vim.keymap.set('n', '<leader>gW',
    function() gl.get_repo_url({ action_callback = gl.actions.open_in_browser }) end,
    { silent = true, desc = "open repo url" })
