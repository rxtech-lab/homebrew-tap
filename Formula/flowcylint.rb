class Flowcylint < Formula
  desc "Linter CLI and WASI rule runner for Flowcy"
  homepage "https://github.com/rxtech-lab/flowcylint"
  version "1.3.0"

  on_macos do
    on_arm do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-darwin-arm64.zip"
      sha256 "3991c5f9e558a9443d750c085f4af3415e6da291242da898401688562669d393"
    end
    on_intel do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-darwin-amd64.zip"
      sha256 "110c22c66a4aa8246adc1730bb7df0719d7f736832f73e298babdda6728f8039"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-linux-arm64.zip"
      sha256 "846d201470c8dc4744cad2b084d90a1bf9996c61ae05fca81b82d41bbb896ca1"
    end
    on_intel do
      url "https://github.com/rxtech-lab/flowcylint/releases/download/v#{version}/flowcylint-linux-amd64.zip"
      sha256 "af2916bc14860e68e05f681b41181dd739d89001cf013b7daba22a766e008247"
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
