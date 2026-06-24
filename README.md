# Autorun PowerShell — Cursor Agent в Visual Studio

Скрипт автоматически запускает Cursor CLI (`agent --continue`) при открытии терминала PowerShell внутри Visual Studio.

## Требования

- Visual Studio 2022 / 2026 с встроенным терминалом (`View` → `Terminal`)
- Установленный Cursor CLI

Установка Cursor CLI (если ещё не установлен):

```powershell
irm 'https://cursor.com/install?win32=true' | iex
```

Проверка:

```powershell
agent --version
```

## Подключение

1. Откройте PowerShell profile:

   ```powershell
   notepad $PROFILE
   ```

   Если файл не существует, создайте его:

   ```powershell
   New-Item -Path $PROFILE -ItemType File -Force
   notepad $PROFILE
   ```

2. Скопируйте содержимое файла `Start-CursorAgentInVs.ps1` и вставьте его в конец profile:

   ```powershell
   if ($env:VisualStudioVersion -and -not $env:CURSOR_AGENT_STARTED) {
       $env:CURSOR_AGENT_STARTED = '1'

       if (Get-Command agent -ErrorAction SilentlyContinue) {
           agent --continue
       } else {
           Write-Warning "Cursor CLI 'agent' не найден в PATH. Установите: irm 'https://cursor.com/install?win32=true' | iex"
       }
   }
   ```

3. Сохраните profile и перезапустите Visual Studio.

## Как это работает

- Скрипт срабатывает только если задана переменная `$env:VisualStudioVersion` (терминал Visual Studio / Developer PowerShell).
- Запуск выполняется один раз за сессию терминала (флаг `$env:CURSOR_AGENT_STARTED`).
- Команда `agent --continue` продолжает последнюю сессию Cursor CLI.

## Проверка

1. Запустите Visual Studio с solution.
2. Откройте `View` → `Terminal`.
3. Должен автоматически запуститься `agent --continue`.

Если agent не стартует, проверьте в терминале VS:

```powershell
$env:VisualStudioVersion
Get-Command agent
```

## Отключение

Удалите или закомментируйте вставленный блок кода в `$PROFILE`.
