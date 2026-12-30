cask "overtree" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.1"
  sha256 arm:          "bc3c0c50f870d03ae2e571b3c03a47f892e2df550f25bc87657a81fd6d168dc3",
         intel:        "59943a019eda543fc66d537214cb6ab5d05befa781cbf635d5547f055725d0f4",
         x86_64_linux: "801391fa1f625b7c0087a857315863a47b6cac0bbaf33452903687004b52953d"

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
