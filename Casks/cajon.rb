cask "cajon" do
  version "0.3.0"
  sha256 "d13ba49b02c28183537dbf4c625e2d80179931ffb12e7cff64153c46f801852f"

  url "https://github.com/anntnzrb/cajon/releases/download/v#{version}/cajon.zip"
  name "cajon"
  desc "Workspace manager in the style of dwm and i3, without tiling"
  homepage "https://github.com/anntnzrb/cajon"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "cajon.app"
  binary "#{appdir}/cajon.app/Contents/MacOS/cajon"

  # Apple has not notarized the app, so macOS would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/cajon.app"]
  end

  # It returns every window before it quits. After an upgrade, Homebrew opens it again.
  # A launchctl line would also run in an upgrade and stop that.
  uninstall quit: "io.github.anntnzrb.cajon"

  zap script: {
        executable:   "#{appdir}/cajon.app/Contents/MacOS/cajon",
        args:         ["unregister"],
        must_succeed: false,
      },
      trash:  [
        "~/.config/cajon",
        "~/Library/Application Support/cajon",
        "~/Library/Logs/cajon.log",
      ]

  caveats <<~EOS
    Open cajon once, and allow it to control windows. It starts at every login:
      open -a cajon
      https://github.com/anntnzrb/cajon/blob/main/docs/install.md#allow-it-to-control-windows

    To remove it with its settings and its permission:
      brew uninstall --zap cajon
  EOS
end
