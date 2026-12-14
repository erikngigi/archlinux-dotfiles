local options = {
    formatters_by_ft = {
        css = { "prettier" },
        dockerfile = { "dockerfmt" },
        hcl = { "terraform_fmt" },
        html = { "prettier" },
        htmldjango = { "djlint" },
        json = { "prettier" },
        lua = { "stylua" },
        make = { "mbake" },
        markdown = { "prettier" },
        nginx = { "nginxfmt" },
        python = {
            "ruff_organize_imports",
            "ruff_fix",
            "ruff_format",
        },
        scss = { "prettier" },
        sh = { "shfmt" },
        terraform = { "terraform_fmt" },
        ["terraform-vars"] = { "terraform_fmt" },
        tex = { "tex-fmt" },
        toml = { "taplo" },
        tf = { "terraform_fmt" },
        ansible = { "prettier" },
        yaml = { "yamlfmt" },
        zsh = { "shfmt" },
    },
    formatters = {
        dockerfmt = {
            command = "dockerfmt",
            prepend_args = {
                "-i",
                "4",
            },
            stdin = true,
        },
        mbake = {
            command = "mbake",
            args = { "format", "$FILENAME" },
            stdin = false,
        },
        prettier = {
            prepend_args = {
                "--config",
                vim.fn.expand("~/.config/prettier/.prettierrc.yml"),
            },
        },
        shfmt = {
            prepend_args = {
                "-i",
                "2",
                "-bn",
                "-ci",
            },
        },
        ["tex-fmt"] = {
            -- Force conform to use your global config if needed
            args = { "--config", vim.fn.expand("~/.config/tex-fmt/tex-fmt.toml"), "$FILENAME" },
            stdin = false,
        },
        yamlfmt = {
            prepend_args = {
                "-conf",
                vim.fn.expand("~/.config/yamlfmt/.yamlfmt.yml"),
            },
        },
    },
    format_on_save = {
        -- These options will be passed to conform.format()
        timeout_ms = 5000,
        lsp_format = "fallback",
    },
}

return options
