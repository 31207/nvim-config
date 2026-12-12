-- mini插件集成了很多功能
vim.pack.add({
    { src = "https://github.com/nvim-mini/mini.nvim" },
})


-- 简易的文件管理
require("mini.files").setup({
    windows = {
        preview = true,
        width_focus = 35,
        width_nofocus = 15,
        width_preview = 35,
    },
    options = {
        permanent_delete = false,
    },
})

vim.keymap.set("n", "<Space>e", function()
    require("mini.files").open(
        vim.api.nvim_buf_get_name(0),
        false
    )
end, {
    desc = "Open floating file explorer",
})

require("mini.files").setup({
    mappings = {
        close = "q",

        -- 进入目录 / 打开文件
        go_in = "<CR>",
        go_in_plus = "<CR>",

        -- 返回上一级目录
        go_out = "<Left>",
        go_out_plus = "H",

        -- 其他操作
        mark_goto = "'",
        mark_set = "m",
        reset = "<BS>",
        reveal_cwd = "@",
        show_help = "g?",
        synchronize = "=",
        trim_left = "<",
        trim_right = ">",

    },

    windows = {
        preview = true,
        width_focus = 35,
        width_nofocus = 15,
        width_preview = 35,
    },

    options = {
        permanent_delete = false,
    },
})

-- 给常用功能加上一些平滑的动效
-- local animate = require("mini.animate")
-- animate.setup({
--     cursor = {
--         enable = false, -- 不动画光标
--     },
--     scroll = {
--         enable = true,
--         timing = animate.gen_timing.linear({
--             duration = 180,
--             unit = "total",
--         }),
--         subscroll = animate.gen_subscroll.equal({
--             max_output_steps = 100,
--         }),
--     },
--     resize = {
--         enable = false,
--     },
--     open = {
--         enable = false,
--     },
--     close = {
--         enable = false,
--     },
-- })
