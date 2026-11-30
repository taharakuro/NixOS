{ lib, ... }:

let
  # "приложение -> список MIME-типов" вместо повторения приложения в каждой строке
  mime = app: types: lib.genAttrs types (_: app);
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications =
      mime "firefox.desktop" [
        "text/html"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
        "x-scheme-handler/about"
        "x-scheme-handler/unknown"
      ]
      // mime "org.gnome.Nautilus.desktop" [ "inode/directory" ]
      // mime "org.gnome.Loupe.desktop" [
        "image/png"
        "image/jpeg"
        "image/gif"
        "image/webp"
        "image/bmp"
        "image/svg+xml"
      ]
      // mime "vlc.desktop" [
        "video/mp4"
        "video/x-matroska"
        "video/webm"
        "audio/mpeg"
        "audio/flac"
      ]
      // mime "org.gnome.TextEditor.desktop" [ "text/plain" ]
      // mime "org.gnome.Papers.desktop" [ "application/pdf" ]
      // mime "org.gnome.FileRoller.desktop" [
        "application/zip"
        "application/x-tar"
        "application/x-7z-compressed"
        "application/vnd.rar"
      ];
  };
}
