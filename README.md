# Cleaner_42

**Cleaner_42** (`cclean`) is a Linux-only storage cleaner for 42/1337 cluster machines. It cleans both native (`~/.config`, `~/.mozilla`) and Flatpak (`~/.var/app`) app caches without touching important user data:
 - Trash contents and temporary user files in `/tmp`
 - 42/shell caches (`~/.42*`, `~/.zcompdump*`)
 - General `~/.cache` and package manager caches (npm, yarn, cargo, gem)
 - Native (`~/.config`, `~/.mozilla`) and Flatpak (`~/.var/app`) browser caches (Firefox, Chrome, Brave) — keeping bookmarks, logins, and history intact
 - VS Code caches — keeping extensions, settings, and workspaces intact
 - Social & media app caches (Discord, Slack, Spotify)
 - Thumbnails, Docker user caches, and Piscine leftovers

## How to install ?

1. First : Run `./CleanerInstaller.sh`
2. Second: Follow the instructions
3. Last  : Enjoy ;)

## How to use ?

1. First : Run `cclean`
2. Last  : Enjoy ;)

Options:

- `-p`, `--print`: print the size of each directory/file cleaned
- `-n`, `--dry-run`: preview what would be cleaned without deleting anything
- `-h`, `--help`: show help message

## How to update ?

Run:

```bash
cclean update
```

This pulls the latest `LinuxCleaner_42.sh` from `https://github.com/kh-a-lil/Cleaner_42`.

## Screenshots

<img src="https://github.com/su-omb/Cleaner_42/blob/master/cclean.png" width="800" />
<img src="https://github.com/su-omb/Cleaner_42/blob/master/cclean_update.png" width="800" />
<img src="https://github.com/su-omb/Cleaner_42/blob/master/cclean_print.png" width="800" />

## Note :

Originally created by **@obouykou** and updated for Linux by **@aaammari**.
