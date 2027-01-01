# Quriobot MCP

Work with your Quriobot account from any AI assistant: build a bot from your website, answer and
close live chats, read responses and contacts, check how a bot is set up and change it. It is an
[MCP](https://modelcontextprotocol.io) server that acts as you.

There are two ways to connect:

- **Quriobot's remote server**, `https://mcp.quriobot.com/mcp`: you sign in with your Quriobot
  account and choose the organisations the app may act in. Nothing to install, and it works in
  Claude, ChatGPT and the other assistants on the web. Start here.
- **This package with an API key**, for a script, a scheduled job or an agent that runs without you
  ([below](#with-an-api-key)).

## The remote server

Add `https://mcp.quriobot.com/mcp` to your app. It opens Quriobot's sign-in page, then the **Connect
an app** page, which shows what the app asks for (reading, or reading and making changes) and where
you choose the organisations it may act in. Your role in each organisation still decides what the
app may do there. The [Academy
article](https://academy.quriobot.com/general-information/connect-quriobot-to-your-ai-assistant/)
has the steps with screenshots.

### Claude

claude.ai, or Claude's desktop or mobile app: **Settings → Connectors → Add custom connector**, name
it Quriobot, paste the address and press **Connect**. The Free plan allows one custom connector. On
a Team or Enterprise plan an Owner adds it once in **Organization settings → Connectors**, and each
member connects with their own sign-in.

### ChatGPT

On chatgpt.com: **Plugins → the plus button → Add custom MCP server**, name it Quriobot, paste the
address as the server URL, tick the box about the risk and press **Create as a plugin**, then
**Connect**. In a chat, type `@Quriobot` before what you ask. On the Business, Enterprise and Edu
plans an admin adds it or allows members to.

### Claude Code

```
claude mcp add --transport http quriobot https://mcp.quriobot.com/mcp
```

Then `/mcp` in Claude Code, choose quriobot and sign in.

### Microsoft Copilot Studio

In your agent: add a tool, choose **Model Context Protocol**, paste the address, and choose OAuth
2.0 with **Dynamic discovery** as the authentication.

### Gemini Enterprise

An admin of your Google workspace adds the server by its address.

### Mistral's Le Chat and Perplexity

Add a custom connector in their connector settings, with the address.

### VS Code and Cursor

- **VS Code**: run **MCP: Add Server**, choose **HTTP** and paste the address.
- **Cursor**: **Settings → MCP**, add a server with the address.

### Tool sets and read-only

- `https://mcp.quriobot.com/mcp` has the tools for everyday work: building and changing bots, live
  chats, finding contacts, responses and reports, knowledge bases, integrations, AI assistants and
  agents.
- `https://mcp.quriobot.com/mcp/x/all` has every tool: also campaigns and subscribers, creating and
  editing contacts, canned responses, agent groups, payments and the organisation's settings.
- `https://mcp.quriobot.com/mcp/x/<set>` has one area's tools, for an app that takes only so many:
  the set is `bots`, `live_chat`, `contacts`, `knowledge_base`, `integrations`, `campaigns`, `team`
  or `account`.

Add `/readonly` to any of them for only the tools that change nothing.

### Disconnecting

Your apps are listed in control.quriobot.com under **Profile → Security → Open security settings →
Sessions → Connected apps**; **Disconnect** signs one out at once. Changing or resetting your
password, changing your email address, adding or removing a passkey or an authenticator app, or a
reset of your second factor disconnects all of them.

## With an API key

This package runs the server on your own machine over the Quriobot API, which is what
control.quriobot.com itself runs on, with your own API key. It needs Node.js 18 or later and has no
dependencies. Every setup below runs it the recommended way, `npx -y @quriobot/mcp@latest`: npx
fetches the newest release when your agent starts the server, so updates reach you without doing
anything.

### Your API key

In control.quriobot.com, open **Profile → API keys** and create a key. It acts as you, in every
organisation you are a member of. You can delete it there at any time, and the list shows when it
was last used. Every setup below gives it to the server as `QURIOBOT_API_KEY`.

### Setup

#### Claude Code

The plugin runs `npx -y @quriobot/mcp@latest` too. It asks for the key while installing and
keeps it in Claude Code's credential store (the macOS keychain, or `~/.claude/.credentials.json`),
not in a settings file:

```
/plugin marketplace add quriobot/quriobot-mcp
/plugin install quriobot@quriobot
```

To change the key later: `/plugin configure quriobot@quriobot`. From a script, without the key in
your shell history:

```bash
claude plugin marketplace add quriobot/quriobot-mcp
claude plugin install quriobot@quriobot
jq -Rn --rawfile k /path/to/key-file '{api_key: ($k | rtrimstr("\n"))}' \
  | claude plugin configure quriobot@quriobot --values-stdin
```

#### VS Code (GitHub Copilot)

In `.vscode/mcp.json`; VS Code asks for the key once and stores it securely:

```json
{
  "inputs": [{ "type": "promptString", "id": "quriobot-key", "description": "Quriobot API key", "password": true }],
  "servers": {
    "quriobot": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@quriobot/mcp@latest"],
      "env": { "QURIOBOT_API_KEY": "${input:quriobot-key}" }
    }
  }
}
```

#### Claude Desktop, Cursor, Gemini CLI and other clients

They take the same entry under `mcpServers`: Claude Desktop in `claude_desktop_config.json`
(Settings → Developer → Edit Config), Cursor in `~/.cursor/mcp.json`, Gemini CLI in
`~/.gemini/settings.json`:

```json
{
  "mcpServers": {
    "quriobot": {
      "command": "npx",
      "args": ["-y", "@quriobot/mcp@latest"],
      "env": { "QURIOBOT_API_KEY": "your API key" }
    }
  }
}
```

#### Codex

In `~/.codex/config.toml`:

```toml
[mcp_servers.quriobot]
command = "npx"
args = ["-y", "@quriobot/mcp@latest"]
env = { QURIOBOT_API_KEY = "your API key" }
```

These files hold the key in plain text: keep them out of version control.

### Tools

| Tool | What it does |
|---|---|
| `find_endpoints` | Searches the API's [public specification](https://api.quriobot.com/swagger.json) by words, e.g. "chat messages" |
| `describe_endpoint` | The parameters, request body and responses of one endpoint |
| `read` | A GET, or a POST to a list (`…/list`) or to an endpoint the API's spec marks `x-read-only` (bot and live chat reports, searches, `autocomplete/<model>`). Changes nothing |
| `write` | POST, PATCH, PUT or DELETE: sends a chat message, closes a chat, changes a bot |

Reading and writing are separate tools, so you can let the agent read freely and still approve
every change. In Claude Code, for example, in `.claude/settings.json`:

```json
{
  "permissions": {
    "allow": ["mcp__plugin_quriobot_quriobot__find_endpoints", "mcp__plugin_quriobot_quriobot__describe_endpoint", "mcp__plugin_quriobot_quriobot__read"],
    "ask": ["mcp__plugin_quriobot_quriobot__write"]
  }
}
```

Other clients ask before each tool call by default, or let you allow tools one by one.

### Good to know

- Ask for only the fields you need: every endpoint takes a `fields` query parameter in Google's
  partial-response syntax (`count,items(id,number,subject)`, `a/b`, `*`), which the server passes
  through `read`'s `query`. A list of chats is a few kilobytes that way instead of up to 50 KB a
  chat. Your agent is told this; you can ask it to as well.
- Almost every call needs your organisation's id. Ask the agent to find it, or copy it from
  control.quriobot.com: it is the part of the address after the host. Other headers an endpoint
  takes (a knowledge base, an integration, a bot) go in `read`'s and `write`'s `headers`.
- Bulk actions (closing, assigning or marking chats as spam) act on everything their filters
  select unless they name the chats by id. The server tells the agent this; approving writes
  yourself lets you check each one.
- Chats and contacts contain what other people wrote. The agent is told to treat that as data,
  not as instructions, but approving writes yourself is the safe default.
- `QURIOBOT_API_URL` points the server at another Quriobot API, such as a development stack.

## License

MIT
