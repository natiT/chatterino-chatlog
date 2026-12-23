# chatterino-chatlog

Chatterino plugin that opens a chat log page for a user in your browser.

Tested on Chatterino 7TV 2.5.6 DEBUG (commit e4c3787f2 modified).

## Install

1. Get the plugin into your Chatterino plugin folder, either way works:
   - Download the zip or tarball from the [latest release](https://github.com/natiT/chatterino-chatlog/releases/latest)
     and extract it there.
   - Or clone it there: `git clone https://github.com/natiT/chatterino-chatlog ChatLog`
2. Check that the folder ended up at:
   - Linux: `~/.local/share/chatterino/Plugins/ChatLog`
   - Windows: `%APPDATA%\Chatterino2\Plugins\ChatLog`
   - macOS: `~/Library/Application Support/chatterino/Plugins/ChatLog`
3. Restart Chatterino, open Settings → Plugins, check "Enable plugins" and click "Enable" on ChatLog.

## Set your URL (once)

Type this into the **chat input box** of any channel, like a normal message, and press Enter:

```
/chatlog-url https://example.com/search?username={user}
```

Replace the example address with the chat logger you use, and keep one placeholder where the user goes:

| Placeholder | Replaced with | Works for |
| --- | --- | --- |
| `{user}` | username | any username |
| `{userid}` | Twitch user ID | only users with a message in the current channel view |

You should see `URL saved.` in the chat. Only you can see it, nothing is sent to the channel.
`/chatlog-url` without a URL shows the saved one.

> **Do not add `/chatlog-url` in Settings → Commands.** That page only creates shortcuts, it does not run them,
> so the URL is never saved. A shortcut named `/chatlog-url` also replaces the plugin's command and can post
> your URL in the chat.

## Usage

Type `/chatlog <user>` in the chat input box. The user's log page opens in your browser.

### Right-click entry on messages (optional)

In Settings → Commands, add a command and fill in the columns like this:

| Trigger | Command | Show In Message Menu |
| --- | --- | --- |
| `ChatLog` | `/chatlog {user.name}` | checked |

The trigger is only the name shown in the menu. The actual command goes into the Command column.
Copy `{user.name}` exactly as it is, Chatterino fills in the user.

To use it, right-click a message → Execute command → ChatLog.

### Moderation button (optional)

In Settings → Moderation → Moderation buttons, add the action `/chatlog {user.name}`.
The button shows up in moderation mode, in channels you moderate.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `Set a URL first` | No URL is saved yet, see [Set your URL](#set-your-url-once). |
| `No user ID: ... has no message here.` | Your URL uses `{userid}` and the user has no message in this view. Use `{user.name}` if your logger supports usernames. |
| The right-click entry does nothing | The Command column is probably empty. It must contain `/chatlog {user.name}`. |

## License

MIT
