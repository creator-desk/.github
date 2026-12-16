# Creator Desk

Tools for running a creator's own channels from one computer: making the content, posting it, reading how it is received and answering the comments. They are command-line tools for the platforms, and a local web portal that brings their numbers together.

| Repository | What it does |
|---|---|
| [creator-portal](https://github.com/creator-desk/creator-portal) | A web portal on your own computer: every design with each of its posts and their counts, the posting plan against what went out, how posts are received over time, and the comments waiting for an answer. It holds no platform sign-in: it reads each platform through that platform's own tool. |
| [meta-cli](https://github.com/creator-desk/meta-cli) (`meta`) | Posts videos to Instagram, a Facebook Page and Threads, lists the posts with their counts, and answers comments |
| [youtube-cli](https://github.com/creator-desk/youtube-cli) (`youtube`) | Posts videos to your own YouTube channel, lists them with their counts, and answers comments |
| [tiktok-cli](https://github.com/creator-desk/tiktok-cli) (`tiktok`) | Posts videos to TikTok, lists posts with their counts, and reads and answers comments |
| [buffer-cli](https://github.com/creator-desk/buffer-cli) (`bfr`) | Uploads media to Buffer and schedules the posts Buffer publishes, TikTok included |
| [divoom-64-cli](https://github.com/creator-desk/divoom-64-cli) (`pixoo`) | Turns pictures, GIFs and video into pixel art for the Divoom Pixoo 64 panel, designs animated scenes and clock faces, and runs notifications and live feeds on it, from a terminal or an AI assistant. Its built-in designs play in the browser in the [design library](https://briochepixels.com/). |

## How they work

- **Your own accounts only.** `meta`, `youtube`, `tiktok` and `bfr` use each platform's official API, with an app or key you register. They post and reply as you, and do not follow anyone or like or comment on other people's posts.
- **Nothing posts by accident.** Posting and replying have a `--dry-run`, and ask first unless you pass `--force`.
- **Sign-ins stay on your computer**, in an encrypted vault whose key is in the macOS Keychain. Each account is a named profile, and commands that use one need `--profile`.
- **Made for scripts and AI assistants too:** the command-line tools take `--json` and print their answers as data.

Each repository's README covers installing and signing in.

Everything here is unofficial: none of it is affiliated with or endorsed by a platform or company it names.

## License

Each repository is licensed under the GNU Affero General Public License, version 3 only (AGPL-3.0-only); see its LICENSE.
