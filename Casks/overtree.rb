cask "overtree" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "729633d42346d5f170a77506ff798fd78ffdff36a16f26c1ca838d21a59c5624",
         intel: "ae4637dc112f2fbc901d46d7b74434f6b140ff8c65d7a30fc29fe2f11158b26d"

  url "https://github.com/EdemBey/overtree/releases/download/v#{version}/overtree_#{version}_#{arch}.dmg"
  name "overtree"
  desc "Edit, build, compare and sync Overleaf and git LaTeX projects locally"
  homepage "https://edembey.github.io/overtree/"

  depends_on :macos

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
