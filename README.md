# Zed config

Мои настройки [Zed](https://zed.dev) для Windows, вынесенные в dotfiles.

## Что внутри

| Файл | Куда ставится | Что это |
|---|---|---|
| `zed/settings.json` | `%APPDATA%\Zed\settings.json` | Глобальные настройки редактора |
| `zed/AGENTS.md` | `%APPDATA%\Zed\AGENTS.md` | Глобальные инструкции для AI-агента (стиль commit-сообщений) |
| `zed/extensions.txt` | — | Список расширений (ставятся через `zed: extensions`) |
| `install.ps1` | — | Установка настроек на новую машину |

## Установка

```powershell
git clone https://github.com/<username>/zed-config.git
cd zed-config
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Скрипт делает бэкап текущих настроек (`*.bak-<дата>`) и копирует новые в `%APPDATA%\Zed`.

Дальше вручную:

1. Открыть `zed: extensions` и установить расширения из `zed/extensions.txt`.
2. Установить шрифт [JetBrains Mono](https://www.jetbrains.com/lp/mono/) (в настройках он указан как `JetBrains Mono`).
3. Запустить Discord, если нужен Discord Rich Presence.

## Что настроено

- **Тема:** Tokyo Night (dark) / Tokyo Night Light (light), расширение `tokyo-night`.
- **Шрифт:** JetBrains Mono 15px, лигатуры (`calt` Zed включает на Windows сам).
- **Inlay hints:** типы, параметры, цепочки вызовов; плюс `inlayHints` для rust-analyzer.
- **Rust:** `languages.Rust.enable_language_server: true`, `session.trust_all_worktrees: true`.
- **Автосохранение:** через 1 с после остановки ввода.
- **Миникарта:** всегда.
- **Кеймап:** VSCode.
- **Discord Rich Presence:** расширение `discord-presence` (LSP-бинарник скачивается автоматически).

## Полезно знать

- На Windows у Zed нет CLI для установки расширений — только через UI (`zed: extensions`).
- `discord-presence` и `tokyo-night` можно поставить и вручную: скачать пакет из реестра `https://api.zed.dev/extensions/<id>/download` и распаковать в `%LOCALAPPDATA%\Zed\extensions\installed\<id>`.
- Без установленного JetBrains Mono Zed откатится на дефолтный шрифт, остальное продолжит работать.
