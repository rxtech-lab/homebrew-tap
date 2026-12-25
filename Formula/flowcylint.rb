class Flowcylint < Formula
  desc "Linter CLI and WASI rule runner for Flowcy"
  homepage "https://github.com/rxtech-lab/flowcylint"
  version "1.6.1"

  on_macos do
    on_arm do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-darwin-arm64.zip"
      sha256 "c1401f9bc7f95b753d50374685d7d07b2e10c94ca908fc44d6b50618c9935823"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-linux-arm64.zip"
      sha256 "09c2acc4227df4f82b7cf72eee29379804b092a5b3ac8234a33778702bb6931e"
    end
    on_intel do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-linux-amd64.zip"
      sha256 "617aedbba5cd24af6b898b59b738c477e17617d6d562d97d7a09075581cd0df4"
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
