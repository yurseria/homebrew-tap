cask "containbar" do
  version "0.6.2"
  sha256 "536eaa65dc57a248d9343bd6f161322ec49628800a658b99be067716c6085ddc"

  url "https://github.com/yurseria/containbar/releases/download/v0.6.2/Docker.Tray_0.6.2_aarch64.dmg"
  name "Containbar"
  desc "Manage Docker, Colima, and Apple containers from the menu bar"
  homepage "https://github.com/yurseria/containbar"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Docker Tray.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Docker Tray.app"],
        sudo:         false,
        must_succeed: false
  end

  caveats <<~EOS
    This app is not Developer ID signed or notarized.
    This cask removes its quarantine attribute after installation.
    Install it only if you trust this app and its source.
    This release still installs Docker Tray.app; Containbar is its new name.
  EOS
end
