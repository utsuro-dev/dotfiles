function btrfs-gui --wraps='sudo env WAYLAND_DISPLAY=$WAYLAND_DISPLAY XDG_RUNTIME_DIR=/run/user/1000 QT_QPA_PLATFORM=wayland btrfs-assistant-bin' --description 'alias btrfs-gui=sudo env WAYLAND_DISPLAY=$WAYLAND_DISPLAY XDG_RUNTIME_DIR=/run/user/1000 QT_QPA_PLATFORM=wayland btrfs-assistant-bin'
    sudo env WAYLAND_DISPLAY=$WAYLAND_DISPLAY XDG_RUNTIME_DIR=/run/user/1000 QT_QPA_PLATFORM=wayland btrfs-assistant-bin $argv
end
