# my desktop environment
> Collections of apps, utils, tweaks, preferences, hacks, and configs in my desktop environments

## Deploying to a new machine

This repo is managed with [GNU Stow](https://www.gnu.org/software/stow/). Each
top-level folder (`polybar/`, `bspwm/`, `sxhkd/`, `alacritty/`, etc.) is a
stow package that mirrors its target path inside itself, e.g.
`bspwm/.config/bspwm/bspwmrc` maps to `~/.config/bspwm/bspwmrc`. Stowing a
package creates symlinks from `$HOME` into this repo, so editing the live
config *is* editing the repo - no manual copying needed.

1. Install `stow` (and whatever else you need - see
   `scripts/manjaro-system-setup.sh` for a package list on Manjaro/Arch).
2. Clone this repo, e.g. to `~/repos/my-desktop-environment`.
3. From inside the repo, stow the packages you want:
   ```sh
   cd ~/repos/my-desktop-environment
   stow -t ~ alacritty bash bspwm ClipGrab flameshot fontconfig gtk-3.0 \
     icons local-bin pavucontrol picom polybar sxhkd x11 xprofile xsettingsd
   ```
   If a target file already exists and isn't a symlink, stow will refuse
   rather than overwrite it - pass `--adopt` to pull the existing live file
   into the repo first (then `git diff` to check what changed before
   committing).
4. A few packages need extra steps:
   - `etc/` and `usr-share-icons/` target paths outside `$HOME` (`/etc`,
     `/usr/share/icons`) and are **not** stowed by the command above. Review
     and copy their contents by hand with `sudo` if you need them.
   - `glabels.org/` and `oh-my-bash/` are kept for reference only - nothing
     currently depends on them. Install the app first if you want them live,
     then stow.
   - The polybar crypto module depends on a separate repo, `poly-crypto`
     (not part of this repo, and not yet pushed anywhere) - set it up at
     `~/repos/poly-crypto` and configure its `.env` (see that repo's README)
     for the crypto ticker to work.
   - The cursor theme `BreezeX-Dark` (referenced by `xprofile/.xprofile`)
     isn't tracked here - it's a reinstallable package, not personal config.
   - `picom` needs to be installed separately; `bspwmrc` already autostarts
     it once it's on `$PATH`.
5. Log out/in (or restart bspwm) for `bspwmrc`/`sxhkdrc` to take effect.


## Windows
- [Executor](https://executor.dk/)
- [Ditto](https://ditto-cp.sourceforge.io/) 
- [Greenshot](https://getgreenshot.org/)
  - `${YYYY}\${MM}\${capturetime:d"yyyy-MM-dd_HH_mm_ss"}-${title}`
- [KeePassXC](https://keepassxc.org/)
- [AutoHotkey](https://www.autohotkey.com/)
  - expansion example
    - `::xxq::Quetzalcoatlus`
- WSL
  - [Oh my posh](https://ohmyposh.dev/) nicer out of the box PS1 than I could ever come up with myself
  
## Linux / bspwm
- [KeePassXC](https://keepassxc.org/)
- [copyq](https://hluk.github.io/CopyQ/)
- [peek](https://github.com/phw/peek)
- [arandr](http://christian.amsuess.com/tools/arandr/)
- [feh](https://feh.finalrewind.org/)
- [flameshot](https://flameshot.org/)
- [light-locker](https://github.com/the-cavalry/light-locker)
- [rofi](https://davatorium.github.io/rofi/)
- [sxhkd](https://github.com/baskerville/sxhkd)
- firefox
  - [uBlock Origin](https://addons.mozilla.org/en-US/firefox/addon/ublock-origin/)
  - [Privacy Badger](https://addons.mozilla.org/en-US/firefox/addon/privacy-badger17)
  
## CLI / languages
- [jq](https://jqlang.github.io/jq/)
- [rhich](https://www.learning-perl.com/2012/02/learning-perl-challenge-rhich/)
  ```alias rhich="perl -MEnv=@PATH -E '$r=shift; say for grep { /$r/ } map {  glob \"$_/*\" } @PATH'"```
- [plenv](https://xdg.me/setting-up-a-perl-development-environment-with-plenv/)
- [perl-local-lib](https://perladvent.org/2009/3/)

## App Themes
- [Dracula](https://draculatheme.com/)
- [Qogir-theme](https://github.com/vinceliuice/Qogir-theme)

## Fonts
- **Primary**: [Noto Sans Mono](https://fonts.google.com/noto/specimen/Noto+Sans+Mono) - System-wide monospace font
  - Setup script: `scripts/setup-noto-fonts.sh` 
  - Configures fontconfig, GTK 2.0/3.0/4.0 for consistent font across desktop
  - Used in Emacs, Alacritty, Thunar, and other applications

## Todo
  - [oh my bash](https://github.com/ohmybash/oh-my-bash)
    - `export PROMPT_DIRTRIM=0` 

### dotfiles
  - Emacs & Theme
  - correct GTK dot file

### .local ($PATH)
  - textglow (imagemagick) place in .local
  - aws cli

### apps/utils
  - perl (plenv I think)
  - mypy (python virtual env)
    - build my own python, don't whatever you do use system py to make virtual environments or you'll always be update/upgrading them
  - ta-lib
  - stripe

### reminders
  - never install RESH
  - Do you really need figlet?