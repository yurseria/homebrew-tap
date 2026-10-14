cask "mactamatone" do
  version "0.5.2"
  sha256 "4d898bc29cf4b83388c79bc2d7ef6e107f39b6584dcff200d9504aac8e166e19"

  url "https://github.com/yurseria/mactamatone/releases/download/v0.5.2/Mactamatone_0.5.2_aarch64.dmg"
  name "Mactamatone"
  desc "Play an Otamatone using your MacBook lid angle"
  homepage "https://github.com/yurseria/mactamatone"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mactamatone.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Mactamatone.app"],
        sudo:         false,
        must_succeed: false
  end

  caveats <<~EOS
    This app is not Developer ID signed or notarized.
    This cask removes its quarantine attribute after installation.
    Install it only if you trust this app and its source.
  EOS
end
