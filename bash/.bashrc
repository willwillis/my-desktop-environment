# Enable the subsequent settings only in interactive sessions
case $- in
  *i*) ;;
    *) return;;
esac

# Path to your oh-my-bash installation.
export OSH='/home/will/.oh-my-bash'

# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-bash is loaded.
OSH_THEME="sexy-minimal"	
#OSH_THEME="hawaii50"
# If you set OSH_THEME to "random", you can ignore themes you don't like.
# OMB_THEME_RANDOM_IGNORED=("powerbash10k" "wanelo")
# You can also specify the list from which a theme is randomly selected:
# OMB_THEME_RANDOM_CANDIDATES=("font" "powerline-light" "minimal")

# Uncomment the following line to use case-sensitive completion.
# OMB_CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# OMB_HYPHEN_SENSITIVE="false"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_OSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you don't want the repository to be considered dirty
# if there are untracked files.
# SCM_GIT_DISABLE_UNTRACKED_DIRTY="true"

# Uncomment the following line if you want to completely ignore the presence
# of untracked files in the repository.
# SCM_GIT_IGNORE_UNTRACKED="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.  One of the following values can
# be used to specify the timestamp format.
# * 'mm/dd/yyyy'     # mm/dd/yyyy + time
# * 'dd.mm.yyyy'     # dd.mm.yyyy + time
# * 'yyyy-mm-dd'     # yyyy-mm-dd + time
# * '[mm/dd/yyyy]'   # [mm/dd/yyyy] + [time] with colors
# * '[dd.mm.yyyy]'   # [dd.mm.yyyy] + [time] with colors
# * '[yyyy-mm-dd]'   # [yyyy-mm-dd] + [time] with colors
# If not set, the default value is 'yyyy-mm-dd'.
# HIST_STAMPS='yyyy-mm-dd'

# Uncomment the following line if you do not want OMB to overwrite the existing
# aliases by the default OMB aliases defined in lib/*.sh
# OMB_DEFAULT_ALIASES="check"

# Would you like to use another custom folder than $OSH/custom?
# OSH_CUSTOM=/path/to/new-custom-folder

# To disable the uses of "sudo" by oh-my-bash, please set "false" to
# this variable.  The default behavior for the empty value is "true".
OMB_USE_SUDO=true

# To enable/disable display of Python virtualenv and condaenv
# OMB_PROMPT_SHOW_PYTHON_VENV=true  # enable
# OMB_PROMPT_SHOW_PYTHON_VENV=false # disable

# To enable/disable Spack environment information
# OMB_PROMPT_SHOW_SPACK_ENV=true  # enable
# OMB_PROMPT_SHOW_SPACK_ENV=false # disable

# Which completions would you like to load? (completions can be found in ~/.oh-my-bash/completions/*)
# Custom completions may be added to ~/.oh-my-bash/custom/completions/
# Example format: completions=(ssh git bundler gem pip pip3)
# Add wisely, as too many completions slow down shell startup.
completions=(
  git
  composer
  ssh
)

# Which aliases would you like to load? (aliases can be found in ~/.oh-my-bash/aliases/*)
# Custom aliases may be added to ~/.oh-my-bash/custom/aliases/
# Example format: aliases=(vagrant composer git-avh)
# Add wisely, as too many aliases slow down shell startup.
aliases=(
  general
)

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-bash/plugins/*)
# Custom plugins may be added to ~/.oh-my-bash/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  bashmarks
)

# Which plugins would you like to conditionally load? (plugins can be found in ~/.oh-my-bash/plugins/*)
# Custom plugins may be added to ~/.oh-my-bash/custom/plugins/
# Example format:
#  if [ "$DISPLAY" ] || [ "$SSH" ]; then
#      plugins+=(tmux-autoattach)
#  fi

# If you want to reduce the initialization cost of the "tput" command to
# initialize color escape sequences, you can uncomment the following setting.
# This disables the use of the "tput" command, and the escape sequences are
# initialized to be the ANSI version:
#
#OMB_TERM_USE_TPUT=no

source "$OSH"/oh-my-bash.sh

# User configuration
# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8


# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/rsa_id"

# Set personal aliases, overriding those provided by oh-my-bash libs,
# plugins, and themes. Aliases can be placed here, though oh-my-bash
# users are encouraged to define aliases within the OSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias bashconfig="mate ~/.bashrc"
# alias ohmybash="mate ~/.oh-my-bash"
#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

colors() {
	local fgc bgc vals seq0

	printf "Color escapes are %s\n" '\e[${value};...;${value}m'
	printf "Values 30..37 are \e[33mforeground colors\e[m\n"
	printf "Values 40..47 are \e[43mbackground colors\e[m\n"
	printf "Value  1 gives a  \e[1mbold-faced look\e[m\n\n"

	# foreground colors
	for fgc in {30..37}; do
		# background colors
		for bgc in {40..47}; do
			fgc=${fgc#37} # white
			bgc=${bgc#40} # black

			vals="${fgc:+$fgc;}${bgc}"
			vals=${vals%%;}

			seq0="${vals:+\e[${vals}m}"
			printf "  %-9s" "${seq0:-(default)}"
			printf " ${seq0}TEXT\e[m"
			printf " \e[${vals:+${vals+$vals;}}1mBOLD\e[m"
		done
		echo; echo
	done
}

[ -r /usr/share/bash-completion/bash_completion ] && . /usr/share/bash-completion/bash_completion

# Change the window title of X terminals
case ${TERM} in
	xterm*|rxvt*|Eterm*|aterm|kterm|gnome*|interix|konsole*)
		PROMPT_COMMAND='echo -ne "\033]0;${USER}@${HOSTNAME%%.*}:${PWD/#$HOME/\~}\007"'
		;;
	screen*)
		PROMPT_COMMAND='echo -ne "\033_${USER}@${HOSTNAME%%.*}:${PWD/#$HOME/\~}\033\\"'
		;;
esac

use_color=true

# Set colorful PS1 only on colorful terminals.
# dircolors --print-database uses its own built-in database
# instead of using /etc/DIR_COLORS.  Try to use the external file
# first to take advantage of user additions.  Use internal bash
# globbing instead of external grep binary.
safe_term=${TERM//[^[:alnum:]]/?}   # sanitize TERM
match_lhs=""
[[ -f ~/.dir_colors   ]] && match_lhs="${match_lhs}$(<~/.dir_colors)"
[[ -f /etc/DIR_COLORS ]] && match_lhs="${match_lhs}$(</etc/DIR_COLORS)"
[[ -z ${match_lhs}    ]] \
	&& type -P dircolors >/dev/null \
	&& match_lhs=$(dircolors --print-database)
[[ $'\n'${match_lhs} == *$'\n'"TERM "${safe_term}* ]] && use_color=true

if ${use_color} ; then
	# Enable colors for ls, etc.  Prefer ~/.dir_colors #64489
	if type -P dircolors >/dev/null ; then
		if [[ -f ~/.dir_colors ]] ; then
			eval $(dircolors -b ~/.dir_colors)
		elif [[ -f /etc/DIR_COLORS ]] ; then
			eval $(dircolors -b /etc/DIR_COLORS)
		fi
	fi

	if [[ ${EUID} == 0 ]] ; then
		PS1='\[\033[01;31m\][\h\[\033[01;36m\] \W\[\033[01;31m\]]\$\[\033[00m\] '
	else
		PS1='\[\033[01;32m\][\u@\h\[\033[01;37m\] \W\[\033[01;32m\]]\$\[\033[00m\] '
	fi

	alias ls='ls --color=auto'
	alias grep='grep --colour=auto'
	alias egrep='egrep --colour=auto'
	alias fgrep='fgrep --colour=auto'
else
	if [[ ${EUID} == 0 ]] ; then
		# show root@ when we don't have colors
		PS1='\u@\h \W \$ '
	else
		PS1='\u@\h \w \$ '
	fi
fi

unset use_color safe_term match_lhs sh

#alias cp="cp -i"                          # confirm before overwriting something
#alias df='df -h'                          # human-readable sizes
#alias free='free -m'                      # show sizes in MB
#alias np='nano -w PKGBUILD'
#alias more=less

export EDITOR='emacs -nw'
export PROMPT_DIRTRIM=0

xhost +local:root > /dev/null 2>&1

# Bash won't get SIGWINCH if another process is in the foreground.
# Enable checkwinsize so that bash will check the terminal size when
# it regains control.  #65623
# http://cnswww.cns.cwru.edu/~chet/bash/FAQ (E11)
shopt -s checkwinsize

shopt -s expand_aliases

# export QT_SELECT=4

# Enable history appending instead of overwriting.  #139609
shopt -s histappend

export PATH="/home/will/.config/composer/vendor/bin:/home/will/.local/android-studio/bin:/home/will/repos/flutter/bin:/home/will/perl5/bin:$PATH"
export PERL5LIB="/home/will/perl5/lib/perl5"
export PERL_LOCAL_LIB_ROOT="/home/will/perl5"
export PATH="/home/will/python3/bin:$PATH"
export LD_LIBRARY_PATH="/home/will/python3/lib:$LD_LIBRARY_PATH"
export JAVA_HOME="/home/will/.jdk/jdk-17.0.15+6"

#export PATH="$PATH:/home/will/android-studio/bin"
export CHROME_EXECUTABLE=/usr/bin/chromium
export ANDROID_HOME=/home/will/Android/Sdk

alias random-scripture="curl -s -X 'GET' 'https://scriptures-fast-api.onrender.com/api/scriptures/random' -H 'accept: application/json' | jq '{verse_title: .verse_title, scripture_text: .scripture_text}'"

#alias claude="cd ~/repos; npm i @anthropic-ai/claude-code; npx claude"
alias claude='~/.local/bin/claude update && ~/.local/bin/claude'

alias audio-headset="pactl set-default-sink alsa_output.usb-Plantronics_Plantronics_Savi_8200_Office_Series_863485252318  4020967779ACD05D72BA-01.analog-stereo"
alias audio-lineout="pactl set-default-sink alsa_output.pci-0000_11_00.6.analog-stereo"
alias audio-hdmi="pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo"
alias tip="terraform init; terraform plan"

bandcamp_download() {
    local url="$1"
    
    # Extract subdomain (everything before .bandcamp.com)
    local subdomain=$(echo "$url" | sed -n 's|^https\?://\([^.]*\)\.bandcamp\.com.*|\1|p')
    
    if [ -z "$subdomain" ]; then
        echo "Error: Could not extract subdomain from URL" >&2
        return 1
    fi
    
    echo "Downloading from artist: $subdomain"
    bandcamp-dl --artist "$subdomain" --base-dir ~/Music/bandcamp.com/ "$url"
}

alias doom-emacs='emacs --init-directory=$HOME/.config/doom-emacs'
export TF_INPUT=false

alias tfapply='terraform apply -auto-approve'
alias tfdestroy='terraform destroy -auto-approve'

alias polybar-black='~/.config/polybar/custom-shapes-solidblack/launch.sh'
export PATH="/home/will/ruby3/bin:$PATH"
export GEM_HOME="/home/will/ruby3/lib/ruby/gems/3.4.0"
export GEM_PATH="/home/will/ruby3/lib/ruby/gems/3.4.0"

yt-thumb() {
    if [ -z "$1" ]; then
        echo "Usage: yt-thumb <youtube-url>"
        return 1
    fi

    local url="$1"
    local video_id=""

    # Extract video ID from various YouTube URL formats
    if [[ "$url" =~ watch\?v=([a-zA-Z0-9_-]{11}) ]]; then
        video_id="${BASH_REMATCH[1]}"
    elif [[ "$url" =~ youtu\.be/([a-zA-Z0-9_-]{11}) ]]; then
        video_id="${BASH_REMATCH[1]}"
    elif [[ "$url" =~ embed/([a-zA-Z0-9_-]{11}) ]]; then
        video_id="${BASH_REMATCH[1]}"
    elif [[ "$url" =~ ^[a-zA-Z0-9_-]{11}$ ]]; then
        # If it's just the video ID itself
        video_id="$url"
    else
        echo "Error: Could not extract video ID from URL"
        return 1
    fi

    local filename="${video_id}_thumbnail.jpg"
    local max_url="https://img.youtube.com/vi/${video_id}/maxresdefault.jpg"
    local sd_url="https://img.youtube.com/vi/${video_id}/sddefault.jpg"

    echo "Downloading thumbnail for video ID: $video_id"

    # Try maxresdefault first
    if curl -f -s -o "$filename" "$max_url"; then
        echo "✓ Downloaded high-resolution thumbnail: $filename (maxresdefault)"
    else
        # Fallback to sddefault
        echo "maxresdefault not available, trying sddefault..."
        if curl -f -s -o "$filename" "$sd_url"; then
            echo "✓ Downloaded standard thumbnail: $filename (sddefault)"
        else
            echo "Error: Failed to download thumbnail"
            return 1
        fi
    fi
}

# Added yt-thumb function

# Record a stream (e.g. HLS/m3u8) with ffmpeg
# Usage: recstream <url> [duration HH:MM:SS] [output_file]
recstream() {
    if [ -z "$1" ]; then
        echo "Usage: recstream <url> [duration HH:MM:SS] [output_file]"
        return 1
    fi
    local url="$1"
    local duration="$2"
    local out="${3:-recording_$(date +%Y%m%d_%H%M%S).mp4}"
    if [ -n "$duration" ]; then
        ffmpeg -i "$url" -t "$duration" -c copy "$out"
    else
        ffmpeg -i "$url" -c copy "$out"
    fi
}

# Vite+ bin (https://viteplus.dev)
. "$HOME/.vite-plus/env"

export DATABENTO_API_KEY=db-N9GEpYfaHfpYtVrUvc85pAPrt9LHP
export QT_QPA_PLATFORMTHEME=qt6ct
. "/home/will/.acme.sh/acme.sh.env"


# Added by Antigravity CLI installer
export PATH="/home/will/.local/bin:$PATH"
