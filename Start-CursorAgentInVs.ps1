if ($env:VisualStudioVersion -and -not $env:CURSOR_AGENT_STARTED) {
    $env:CURSOR_AGENT_STARTED = '1'

    if (Get-Command agent -ErrorAction SilentlyContinue) {
        agent --continue
    } else {
        Write-Warning "Cursor CLI 'agent' не найден в PATH. Установите: irm 'https://cursor.com/install?win32=true' | iex"
    }
}
