local programs = {
    terminal = "kitty",
    fileManager = "rofi -show filebrowser",
    menu = "hyprlauncher",
    browser = "firefox",
    wallpaper = "hyprpaper -c ~/.config/hypr/configs/hyprpaper.conf",
    screenlock = "hyprlock -c ~/.config/hypr/configs/hyprlock.conf",
    hypridle = "hypridle -c ~/.config/hypr/configs/hypridle.conf",
    screenShot = "hyprshot -m region -o ~/Screenshots",
    emoji = "rofi -modi emoji -show emoji -emoji-mode copy",
}

return programs
