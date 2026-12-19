local function diff_split_picker(vertical)
  Snacks.picker.files({
    title = vertical and "Select File to Diff (Vertical)" or "Select File to Diff (Horizontal)",
    confirm = function(picker, item)
      picker:close()
      if item and (item.path or item.file) then
        local target = item.path or item.file
        local cmd = vertical and "vertical diffsplit " or "diffsplit "
        vim.cmd(cmd .. vim.fn.fnameescape(target))
      end
    end,
  })
end

return {
  {
    "folke/snacks.nvim",
    keys = {
      -- Core and terminal
      { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
      { "<leader>lg", function() Snacks.lazygit() end, desc = "Lazygit" },
      { "<leader>tt", function() Snacks.terminal.toggle() end, desc = "Toggle Terminal" },
      { "<leader>S", false },
      { "<leader>sW", false, mode = { "n", "x" } },
      { "<leader>sp", false },

      -- Git pickers
      { "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
      { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
      { "<leader>gL", function() Snacks.picker.git_log_line() end, desc = "Git Log Line" },
      { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
      { "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
      { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (Hunks)" },
      { "<leader>gf", function() Snacks.picker.git_log_file() end, desc = "Git Log File" },

      -- GitHub pickers
      { "<leader>gi", function() Snacks.picker.gh_issue() end, desc = "GitHub Issues (open)" },
      { "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, desc = "GitHub Issues (all)" },
      { "<leader>gp", function() Snacks.picker.gh_pr() end, desc = "GitHub Pull Requests (open)" },
      { "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, desc = "GitHub Pull Requests (all)" },

      -- Diagnostics
      { "<leader>dd", function() Snacks.picker.diagnostics() end, desc = "Project Diagnostics" },
      { "<leader>db", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },

      -- LSP call hierarchy
      { "gai", function() Snacks.picker.lsp_incoming_calls() end, desc = "LSP Incoming Calls" },
      { "gao", function() Snacks.picker.lsp_outgoing_calls() end, desc = "LSP Outgoing Calls" },

      -- Diff split
      { "<leader>dfh", function() diff_split_picker(false) end, desc = "Horizontal Diff Split" },
      { "<leader>dfv", function() diff_split_picker(true) end, desc = "Vertical Diff Split" },
    },
  },
  {
    "akinsho/bufferline.nvim",
    keys = {
      { "<leader>bj", "<cmd>BufferLinePick<cr>", desc = "Pick Buffer" },
    },
  },
  {
    "MagicDuck/grug-far.nvim",
    keys = {
      {
        "<leader>S",
        function()
          require("grug-far").toggle_instance({
            instanceName = "far",
            staticTitle = "Search and Replace",
          })
        end,
        desc = "Toggle Search and Replace",
      },
      {
        "<leader>sW",
        function()
          require("grug-far").open({
            transient = true,
            prefills = { search = vim.fn.expand("<cword>") },
          })
        end,
        desc = "Search Current Word in Grug-Far",
      },
      {
        "<leader>sW",
        function()
          require("grug-far").with_visual_selection({ transient = true })
        end,
        mode = "x",
        desc = "Search Selection in Grug-Far",
      },
      {
        "<leader>sp",
        function()
          require("grug-far").open({
            transient = true,
            prefills = {
              search = vim.fn.expand("<cword>"),
              paths = vim.fn.expand("%"),
            },
          })
        end,
        desc = "Search Current File in Grug-Far",
      },
    },
  },
  {
    "mikavilpas/yazi.nvim",
    cmd = "Yazi",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>yy", "<cmd>Yazi<cr>", mode = { "n", "v" }, desc = "Open Yazi at Current File" },
      { "<leader>yw", "<cmd>Yazi cwd<cr>", desc = "Open Yazi in CWD" },
      { "<leader>ys", "<cmd>Yazi toggle<cr>", desc = "Resume Last Yazi Session" },
    },
    opts = {
      enable_mouse_support = true,
      yazi_floating_window_border = "rounded",
    },
  },
  {
    "sindrets/diffview.nvim",
    cmd = {
      "DiffviewOpen",
      "DiffviewClose",
      "DiffviewToggleFiles",
      "DiffviewFocusFiles",
      "DiffviewRefresh",
      "DiffviewFileHistory",
    },
    keys = {
      { "<leader>dvo", "<cmd>DiffviewOpen<cr>", desc = "Open Diffview" },
      { "<leader>dvc", "<cmd>DiffviewClose<cr>", desc = "Close Diffview" },
      { "<leader>dvh", "<cmd>DiffviewFileHistory<cr>", desc = "File History" },
    },
  },
  {
    "folke/which-key.nvim",
    opts = function(_, opts)
      opts.spec = opts.spec or {}
      vim.list_extend(opts.spec, {
        { "<leader>d", group = "diagnostics/diff" },
        { "<leader>df", group = "diff split" },
        { "<leader>dv", group = "diffview" },
        { "<leader>l", group = "lazy" },
        { "<leader>t", group = "tab/terminal" },
        { "<leader>y", group = "yazi" },
      })
    end,
  },
}
