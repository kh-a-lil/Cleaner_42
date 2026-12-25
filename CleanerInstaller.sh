#!/bin/bash
#Author Omar BOUYKOURNE updated by Anas AAMMARI to support linux
#42login obouykou, 42login aaammari

echo -en "\n    	    	      By: "
echo -e "\033[33m𝒐𝒃𝒐𝒖𝒚𝒌𝒐𝒖\033[0m"
echo -e "\n	       report any issues to me in:"
echo -e "		   GitHub   ~> \033[4;1;34mombhd\033[0m"
echo -e "	   	   42 Slack ~> \033[4;1;34mobouykou\033[0m\n"
sleep 2


#update
git pull &>/dev/null

# Detect Operating System (Linux only)
if [[ "$OSTYPE" != "linux-gnu"* ]]; then
	echo -e "\033[31m -- Unsupported Operating System: $OSTYPE --\033[0m"
	echo -e "\033[33m -- This cleaner supports Linux only --\033[0m"
	exit 1
fi

CLEANER_SCRIPT="LinuxCleaner_42.sh"
CLEANER_NAME="Linux Cleaner"
echo -e "\033[36m -- Detected Operating System: Linux --\033[0m\n"

echo -e "\033[32m -- Installing $CLEANER_NAME ($CLEANER_SCRIPT) --\033[0m\n"

#get the shell configuration file name
shell_f=$(echo -n "$SHELL" | awk -F / '{print $3}')
shell_f="${HOME}/.${shell_f}rc"

#test if it is already installed
if grep "alias cclean='bash ~/$CLEANER_SCRIPT'" <"$shell_f" &>/dev/null && ls "$HOME"/$CLEANER_SCRIPT &>/dev/null; then
	sleep 0.5
	echo -e "\033[33m\n -- cclean Already installed --\n\033[0m"
	sleep 0.5
	echo -e "\033[36m -- Please, run this command now : [\033[33m source $shell_f\033[0m\033[36m ] Then run [\033[33m cclean \033[0m\033[36m]--\n\033[0m"
	sleep 0.5
	echo -e "\033[36m -- For updates, run [\033[33m cclean update \033[0m\033[36m] --\n\033[0m"
	exit 0
fi

# Check if the appropriate cleaner script exists
if [ ! -f "./$CLEANER_SCRIPT" ]; then
	echo -e "\033[31m\n -- Error: $CLEANER_SCRIPT not found in current directory! --\033[0m"
	echo -e "\033[33m -- Please make sure you have the correct cleaner script for Linux --\033[0m"
	exit 1
fi

#take confirmation
while true; do

	echo "cclean program/command removes: "
	sleep 0.2
	echo "  - Trash contents and temporary user files in /tmp."
	sleep 0.2
	echo "  - 42/shell caches (~/.42*, ~/.zcompdump*) and general ~/.cache / package manager caches."
	sleep 0.2
	echo "  - Native (~/.config, ~/.mozilla) and Flatpak (~/.var/app) browser caches (Firefox, Chrome, Brave) — keeping bookmarks, logins, and history intact."
	sleep 0.2
	echo "  - VS Code caches — keeping extensions, settings, and workspaces intact."
	sleep 0.2
	echo "  - Social & media app caches (Discord, Slack, Spotify)."
	sleep 0.2
	echo -en "\n\033[33mDo you really want to install this program ? \033[0m\0"
	read -r yn
	case $yn in
	[Yy]*) break ;;
	[Nn]*) exit ;;
	*) echo -e "\n\033[31mPlease answer yes or no !\033[0m\0\n" ;;
	esac
done

#remove the old Cleaner and Cleaner42 if there are any, then copy the current one to Home dir
/bin/rm -rf ~/Cleaner_42.sh &>/dev/null
/bin/rm -rf ~/LinuxCleaner_42.sh &>/dev/null
/bin/rm -rf ~/Cleaner.sh &>/dev/null

# Copy the appropriate cleaner script to Home dir
cp -f ./$CLEANER_SCRIPT "$HOME"

# Remove old aliases from shell config
if [ -f "$shell_f" ]; then
	# Create a temporary file without the old aliases
	tmp_shell_f="/tmp/$(basename "$shell_f").tmp"
	grep -v "alias cclean=" "$shell_f" > "$tmp_shell_f" 2>/dev/null
	mv "$tmp_shell_f" "$shell_f" 2>/dev/null
fi

if ! grep "alias cclean='bash ~/$CLEANER_SCRIPT'" <"$shell_f" &>/dev/null; then
	echo -e "\nalias cclean='bash ~/$CLEANER_SCRIPT'" >>"$shell_f"
fi

# Verify installation
if grep "alias cclean='bash ~/$CLEANER_SCRIPT'" <"$shell_f" &>/dev/null && ls "$HOME"/$CLEANER_SCRIPT &>/dev/null; then
	sleep 0.5
	echo -e "\n\033[32m -- cclean command has been successfully installed ! Enjoy :) --\n\033[0m"
	sleep 0.5
	echo -e "\033[36m -- Please, run this command now : [\033[33m source $shell_f\033[0m\033[36m ] Then run [\033[33m cclean \033[0m\033[36m]--\n\033[0m"
	sleep 0.5
	echo -e "\033[36m -- For updates, run [\033[33m cclean update \033[0m\033[36m] --\n\033[0m"
else
	sleep 0.5
	echo -e "\033[31m\n -- cclean command has NOT been installed ! :( --\n\033[0m"
	exit 1
fi

exit 0
