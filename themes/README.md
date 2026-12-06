
My quick script to switch themes. I've a fixed set of applications and short list of
themes that I prefer. This script helps to switch.

How this works is by symlinking supported applications' color scheme config (hard
coded name within their config files) to theme files you see here. They are all
named as .theme though content may be css or ini as per applications. Script finds
all .theme files and makes a unique list for building a menu if no argument is passed. 
Note that this WILL NOT WORK if some .theme files are present only for some applications!

Each application's directory has a `install` script that is run. It sets the symlink
to the chosen theme file. If reload is supported by a command, that is also included.

Some applications support hot reload and changes are instant. Others will show up 
in their new instances.

If you need lot of themes and lot of applications to support, checkout Tinted Themes
and [Tinty Manager](https://github.com/tinted-theming/tinty). That is a fantastic project,
kept updated by many volunteers. At some point, I will also switch to that - too lazy 
to change my configs to support it for now.

There are other projects that automatically changes themes for a lot of applications
based on palette derived from wallpaper. While I've no need for those things, you 
might find those interesting.
