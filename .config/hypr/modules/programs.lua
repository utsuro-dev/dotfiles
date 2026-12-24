-- modules/programs.lua

-- CORE APPLICATIONS
terminal = "kitty"
fileManager = "kitty yazi"
bluetooth = "blueman-manager"
audio = "pavucontrol"
clipboardServer = "copyq --start-server"

-- SHELL INTERFACE
lockscreen = "hyprlock"
suspend = "loginctl lock-session && sleep 0.5 && systemctl suspend"
shell = "LC_TIME=it_IT.UTF-8 noctalia"
launcher = "noctalia msg panel-toggle launcher"
sessionMenu = "noctalia msg panel-toggle session"
cursorCmd = "hyprctl setcursor WinSur-dark-cursors 24"

-- UTILITIES TOOLS
clipboard = "copyq toggle"
nmcli = "nm-connection-editor"
emoji = "smile"

-- SCREENSHOTS
windowScreenshot = "quickshell -c HyprQuickFrame -n"
screenshot = "env HQF_ACTION=temp quickshell -c HyprQuickFrame -n"
