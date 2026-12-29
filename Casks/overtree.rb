cask "overtree" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.2"
  sha256 arm:          "d066389d96d0cda4b670c162fd0d44217be71b5bb12bea291953a8180645db68",
         intel:        "d5187357c02fdf4d903dab5053f2c6c671a7f700aeeadfd422925bcbe4cb985f",
         x86_64_linux: "e32d97800cf4403100a3700539fd08768d05a02870a1d23cb2ba46fbbe58ecbe"

  on_macos do
    url "https://github.com/EdemBey/overtree/releases/download/v#{version}/OverTree_#{version}_#{arch}.dmg"

    app "OverTree.app"

    zap trash: [
      "~/Library/Application Support/dev.overtree.overtree",
      "~/Library/Caches/dev.overtree.app",
      "~/Library/Caches/dev.overtree.overtree",
      "~/Library/Preferences/dev.overtree.app.plist",
      "~/Library/WebKit/dev.overtree.app",
    ]

    caveats <<~EOS
      OverTree is not notarized by Apple, so macOS blocks the first start.
      Open it once, then allow it in System Settings > Privacy & Security > Open Anyway.

      It needs a TeX distribution with latexmk, for example:
        brew install --cask mactex-no-gui
    EOS
  end
  on_linux do
    url "https://github.com/EdemBey/overtree/releases/download/v#{version}/overtree_#{version}_amd64.AppImage"

    depends_on arch: :x86_64

    app_image "overtree_#{version}_amd64.AppImage", target: "overtree.AppImage"

    caveats <<~EOS
      It needs git and a TeX distribution with latexmk and synctex on the PATH.
      TeX is not sandboxed on Linux: build only projects you trust.
    EOS
  end

  name "OverTree"
  desc "Edit, build, compare and sync Overleaf and git LaTeX projects locally"
  homepage "https://edembey.github.io/overtree/"
end
