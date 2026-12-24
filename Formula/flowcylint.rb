class Flowcylint < Formula
  desc "Linter CLI and WASI rule runner for Flowcy"
  homepage "https://github.com/rxtech-lab/flowcylint"
  version "1.5.0"

  on_macos do
    on_arm do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-darwin-arm64.zip"
      sha256 "d1cd5ba4f18d7054062ce3090f8eb2f1552516939d0e294ce63445cedc8c2be1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-linux-arm64.zip"
      sha256 "b11e836f103498e3206f42294894d52a704d6af3497fae8580f4cb21f1d0dccb"
    end
    on_intel do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-linux-amd64.zip"
      sha256 "6f2f7cb0f3a0e6e8535bff8feb35ff634084756ec5931c26e3a8d3039d8ad314"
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
