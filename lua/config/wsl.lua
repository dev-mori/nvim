-- WSL 用クリップボード連携（Mac 側にはないファイル）
if vim.fn.has("wsl") == 0 then return end

local ps = "/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe"
local copy = { ps, "-NoProfile", "-NonInteractive", "-Command",
  "[Console]::InputEncoding=[Text.Encoding]::UTF8; Set-Clipboard -Value ([Console]::In.ReadToEnd())" }
local paste = { "sh", "-c", ps .. " -NoProfile -NonInteractive -Command '[Console]::OutputEncoding=[Text.Encoding]::UTF8; Get-Clipboard -Raw' | tr -d '\\r'" }

vim.g.clipboard = {
  name = "wsl-powershell",
  copy = { ["+"] = copy, ["*"] = copy },
  paste = { ["+"] = paste, ["*"] = paste },
  cache_enabled = 0,
}
