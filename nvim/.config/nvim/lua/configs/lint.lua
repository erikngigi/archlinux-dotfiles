local lint = require("lint")

lint.linters_by_ft = {
    ansible = { "ansible_lint" },
    dockerfile = { "hadolint" },
    html = { "htmlhint" },
    htmldjango = { "djlint" },
    json = { "jsonlint" },
    lua = { "luacheck" },
    make = { "checkmake" },
    markdown = { "proselint" },
    -- python = { "ruff", "mypy" },
    python = { "mypy" },
    scss = { "stylelint" },
    sh = { "shellcheck" },
    systemd = { "systemdlint" },
    tex = { "vale" },
    yaml = { "yamllint" },
    zsh = { "shellcheck" },
}

-- Point mypy at the active venv instead of Mason's isolated one
local function venv_python()
    local venv = os.getenv("VIRTUAL_ENV")
    if venv then
        return venv .. "/bin/python"
    end
    return vim.fn.exepath("python3")
end

lint.linters.checkmake.args = {
    unpack(lint.linters.checkmake.args),
    "--config=" .. vim.fn.expand("~/.config/checkmake/checkmake.ini"),
}

lint.linters.hadolint.args = {
    unpack(lint.linters.hadolint.args),
    "--failure-threshold=warning",
    "--ignore=DL3008,DL3009", -- ignore specific rules
}

lint.linters.luacheck.args = {
    unpack(lint.linters.luacheck.args),
    "--globals",
    "love",
    "vim",
}

lint.linters.mypy.args = {
    "--show-column-numbers",
    "--show-error-end",
    "--hide-error-codes",
    "--hide-error-context",
    "--no-color-output",
    "--no-error-summary",
    "--no-pretty",
    "--python-executable",
    venv_python(),
}

-- lint.linters.ruff.args = {
--     "check",
--     "--no-fix",
--     "--stdin-filename",
--     function()
--         return vim.api.nvim_buf_get_name(0)
--     end,
--     "-",
-- }

lint.linters.shellcheck.args = {
    unpack(lint.linters.shellcheck.args),
    "--severity=style",
    "--enable=all",
}

lint.linters.systemdlint = {
    name = "systemdlint",
    cmd = "systemdlint",
    stdin = false,
    args = {
        "--messageformat={path}:{line}:{severity}:{msg}",
    },
    stream = "stderr",
    ignore_exitcode = true,
    parser = require("lint.parser").from_errorformat("%f:%l:%t%*[^:]:%m", {
        source = "systemdlint",
        severity = {
            e = vim.diagnostic.severity.ERROR,
            w = vim.diagnostic.severity.WARN,
            i = vim.diagnostic.severity.INFO,
        },
    }),
}

lint.linters.vale.args = {
    "--config=" .. vim.fn.expand("~/.config/vale/.vale.ini"),
    "--output=JSON",
}

lint.linters.yamllint.args = {
    unpack(lint.linters.yamllint.args),
    "-d",
    "{extends: default, rules: {document-start: disable}}",
}
