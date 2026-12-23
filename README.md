# chatterino-chatlog

Chatterino plugin that opens a chat log page for a user in your browser.

## Install

1. Clone into your Chatterino plugin folder as `ChatLog`:
   `git clone https://github.com/natiT/chatterino-chatlog ChatLog`
2. Enable it in Settings → Plugins.

## Usage

- `/chatlog-url https://example.com/search?username={user}` sets your URL.
- `/chatlog <user>` opens it.

For a right-click entry on messages, add a command in Settings → Commands with
trigger `ChatLog`, command `/chatlog {user.name}` and "Show in Message Menu" checked.

## License

MIT
