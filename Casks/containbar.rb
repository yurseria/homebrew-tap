cask "containbar" do
  version "0.6.3"
  sha256 "eaf3a763f508f1e40e48933cd0a3d22b9f305c23d929c43a8d3680dcf41859f1"

  url "https://github.com/yurseria/containbar/releases/download/v0.6.3/Docker.Tray_0.6.3_aarch64.dmg"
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
