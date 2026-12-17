(use-modules (gnu)
             (gnu system)
             (gnu system file-systems)
             (de wm hyprland)
             (de apps)
             (devel c)
             (laptop cfg))

(operating-system
  (host-name "nixos")
  (timezone "Europe/Berlin")

(keyboard-layout
    (keyboard-layout "de"))
 
  (bootloader
   (bootloader-configuration
    (bootloader systemd-boot-bootloader)))

;; LUKS devices
  (mapped-devices
    (list
      (mapped-device
        (source (uuid "ROOT-LUKS-UUID"))
        (target "cryptroot")
        (type luks-device-mapping))

      (mapped-device
        (source (uuid "HOME-LUKS-UUID"))
        (target "crypthome")
        (type luks-device-mapping))))

;; Filesystems
  (file-systems
    (cons*
      (file-system
        (device (file-system-label "guix-root"))
        (mount-point "/")
        (type "ext4")
        (dependencies mapped-devices))

      (file-system
        (device (file-system-label "guix-home"))
        (mount-point "/home")
        (type "ext4")
        (dependencies mapped-devices))

      (file-system
        (device (uuid "EFI-UUID" 'fat))
        (mount-point "/boot/efi")
        (type "vfat"))

      %base-file-systems))

  (users
   (list (user-account
          (name "moby")
          (uid 1000)
          (group "users")
          (home-directory "/home/moby")
          (supplementary-groups '("wheel" "netdev" "audio" "video"))
          (shell (file-append fish "/bin/fish")))))

  (packages
   (append (list file tree gnupg vis vim wget git tmux man-db fish
                 pinentry-curses)
           %wm-packages
           %apps-packages
           %c-dev-packages
           %base-packages))

  (services
   (append %base-services
           (list (service network-manager-service-type)
                 (service pipewire-service-type))
           %wm-services
           %laptop-services)))
')))))
