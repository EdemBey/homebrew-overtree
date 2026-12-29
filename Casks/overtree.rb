cask "overtree" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:          "97bc32b1bed631e98e7f08b8dcd5f6d19a7bf3004a807ae1d1320b03b7907411",
         intel:        "ae2de13871fa27799403161c6fdf4eb86e7d55d2a05554c0df705eb63e4408f1",
         x86_64_linux: "5bdcc27444b862be28094aa174ed670de74a7e0534e23c37adfd121230952491"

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
