#!/bin/bash
# Improved LinuxCleaner_42.sh tailored for native ~/.config + ~/.mozilla + Flatpak caches
# Original by Omar BOUYKOURNE (obouykou), updated for Linux by Anas AAMMARI (aaammari)

# Banner
echo -e "\n"
echo -e " 		█▀▀ █▀▀ █░░ █▀▀ ▄▀█ █▄░█ "
echo -e " 		█▄▄ █▄▄ █▄▄ ██▄ █▀█ █░▀█ "
echo -en "\n    	    	   By: "
echo -e "\033[33mOMBHD\033[0m [𝒐𝒃𝒐𝒖𝒚𝒌𝒐𝒖]\n"

# Update
if [ "$1" == "update" ]; then
	tmp_dir=".4yarha"
	if ! git clone --quiet https://github.com/kh-a-lil/Cleaner_42.git "$HOME"/"$tmp_dir" &>/dev/null; then
		sleep 0.5
		echo -e "\033[31m\n           -- Couldn't update CCLEAN! :( --\033[0m"
		echo -e "\033[33m\n   -- Maybe you need to change your bad habits XD --\n\033[0m"
		exit 1
	fi
	sleep 1
	if [ "" == "$(diff "$HOME"/LinuxCleaner_42.sh "$HOME"/"$tmp_dir"/LinuxCleaner_42.sh 2>/dev/null)" ]; then
		echo -e "\033[33m\n -- You already have the latest version of cclean --\n\033[0m"
		/bin/rm -rf "$HOME"/"${tmp_dir:?}"
		exit 0
	fi
	cp -f "$HOME"/"$tmp_dir"/LinuxCleaner_42.sh "$HOME" &>/dev/null
	/bin/rm -rf "$HOME"/"${tmp_dir:?}" &>/dev/null
	echo -e "\033[33m\n -- cclean has been updated successfully --\n\033[0m"
	exit 0
fi

should_log=0
dry_run=0

for arg in "$@"; do
	case "$arg" in
		-p|--print)
			should_log=1
			;;
		-n|--dry-run)
			dry_run=1
			should_log=1
			;;
		-h|--help)
			echo "Usage: cclean [options|update]"
			echo "  -p, --print    Print size of each directory/file cleaned"
			echo "  -n, --dry-run  Preview what would be cleaned without deleting"
			echo "  -h, --help     Show this help message"
			echo "  update         Update cclean from https://github.com/kh-a-lil/Cleaner_42"
			exit 0
			;;
	esac
done

# Current available storage
Storage=$(df -h "$HOME" | tail -1 | awk '{print $4}')
[ "$Storage" == "0" ] && Storage="0B"
echo -e "\033[33m -- Available Storage Before Cleaning : || $Storage || --\033[0m"

if [ $dry_run -eq 1 ]; then
	echo -e "\033[36m -- DRY RUN (nothing will be deleted) --\n\033[0m"
else
	echo -e "\033[31m -- Cleaning ... --\n\033[0m"
fi

function clean_glob {
	if [ $# -eq 0 ] || [ -z "$1" ]; then
		return 0
	fi

	if [ $should_log -eq 1 ]; then
		for target in "$@"; do
			du -sh "$target" 2>/dev/null
		done
	fi

	if [ $dry_run -eq 0 ]; then
		/bin/rm -rf "$@" &>/dev/null
	fi

	return 0
}

function clean {
	shopt -s nullglob
	echo -ne "\033[38;5;208m"

	# 42 & Shell Caches
	clean_glob "$HOME"/.42*
	clean_glob "$HOME"/.zcompdump*

	# Trash
	clean_glob "$HOME"/.local/share/Trash/files/*
	clean_glob "$HOME"/.local/share/Trash/info/*

	# General & Package Manager Caches (~/.cache)
	clean_glob "$HOME"/.cache/*
	clean_glob "$HOME"/.npm/_cacache/*
	clean_glob "$HOME"/.yarn/cache/*
	clean_glob "$HOME"/.cargo/registry/cache/*
	clean_glob "$HOME"/.gem/ruby/*/cache/*

	# Native App Caches: VS Code (keeps extensions, settings & workspaces intact)
	clean_glob "$HOME"/.config/Code/Cache/*
	clean_glob "$HOME"/.config/Code/CachedData/*
	clean_glob "$HOME"/.config/Code/CachedExtensionVSIXs/*
	clean_glob "$HOME"/.config/Code/Code\ Cache/*
	clean_glob "$HOME"/.config/Code/GPUCache/*
	clean_glob "$HOME"/.config/Code/Crashpad/completed/*

	# Native Browser Caches: Firefox (keeps bookmarks, logins, history intact)
	clean_glob "$HOME"/.mozilla/firefox/Crash\ Reports/*
	clean_glob "$HOME"/.mozilla/firefox/*.default*/cache2/*
	clean_glob "$HOME"/.mozilla/firefox/*.default*/startupCache/*
	clean_glob "$HOME"/.mozilla/firefox/*.default*/OfflineCache/*

	# Native Browser Caches: Brave (keeps bookmarks, logins, history intact)
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Default/Cache/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Default/Code\ Cache/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Default/GPUCache/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Default/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Default/Application\ Cache/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Profile\ [0-9]*/Cache/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Profile\ [0-9]*/Code\ Cache/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Profile\ [0-9]*/GPUCache/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Profile\ [0-9]*/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Profile\ [0-9]*/Application\ Cache/*
	clean_glob "$HOME"/.config/BraveSoftware/Brave-Browser/Crashpad/completed/*
	clean_glob "$HOME"/.cache/brave/Default/Cache/*

	# Native Browser Caches: Chrome / Chromium
	clean_glob "$HOME"/.cache/google-chrome/Default/Cache/*
	clean_glob "$HOME"/.config/google-chrome/Default/Cache/*
	clean_glob "$HOME"/.config/google-chrome/Default/Code\ Cache/*
	clean_glob "$HOME"/.config/google-chrome/Default/GPUCache/*
	clean_glob "$HOME"/.config/google-chrome/Default/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.config/google-chrome/Default/Application\ Cache/*
	clean_glob "$HOME"/.config/google-chrome/Profile\ [0-9]*/Cache/*
	clean_glob "$HOME"/.config/google-chrome/Profile\ [0-9]*/Code\ Cache/*
	clean_glob "$HOME"/.config/google-chrome/Profile\ [0-9]*/GPUCache/*
	clean_glob "$HOME"/.config/google-chrome/Profile\ [0-9]*/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.config/google-chrome/Profile\ [0-9]*/Application\ Cache/*
	clean_glob "$HOME"/.config/google-chrome/Crashpad/completed/*

	# Native App Caches: Discord / Slack / Spotify
	clean_glob "$HOME"/.config/discord/Cache/*
	clean_glob "$HOME"/.config/discord/Code\ Cache/*
	clean_glob "$HOME"/.config/discord/Crashpad/completed/*
	clean_glob "$HOME"/.config/Slack/Cache/*
	clean_glob "$HOME"/.config/Slack/Code\ Cache/*
	clean_glob "$HOME"/.config/Slack/GPUCache/*
	clean_glob "$HOME"/.config/Slack/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.config/Slack/Crashpad/completed/*
	clean_glob "$HOME"/.config/spotify/PersistentCache/*

	# Flatpak Browser Caches: Firefox
	clean_glob "$HOME"/.var/app/org.mozilla.firefox/cache/*
	clean_glob "$HOME"/.var/app/org.mozilla.firefox/.mozilla/firefox/Crash\ Reports/*
	clean_glob "$HOME"/.var/app/org.mozilla.firefox/.mozilla/firefox/*.default*/cache2/*
	clean_glob "$HOME"/.var/app/org.mozilla.firefox/.mozilla/firefox/*.default*/startupCache/*
	clean_glob "$HOME"/.var/app/org.mozilla.firefox/.mozilla/firefox/*.default*/OfflineCache/*

	# Flatpak Browser Caches: Chrome
	clean_glob "$HOME"/.var/app/com.google.Chrome/cache/*
	clean_glob "$HOME"/.var/app/com.google.Chrome/config/google-chrome/Default/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.var/app/com.google.Chrome/config/google-chrome/Default/Application\ Cache/*
	clean_glob "$HOME"/.var/app/com.google.Chrome/config/google-chrome/Default/File\ System
	clean_glob "$HOME"/.var/app/com.google.Chrome/config/google-chrome/Profile\ [0-9]*/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.var/app/com.google.Chrome/config/google-chrome/Profile\ [0-9]*/Application\ Cache/*
	clean_glob "$HOME"/.var/app/com.google.Chrome/config/google-chrome/Profile\ [0-9]*/File\ System

	# Flatpak Browser Caches: Brave
	clean_glob "$HOME"/.var/app/com.brave.Browser/cache/*
	clean_glob "$HOME"/.var/app/com.brave.Browser/config/BraveSoftware/Brave-Browser/Default/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.var/app/com.brave.Browser/config/BraveSoftware/Brave-Browser/Default/Application\ Cache/*
	clean_glob "$HOME"/.var/app/com.brave.Browser/config/BraveSoftware/Brave-Browser/Default/File\ System
	clean_glob "$HOME"/.var/app/com.brave.Browser/config/BraveSoftware/Brave-Browser/Profile\ [0-9]*/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.var/app/com.brave.Browser/config/BraveSoftware/Brave-Browser/Profile\ [0-9]*/Application\ Cache/*
	clean_glob "$HOME"/.var/app/com.brave.Browser/config/BraveSoftware/Brave-Browser/Profile\ [0-9]*/File\ System

	# Flatpak App Caches
	clean_glob "$HOME"/.var/app/com.visualstudio.code/cache/*
	clean_glob "$HOME"/.var/app/com.visualstudio.code/config/Code/Cache/*
	clean_glob "$HOME"/.var/app/com.visualstudio.code/config/Code/CachedData/*
	clean_glob "$HOME"/.var/app/com.visualstudio.code/config/Code/Crashpad/completed/*
	clean_glob "$HOME"/.var/app/com.discordapp.Discord/cache/*
	clean_glob "$HOME"/.var/app/com.discordapp.Discord/config/discord/Cache/*
	clean_glob "$HOME"/.var/app/com.discordapp.Discord/config/discord/Code\ Cache/js*
	clean_glob "$HOME"/.var/app/com.discordapp.Discord/config/discord/Crashpad/completed/*
	clean_glob "$HOME"/.var/app/com.slack.Slack/cache/*
	clean_glob "$HOME"/.var/app/com.slack.Slack/config/Slack/Cache/*
	clean_glob "$HOME"/.var/app/com.slack.Slack/config/Slack/Service\ Worker/CacheStorage/*
	clean_glob "$HOME"/.var/app/com.slack.Slack/config/Slack/Crashpad/completed/*
	clean_glob "$HOME"/.var/app/com.spotify.Client/cache/*
	clean_glob "$HOME"/.var/app/com.spotify.Client/config/spotify/PersistentCache/*

	# Misc & Thumbnails
	clean_glob "$HOME"/Desktop/**/*/.DS_Store
	clean_glob "$HOME"/.cache/thumbnails/*
	clean_glob "$HOME"/.thumbnails/*

	# Docker user caches
	clean_glob "$HOME"/.docker/*/cache/*

	# Temporary files owned by current user in /tmp
	if [ $dry_run -eq 0 ]; then
		find /tmp -maxdepth 2 -type f -user "$USER" -delete 2>/dev/null
	fi

	# 42 Piscine leftovers
	clean_glob "$HOME"/Desktop/Piscine\ Rules\ *.mp4
	clean_glob "$HOME"/Desktop/PLAY_ME.webloc

	echo -ne "\033[0m"
}

clean

# New available storage after cleaning
Storage=$(df -h "$HOME" | tail -1 | awk '{print $4}')
[ "$Storage" == "0" ] && Storage="0B"
echo -e "\n\033[32m -- Available Storage After Cleaning : || $Storage || --\n\033[0m"
