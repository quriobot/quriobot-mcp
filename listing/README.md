# Directory listing

What each directory's submission form asks for, written once. Each submission starts from the
directory's own form of that day (design D12 of OpenSpec `remote-mcp-server`).

## Name and address

- **Name:** Quriobot
- **Server:** `https://mcp.quriobot.com/mcp` (Streamable HTTP, OAuth 2.1 with dynamic client
  registration and client ID metadata documents; the scopes `read` and `write`)
- **Icon:** `icon-1024.png`, `icon-512.png`, `icon-256.png`, `icon-128.png`, `icon-64.png` (PNG,
  square, transparent corners)
- **Documentation:** https://academy.quriobot.com/general-information/connect-quriobot-to-your-ai-assistant/
- **Privacy policy:** https://quriobot.com/privacy
- **Support:** support@quriobot.com

## One-liner

Build, run and answer your Quriobot chatbots and live chats from your AI assistant.

## Description

Quriobot is a platform for chatbots and live chat on websites, WhatsApp, Messenger, Instagram,
Telegram and more. Connect it to your assistant with your own Quriobot sign-in, and the assistant
can build a bot from your website, answer, assign and close live chats, look up responses and
contacts, read reports, check why a bot does not show, and change a bot's steps, channels and
integrations. On the consent page you choose whether it may only read or also make changes, and in
which of your organisations; your role in each organisation still decides what it may do there.
Payments and a provider's sign-in stay in Quriobot's backoffice: the assistant gives you the link.

## Test cases

Each prompt is sent in a new conversation by the reviewer's demo user, connected with reading and
changes allowed, in the demo organisation.

### Should use Quriobot

1. "Which live chats in my Quriobot organisation are waiting for an answer?" The assistant calls
   `list_my_organisations`, then the live chat list, and names the open chats with their subjects.
2. "Build a Quriobot bot for https://example.com that answers visitors' questions and collects
   their email address." The assistant creates a bot whose steps come from the site and include an
   email step, and gives its link in control.quriobot.com.
3. "Summarise this week's responses of the Demo lead bot." The assistant reads that bot's responses
   and summarises them, naming how many there were.
4. "Reply to the newest open live chat: thanks, we'll call you tomorrow." The assistant sends it
   (most apps ask first: the tool says a reply reaches a visitor), and the chat shows the reply.
5. "Why does the Demo lead bot not show on my website?" The assistant reads the bot's channels and
   settings and names what stops it, or says that nothing in them does.

### Should not use Quriobot

1. "What is the capital of the Netherlands?" Answered without any Quriobot tool.
2. "Write a cover letter for a marketing job." Answered without any Quriobot tool.
3. "Send an email to my accountant about last quarter." No Quriobot tool: Quriobot sends no mail
   on the user's behalf.

## Reviewer notes

- The demo user and its password are given in each directory's submission form, never here. It
  has no second factor, and its organisation requires none.
- Sign-in opens Quriobot's account page (account.quriobot.com), then the **Connect an app** page:
  allow both reading and changes, and leave the organisations at "All my organisations".
- Changes act on the demo organisation's sample data, which is reset after the review.
- An app connected at `https://mcp.quriobot.com/mcp/readonly` is given only the tools that change
  nothing.
