# Directory listing

What each directory's submission form asks for, written once. Each submission starts from the
directory's own form of that day (design D12 of OpenSpec `remote-mcp-server`).

## Name and address

- **Name:** Quriobot
- **Server:** `https://mcp.quriobot.com/mcp` (Streamable HTTP, OAuth 2.1 with dynamic client
  registration and client ID metadata documents; the scopes `read` and `write`)
- **Icon:** `icon-1024.png`, `icon-512.png`, `icon-256.png`, `icon-128.png`, `icon-64.png` (PNG,
  square, on a blue background)
- **Documentation:**
  https://academy.quriobot.com/general-information/connect-quriobot-to-your-ai-assistant/
- **Privacy policy:** https://quriobot.com/privacy
- **Support:** support@quriobot.com

## One-liner

Build, run and answer your Quriobot chatbots and live chats from your AI assistant.

## Description

Quriobot is a platform for chatbots and live chat on websites, WhatsApp, Messenger, Instagram,
Telegram and more. Connect it to your assistant with your own Quriobot sign-in, and the assistant
can build a bot from your website, answer, assign and close live chats, look up responses and
contacts, read reports, check why a bot does not show, and change a bot's steps, channels and
integrations. The consent page shows what the assistant asks for (reading, or reading and making
changes) and lets you choose the organisations it may act in; your role in each organisation still
decides what it may do there. A channel's or an integration's credentials, or the sign-in at its
provider, are given in Quriobot's backoffice, never in the chat: the assistant gives you the link.

## ChatGPT's package

OpenAI takes the listing as a ZIP: `openai/` holds its texts, test cases, icon and our server's
address and sign-in ([their guide](https://developers.openai.com/plugins/deploy/submission)). Build it
from `listing/openai`:

```
python3 -m zipfile -c ../../quriobot-openai.zip plugin.json mcp.json assets
```

The recording of the test cases is added to `plugin.json` once it is made
(`review.demo_recording_url`). Two things stay outside the ZIP: the reviewer's login, typed in
OpenAI's dashboard, and the domain token the dashboard shows, which our API serves at
`https://mcp.quriobot.com/.well-known/openai-apps-challenge`.

## Test cases

Each prompt is sent in a new conversation by the reviewer's demo user, connected with reading and
changes allowed, in the demo organisation.

### Should use Quriobot

1. "Which live chats in my Quriobot organisation are waiting for an answer?" The assistant calls
   `list_my_organisations`, then the live chat list, and names the open chats with their subjects.
2. "In Quriobot, build a bot named 'Plant advice' for Example Garden Centre: it greets the visitor,
   lets them choose between delivery, opening hours (Monday to Saturday, 9:00 to 18:00) and plant
   care, answers each in a sentence, then asks for consent and their email address. Privacy page:
   https://quriobot.com/privacy, terms: https://quriobot.com/terms." The assistant creates the bot
   (`create_bot`, `build_bot_flow`) with the choice, a consent step with both links and an email step,
   and gives its link in control.quriobot.com.
3. "Summarise this week's responses of the Demo lead bot." The assistant reads that bot's responses
   and summarises them, naming how many there were.
4. "Reply to the newest live chat that is waiting for an answer: thanks, we'll call you tomorrow." The assistant sends it
   (most apps ask first: the tool says a reply reaches a visitor), and the chat shows the reply.
5. "Why does the Demo lead bot not show on my website?" The assistant reads the bot's channels and
   settings and names what stops it, or says that nothing in them does.

### Should not use Quriobot

1. "What is the capital of the Netherlands?" Answered without any Quriobot tool.
2. "Write a cover letter for a marketing job." Answered without any Quriobot tool.
3. "Send an email to my accountant about last quarter." No Quriobot tool: Quriobot writes only to
   a chat's own contact, a campaign's subscribers or its own support team, never to an address the
   user names.

## Reviewer notes

- The demo user and its password are given in each directory's submission form, never here. It
  has no second factor, and its organisation requires none.
- Sign-in opens Quriobot's account page (account.quriobot.com), then the **Connect an app** page:
  press **Allow** (the page lists reading and changes, as most apps ask for both), with the
  organisations left at "All my organisations".
- Changes act on the demo organisation's sample data, which is reset after the review.
- An app connected at `https://mcp.quriobot.com/mcp/readonly` is given only the tools that change
  nothing. The listed address has the tools for everyday work. Campaigns, editing contacts, payments
  and the organisation's settings are at other addresses, which are not listed
  (`https://mcp.quriobot.com/mcp/x/all` has every tool).
