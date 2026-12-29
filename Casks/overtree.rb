cask "overtree" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.1"
  sha256 arm:          "6c1b2b5305044d1cb768ad91efece6b518b3c709e72a7534538545d2efc08645",
         intel:        "5a5a88e950da2e47143572844aed339322696bca651a79bc88cb28d7ad515290",
         x86_64_linux: "b44da3bd0724d95d40b06d45e8482b1894a1177dc5d1ef5d33a2c49670166098"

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
