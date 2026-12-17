(use-modules (gnu)
             (de wm hyprland)
             (de apps)
             (devel c)
             (laptop cfg))

(operating-system
  (host-name "nixos")
  (timezone "Europe/Berlin")

  (bootloader
   (bootloader-configuration
    (bootloader systemd-boot-bootloader)))

  (users
   (list (user-account
          (name "moby")
          (uid 1000)
          (group "users")
          (home-directory "/home/moby")
          (supplementary-groups '("wheel"))
          (shell (file-append fish "/bin/fish")))))

  (packages
   (append (list file tree gnupg vis vim wget git tmux man-db fish
                 pinentry-curses)
           %hyprland-packages
           %apps-packages
           %c-dev-packages
           %base-packages))

  (services
   (append %base-services
           (list (service network-manager-service-type)
                 (service pipewire-service-type))
           %hyprland-services
           %laptop-services)))
')))))
