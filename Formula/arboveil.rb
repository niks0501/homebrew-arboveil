class Arboveil < Formula
  desc "Fast, isolated development worktrees for agents and developers"
  homepage "https://github.com/niks0501/arboveil"
  license "MIT"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/niks0501/arboveil/releases/download/v#{version}/arboveil_#{version}_darwin_arm64.tar.gz"
      sha256 "e3a843f418f3010a2f37def69c41f626522e446c79af9cb89703b300078402b2"
    end
    on_intel do
      url "https://github.com/niks0501/arboveil/releases/download/v#{version}/arboveil_#{version}_darwin_amd64.tar.gz"
      sha256 "621d64d1ea2b4343f790575c5999f9eef3800e34c8449c7401be5fda5f667aa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niks0501/arboveil/releases/download/v#{version}/arboveil_#{version}_linux_arm64.tar.gz"
      sha256 "43c2563066f3372aaa7e6e4690c20a6999ac9a2028285dc8cdd13c0166af5814"
    end
    on_intel do
      url "https://github.com/niks0501/arboveil/releases/download/v#{version}/arboveil_#{version}_linux_amd64.tar.gz"
      sha256 "dd0ecfea29964747c85559c581b88a91aed46f5a28644e656da62578de188f56"
    end
  end

  def install
    bin.install "arboveil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arboveil --version")
  end
end
