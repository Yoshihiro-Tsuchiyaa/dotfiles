local group = vim.api.nvim_create_augroup("MyLocalSetting", {
  clear = true,
})

local function set_format(encoding, format)
  return function()
    vim.opt_local.fileencoding = encoding
    vim.opt_local.fileformat = format
  end
end

-- cmd / bat / vbs / doskey : CP932 + CRLF
vim.api.nvim_create_autocmd(
  { "BufReadPost", "BufNewFile", "BufWritePre" },
  {
    group = group,
    pattern = { "*.cmd", "*.bat", "*.vbs", "*.doskey" },
    callback = set_format("cp932", "dos"),
  }
)

-- PowerShell : UTF-8 + CRLF
vim.api.nvim_create_autocmd(
  { "BufReadPost", "BufNewFile", "BufWritePre" },
  {
    group = group,
    pattern = "*.ps1",
    callback = set_format("utf-8", "dos"),
  }
)

