# chatterino-chatlog

Chatterino plugin that opens a chat log page for a user in your browser.

Tested on Chatterino 7TV 2.5.6 DEBUG (commit e4c3787f2 modified).

## Install

Download the zip or tarball from the [latest release](https://github.com/natiT/chatterino-chatlog/releases/latest)
and extract it into your Chatterino plugin folder, or clone the repository:

1. Clone into your Chatterino plugin folder as `ChatLog` (skip if you downloaded a release):
   `git clone https://github.com/natiT/chatterino-chatlog ChatLog`
2. Enable it in Settings → Plugins.

The plugin folder must end up at:

- Linux: `~/.local/share/chatterino/Plugins/ChatLog`
- Windows: `%APPDATA%\Chatterino2\Plugins\ChatLog`
- macOS: `~/Library/Application Support/chatterino/Plugins/ChatLog`

## Usage

- `/chatlog-url https://example.com/search?username={user}` sets your URL using the username.
- `/chatlog-url https://example.com/search?username={userid}` sets your URL using the Twitch user ID.
- `/chatlog <user>` opens it.

The URL above is only an example. Replace it with the address of the chat logger you use,
in whatever format it expects, with `{user}` where the username goes, or `{userid}` for the Twitch user ID.
`{userid}` only works if the user has a message in the current channel view.

For a right-click entry on messages, add a command in Settings → Commands with
trigger `ChatLog`, command `/chatlog {user.name}` and "Show in Message Menu" checked.

You can also add it as a moderation button: Settings → Moderation → Moderation buttons,
add the action `/chatlog {user.name}`. The button shows up in moderation mode, in channels you moderate.

## License

MIT
