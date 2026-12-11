return {
    {
        "olimorris/codecompanion.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionCmd" },
        keys = {
            -- Chat
            { "<leader>ac", "<cmd>CodeCompanionChat Toggle<cr>", desc = "AI Chat (toggle)" },

            -- Inline assistant (writes/edits directly in buffer)
            { "<leader>ai", "<cmd>CodeCompanion<cr>",            desc = "AI Inline" },

            -- Send selection to chat
            { "<leader>as", "<cmd>CodeCompanionChat Add<cr>",    mode = "v",               desc = "AI Send selection" },
        },
        opts = function()
            -- Local Ollama models on ARCH, Copilot everywhere else (WORK/WIN).
            -- Inside a chat buffer, press `ga` to switch adapter/model on the fly.
            local is_arch = require("ragingpenguin.environment").current_env == "ARCH"
            return {
                interactions = {
                    chat = {
                        adapter = is_arch and { name = "ollama", model = "llama3.1:8b" } or "copilot",
                    },
                    inline = {
                        adapter = is_arch and { name = "ollama", model = "qwen2.5-coder:7b" } or "copilot",
                    },
                },
            }
        end,
    },

    -- Only used to sign in to Copilot (`:Copilot auth`), which writes the token
    -- CodeCompanion reads from ~/AppData/Local/github-copilot/apps.json.
    -- Ghost-text suggestions are off; set suggestion.enabled = true if you want them.
    {
        "zbirenbaum/copilot.lua",
        cond = require("ragingpenguin.environment").current_env ~= "ARCH",
        cmd = "Copilot",
        event = "InsertEnter",
        opts = {
            suggestion = { enabled = false },
            panel = { enabled = false },
        },
    },

    {
        "folke/trouble.nvim",
        opts = {}, -- for default options, refer to the configuration section for custom setup.
        cmd = "Trouble",
        keys = {
            {
                "<leader>xx",
                "<cmd>Trouble diagnostics toggle<cr>",
                desc = "Diagnostics (Trouble)",
            },
            {
                "<leader>xX",
                "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
                desc = "Buffer Diagnostics (Trouble)",
            },
            {
                "<leader>cs",
                "<cmd>Trouble symbols toggle focus=false<cr>",
                desc = "Symbols (Trouble)",
            },
            {
                "<leader>cl",
                "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
                desc = "LSP Definitions / references / ... (Trouble)",
            },
            {
                "<leader>xL",
                "<cmd>Trouble loclist toggle<cr>",
                desc = "Location List (Trouble)",
            },
            {
                "<leader>xf",
                "<cmd>Trouble qflist toggle<cr>",
                desc = "Quickfix List (Trouble)",
            },
        },
    },
    {
        "NeogitOrg/neogit",
        dependencies = {
            "nvim-lua/plenary.nvim",  -- required
            "sindrets/diffview.nvim", -- optional - Diff integration

            -- Only one of these is needed.
            "nvim-telescope/telescope.nvim", -- optional
            "ibhagwan/fzf-lua",              -- optional
            "echasnovski/mini.pick",         -- optional
        },
        config = true
    },

    {
        { -- Add indentation guides even on blank lines
            'lukas-reineke/indent-blankline.nvim',
            -- Enable `lukas-reineke/indent-blankline.nvim`
            -- See `:help ibl`
            main = 'ibl',
            opts = {},
        },
    },
    {
        'nvim-neo-tree/neo-tree.nvim',
        version = '*',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-tree/nvim-web-devicons', -- not strictly required, but recommended
            'MunifTanjim/nui.nvim',
        },
        cmd = 'Neotree',
        keys = {
            { '\\', ':Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
        },
        opts = {
            filesystem = {
                window = {
                    mappings = {
                        ['\\'] = 'close_window',
                    },
                },
            },
        },
    },
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.2',
        dependencies = { { 'nvim-lua/plenary.nvim' } }
    },
    {
        'folke/tokyonight.nvim',
        name = 'tokyonight',
        config = function()
            vim.cmd('colorscheme tokyonight')
        end
    },
    {
        "mfussenegger/nvim-dap",
    },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" }
    },
    {
        "theHamsta/nvim-dap-virtual-text",
        dependencies = { "mfussenegger/nvim-dap" },
    },
    {
        "jay-babu/mason-nvim-dap.nvim",
        dependencies = { "williamboman/mason.nvim", "mfussenegger/nvim-dap" },
        config = function()
            require("mason-nvim-dap").setup({
                ensure_installed = { "js" },
                automatic_installation = true,
            })
        end,
    },
    {
        "Joakker/lua-json5",
        build = "./install.sh",
    },
    { 'laytan/cloak.nvim' },
    { 'lukas-reineke/lsp-format.nvim' },
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'main',
        lazy = false,
        build = ':TSUpdate',
    },
    { "ellisonleao/dotenv.nvim" },
    {
        'theprimeagen/harpoon',
        branch = 'harpoon2',
        dependencies = { 'nvim-lua/plenary.nvim' },
    },
    { 'mbbill/undotree' },
    {
        'VonHeikemen/lsp-zero.nvim',
        branch = 'v3.x',
        dependencies = {
            { 'neovim/nvim-lspconfig' },             -- Required
            { 'williamboman/mason.nvim' },           -- Optional
            { 'williamboman/mason-lspconfig.nvim' }, -- Optional
            { 'hrsh7th/nvim-cmp' },                  -- Required
            { 'hrsh7th/cmp-buffer' },
            { 'hrsh7th/cmp-path' },
            { 'hrsh7th/cmp-nvim-lsp' }, -- Required
            { 'hrsh7th/cmp-nvim-lua' }, -- Required
            { 'L3MON4D3/LuaSnip' },     -- Required
            { 'saadparwaiz1/cmp_luasnip' },
            { 'rafamadriz/friendly-snippets' },
            { 'elentok/format-on-save.nvim' },
        }
    },
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' }
    },

    -- Startup dashboard with ASCII art
    {
        'goolord/alpha-nvim',
        event = 'VimEnter',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            local alpha = require('alpha')
            local dashboard = require('alpha.themes.dashboard')

            -- Swap this out for any ASCII art you like (one string per line)
            dashboard.section.header.val = {
                [[                .--.                  ]],
                [[               |▼_▼ |   GRRR!!        ]],
                [[               |:_/ |  /              ]],
                [[              //   \ \                ]],
                [[             (|     | )               ]],
                [[            /'\_   _/`\               ]],
                [[            \___)=(___/               ]],
                [[                                      ]],
                [[   ╦═╗╔═╗╔═╗╦╔╗╔╔═╗  ╔═╗╔═╗╔╗╔╔═╗╦ ╦╦╔╗╔]],
                [[   ╠╦╝╠═╣║ ╦║║║║║ ╦  ╠═╝║╣ ║║║║ ╦║ ║║║║║]],
                [[   ╩╚═╩ ╩╚═╝╩╝╚╝╚═╝  ╩  ╚═╝╝╚╝╚═╝╚═╝╩╝╚╝]],
            }
            dashboard.section.header.opts.hl = 'Function'

            dashboard.section.buttons.val = {
                dashboard.button('f', '  Find file', '<cmd>Telescope find_files<CR>'),
                dashboard.button('r', '  Recent files', '<cmd>Telescope oldfiles<CR>'),
                dashboard.button('g', '  Live grep', '<cmd>Telescope live_grep<CR>'),
                dashboard.button('n', '  New file', '<cmd>ene <BAR> startinsert<CR>'),
                dashboard.button('l', '󰒲  Lazy', '<cmd>Lazy<CR>'),
                dashboard.button('q', '  Quit', '<cmd>qa<CR>'),
            }

            dashboard.section.footer.val = 'Stay angry. Write code.'
            dashboard.section.footer.opts.hl = 'Comment'

            alpha.setup(dashboard.config)
        end,
    },
}
