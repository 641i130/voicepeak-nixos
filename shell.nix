{ pkgs ? import <nixpkgs> {} }:

let
  fhsEnv = pkgs.buildFHSEnv {
    name = "voicepeak-env";
    targetPkgs = pkgs: with pkgs; [
      # Basic dependencies for the installer
      stdenv.cc.cc.lib
      freetype
      curl
      zlib

      # Locale/iconv support
      glibc
      glibcLocales
      libiconv

      # GUI dependencies (Qt-based app)
      libGL
      libGLU
      xorg.libX11
      xorg.libXext
      xorg.libXrender
      xorg.libXi
      xorg.libXcursor
      xorg.libXrandr
      xorg.libXfixes
      xorg.libXcomposite
      xorg.libXdamage
      xorg.libXtst
      xorg.libxcb
      xorg.xcbutilwm
      xorg.xcbutilimage
      xorg.xcbutilkeysyms
      xorg.xcbutilrenderutil

      # Qt5 dependencies
      qt5.qtbase
      qt5.qtdeclarative
      qt5.qtsvg
      qt5.qtwayland

      # Audio dependencies
      alsa-lib
      pulseaudio
      libpulseaudio

      # Additional common dependencies
      fontconfig
      dbus
      glib
      nss
      nspr
      expat
      libxkbcommon

      # For network/SSL
      openssl
      cacert
    ];

    multiPkgs = null;

    runScript = "bash";

    profile = ''
      export SSL_CERT_FILE="${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
      export QT_QPA_PLATFORM_PLUGIN_PATH="${pkgs.qt5.qtbase.bin}/lib/qt-${pkgs.qt5.qtbase.version}/plugins/platforms"
      export LOCALE_ARCHIVE="${pkgs.glibcLocales}/lib/locale/locale-archive"
      export LC_ALL=en_US.UTF-8
    '';
  };
in
fhsEnv
