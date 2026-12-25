cask "overtree" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.5"
  sha256 arm:          "729633d42346d5f170a77506ff798fd78ffdff36a16f26c1ca838d21a59c5624",
         intel:        "ae4637dc112f2fbc901d46d7b74434f6b140ff8c65d7a30fc29fe2f11158b26d",
         x86_64_linux: "a629e151723bdb51222423ee8d6d9901364988e0a06e2d8b65bf1358743902c9"

  on_macos do
    url "https://github.com/EdemBey/overtree/releases/download/v#{version}/overtree_#{version}_#{arch}.dmg"

    app "overtree.app"

    zap trash: [
      "~/Library/Application Support/dev.overtree.overtree",
      "~/Library/Caches/dev.overtree.app",
      "~/Library/Caches/dev.overtree.overtree",
      "~/Library/Preferences/dev.overtree.app.plist",
      "~/Library/WebKit/dev.overtree.app",
    ]

    caveats <<~EOS
      overtree is not notarized by Apple, so macOS blocks the first start.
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

  name "overtree"
  desc "Edit, build, compare and sync Overleaf and git LaTeX projects locally"
  homepage "https://edembey.github.io/overtree/"
end
