# Master list of the installed packages.
#
# To install a package, add its name to a list in this file. The modules in
# modules/ read their lists from this file and hold only the settings.
#
#   home.<name>    user packages (Home Manager)
#   system.<name>  system packages (NixOS)
#   fonts.<name>   fonts
#   extra.<name>   plug-ins and helper packages for one program
#
# Each list name is the name of the module that reads it. A new list also needs
# a module that reads it; an entry in an existing list needs nothing more.
#
# Not in this file:
#   - packages that a module builds itself (the Chrome wrappers in
#     modules/apps/chrome.nix, the SDDM theme choice in modules/desktop/sddm.nix)
#   - programs that a `programs.<name>.enable` or `services.<name>.enable`
#     option installs
#   - the development shells (modules/flake/devshells.nix)
# Own packages are in pkgs/ (see modules/flake/overlays.nix). Their sources and
# versions are tack pins (.tack/pins.toml).
pkgs: with pkgs; {
  home = {
    # ---- App groups. A host selects a group with `pkgs-<name>`
    # ---- (the files in modules/home/packages/).

    # Command-line utilities (bat/btop/fzf/zoxide/eza/ripgrep/fastfetch/oh-my-posh come from apps/shell.nix).
    cli = [
      glances
      resources
      duf
      tree
      rsync
      pv
      unzip
      unrar
      wget
      libqalculate
    ];

    # Development toolchains and editors (git/gh/neovim/meld/git-graph/opencode are in their own lists below).
    dev = [
      vim
      nano
      docker-compose
      gradle
      typst
      tinymist
      poppler-utils
      pandoc
      xmlstarlet
      rustup
      nodejs
      (python3.withPackages (
        ps: with ps; [
          defusedxml
          packaging
          pyqt5
          secretstorage
        ]
      ))
      jdk
      perl
      claude-code
    ];

    # Media players, codecs and colour tools (mpv/easyeffects and their plugins are in their own modules).
    media = [
      vlc
      spotify
      android-mic
      android-tools # adb, for AndroidMic's USB connection mode
      handbrake
      ffmpegthumbnailer
      chromaprint
      libdvdcss
      libopenraw
      argyllcms
      ddcutil
      pavucontrol
      showtime
      decibels
      snapshot
      loupe
      papers
    ];

    # Gaming launchers and Wine tooling (steam/protontricks/gamemode are system-side; mangohud has its own module).
    gaming = [
      lutris
      heroic
      prismlauncher # Minecraft launcher (Java Edition)
      umu-launcher
      winetricks
      gamescope
      goverlay
      furmark
      savage-wind # native BotW port (pkgs/savage-wind)
      triforce # native OoT port (pkgs/triforce)
      wineWow64Packages.stagingFull # closest in-tree equivalent of wine-cachyos (staging + full deps)
    ];

    # CAD, EDA, slicing and reference management (Riff/SciDAVis/Picard via flatpak).
    cad = [
      freecad
      openscad
      solidcraft # own package (pkgs/solidcraft), AppImage from tangency-labs/solidcraft
      mitcad # own package (pkgs/mitcad), AppImage from mitcad.org
      kicad
      orca-slicer
      lycheeslicer
      drawio
      inkscape
      zotero
      zmk-studio
    ];

    # Communication and file transfer apps (chrome, cloud sync, remmina, kdeconnect are in their own modules).
    comms = [
      vesktop
      fragments
    ];

    # Office suite and GNOME desktop utilities.
    office = [
      libreoffice # `libreoffice-fresh` is now a deprecation alias of libreoffice-stable
      gnome-calculator
      gnome-text-editor
      file-roller
      baobab
      simple-scan
      gnome-disk-utility
      nautilus
    ];

    # ---- Packages that belong to one feature module.

    # modules/apps/cloud.nix
    cloud = [
      anydesk
      megasync
      rclone
      sshfs
    ];

    # modules/apps/easyeffects.nix: extra LV2/LADSPA plugins
    easyeffects = [
      calf
      lsp-plugins
      zam-plugins
    ];

    # modules/apps/git.nix
    git = [
      git-graph
      meld
    ];

    # modules/desktop/gtk-qt.nix
    gtk-qt = [
      nwg-look
      capitaine-cursors
    ];

    # modules/apps/icc.nix
    icc = [ argyllcms ];

    # modules/apps/mpd.nix
    mpd = [ cantata ];

    # modules/apps/neovim.nix
    neovim = [
      neovim
      # LazyVim / Mason helpers and language servers used by the config
      gcc
      gnumake
      ripgrep
      fd
      lazygit
      lua-language-server
      stylua
      tinymist
      typst
      nodejs
      tree-sitter
    ];

    # modules/desktop/noctalia.nix
    noctalia = [
      ddcutil
      brightnessctl
      wl-clipboard
      wl-mirror
      matugen
      awww
      drm_info
      cliphist
      satty
    ];

    # modules/apps/opencode.nix
    opencode = [ opencode ];
  };

  system = {
    # modules/system/base-cli.nix: system-wide CLI/admin tooling that used to be explicit pacman packages.
    base-cli = [
      # filesystems / disks
      btrfs-progs
      e2fsprogs
      xfsprogs
      f2fs-tools
      jfsutils
      nilfs-utils
      dosfstools
      exfatprogs
      ntfs3g
      mtools
      lvm2
      mdadm
      cryptsetup
      gparted
      testdisk
      ddrescue
      fsarchiver
      smartmontools
      hdparm
      sg3_utils
      lsscsi
      parted
      # boot / firmware / hardware
      efibootmgr
      efitools
      sbctl
      tpm2-tools
      dmidecode
      hwinfo
      usbutils
      pciutils
      lshw
      cpupower-gui
      powertop
      # network
      dnsmasq
      bind
      nfs-utils
      traceroute
      ethtool
      inetutils
      tftp-hpa
      wget
      curl
      # basics
      vim
      nano
      less
      tree
      file
      which
      rsync
      unzip
      zip
      killall
      psmisc
      lm_sensors
    ];

    # modules/system/nix.nix
    nix = [
      git
      nixfmt
      nix-output-monitor
      nvd
    ];

    # modules/desktop/niri.nix
    niri = [
      xwayland-satellite
      wl-clipboard
    ];

    # modules/desktop/gnome-services.nix
    gnome-services = [
      nautilus
      file-roller
      gnome-text-editor
      gnome-calculator
      gnome-disk-utility
      baobab
      snapshot
      showtime
      decibels
      simple-scan
      ffmpegthumbnailer
      adwaita-icon-theme
    ];

    # modules/desktop/qt-loaders.nix
    qt-loaders = [
      kdePackages.qtsvg
      libsForQt5.qtsvg
      librsvg
    ];

    # modules/hardware/audio.nix
    audio = [
      alsa-utils
      pavucontrol
      pipewire.jack # pw-jack wrapper
    ];

    # modules/hardware/power.nix
    power = [ powertop ];

    # modules/hardware/asus.nix
    asus = [
      asusctl
      supergfxctl
    ];

    # modules/boot/lanzaboote.nix
    lanzaboote = [
      sbctl
      efibootmgr
    ];

    # modules/graphics/amdgpu.nix
    amdgpu = [
      nvtop
      radeontop
      vulkan-tools
      libva-utils
    ];

    # modules/graphics/nvidia.nix
    nvidia = [
      nvtop
      libva-utils
      vulkan-tools
    ];

    # modules/services/docker.nix
    docker = [ docker-compose ];

    # modules/system/rclone-mega.nix
    rclone-mega = [ rclone ];

    # modules/networking/networkmanager.nix
    networkmanager = [
      openconnect
    ];

    # modules/hosts/vm/host.nix: virgl only offers OpenGL 4.2 and ghostty needs
    # 4.3, so the VM gets a fallback terminal.
    vm = [
      foot
      firefox
    ];
  };

  fonts = {
    # modules/desktop/fonts.nix (Stylix sets the defaults; this is the installed set).
    base = [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      cantarell-fonts
      dejavu_fonts
      liberation_ttf
      ttf-bitstream-vera
      open-sans
      adwaita-fonts
      undefined-medium # noctalia bar font
      nerd-fonts.jetbrains-mono
      nerd-fonts.iosevka
      nerd-fonts.iosevka-term
      nerd-fonts.meslo-lg
      nerd-fonts.symbols-only
      barlow
      inter
      lora
      poppins
      bebas-neue # own package (pkgs/bebas-neue), overlay words
      aptos-fonts # own package (pkgs/aptos-fonts)
    ];

    # modules/desktop/gaming.nix
    gaming = [ wqy_zenhei ];
  };

  extra = {
    # modules/desktop/sddm.nix: Qt modules that the SDDM theme needs.
    sddm = with kdePackages; [
      qtsvg
      qt5compat # Qt5Compat.GraphicalEffects used by Main.qml
      qtdeclarative # Qt.labs.folderlistmodel
      qtmultimedia # video background (bg.mp4)
    ];

    # modules/desktop/gaming.nix: packages in the Steam runtime environment.
    steam = [
      mangohud
      gamemode
    ];

    # modules/desktop/gaming.nix: Steam compatibility tools.
    steam-compat = [
      proton-ge-bin
    ];

    # modules/desktop/portals.nix
    portals = [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];

    # modules/networking/networkmanager.nix: VPN plug-ins.
    networkmanager-plugins = [
      networkmanager-openconnect
      networkmanager-l2tp
      networkmanager-openvpn
      networkmanager-strongswan
    ];

    # modules/hardware/printing.nix: printer drivers.
    printing = [ gutenprint ];

    # modules/system/nix.nix: libraries that nix-ld gives to prebuilt binaries.
    nix-ld = [
      gmp
    ];
  };
}
