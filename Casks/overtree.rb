cask "overtree" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.3"
  sha256 arm:          "0121e5e0a0fc0c7e0c4274637c52fe39132ef2e3bc9ad078bf1719f0f500e7e9",
         intel:        "f479028588c45360044f2fb756f48b1a14fd1fa997e7bbc3d1cf25534671fa2d",
         x86_64_linux: "b45276c52b94c48b3f454a33c98f9f4411693eff1799e0c87ec168a2ad659ac8"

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
