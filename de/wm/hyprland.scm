(define-module (de wm hyprland)
  #:use-module (gnu)
  #:export (%wm-packages
            %wm-services))

(define %wm-packages
  (list font-awesome
        font-jetbrains-mono-nerd-font
        hyprland
        hyprpaper
        hyprlock
        hypridle
        hyprsunset
        bibata-cursors
        brightnessctl
        playerctl
        waybar
        mako
        wl-clipboard
        grim
        slurp
        xdg-desktop-portal-hyprland
        foot))

(define %wm-services
  (list (service polkit-service-type)
        (service bluetooth-service-type)
        (service power-profiles-daemon-service-type)))

