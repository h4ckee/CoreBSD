#
# user profile (non-privileged login shells)
#

[ -d ~/.local/bin ] && export PATH=~/.local/bin:"$PATH"
[ -d ~/.config ] && export XDG_CONFIG_HOME=~/.config
if whence -p micro > /dev/null; then
	export EDITOR=micro
else
	export EDITOR=vi
fi
export PAGER=less
export ENV=~/.shrc
export DISTDIR=/var/cache/distfiles
export PACKAGES=/var/cache/pkg
export WRKDIRPREFIX=/usr/obj
export USE_PACKAGE_DEPENDS=1
export UGEN=$(usbconfig | awk -F: '{ if (tolower($0) ~ /mouse.+pwr=off/) print $1 }')
ls -t ~/.serverauth.* 2>/dev/null | tail -n +2 | xargs rm -f --
if [ -z "$SSH_CONNECTION" ]; then
	kbdcontrol -f 1 'startx'
	kbdcontrol -f 3 'lock -np'
	kbdcontrol -f 4 '/etc/rc.suspend'
fi
