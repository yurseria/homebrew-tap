cask "containbar" do
  version "0.7.0"
  sha256 "9cc6c1f5bed44d118403b706a7493a238daa97bf880951870961c7850b3f45e0"

  url "https://github.com/yurseria/containbar/releases/download/v0.7.0/Containbar_0.7.0_aarch64.dmg"
  name "Containbar"
  desc "Manage Docker, Colima, and Apple containers from the menu bar"
  homepage "https://github.com/yurseria/containbar"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Containbar.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Containbar.app"],
        sudo:         false,
        must_succeed: false
  end

  caveats <<~EOS
    This app is not Developer ID signed or notarized.
    This cask removes its quarantine attribute after installation.
    Install it only if you trust this app and its source.
  EOS
end
