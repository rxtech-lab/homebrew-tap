class Flowcylint < Formula
  desc "Linter CLI and WASI rule runner for Flowcy"
  homepage "https://github.com/rxtech-lab/flowcylint"
  version "1.6.0"

  on_macos do
    on_arm do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-darwin-arm64.zip"
      sha256 "ef50d84d95eddd5b0e7865eff542a1c6ab9a348c8aabc7dcc58e36e553ce4df2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-linux-arm64.zip"
      sha256 "ae9ed9bb7a09317d0f505168a89e3fbe649a3aa4a4acdac1544830fa64e4b8ff"
    end
    on_intel do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-linux-amd64.zip"
      sha256 "5bb533694b5d14dc91718b837014d7f035b4180245f267110d62188fe7e6fffd"
    end
  end

  def install
    bin.install "flowcylint"
    bin.install "flowcylint-swift" if OS.mac?
  end

  test do
    output = shell_output("#{bin}/flowcylint version")
    assert_match version.to_s, output
  end
end
