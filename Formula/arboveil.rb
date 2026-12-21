class Arboveil < Formula
  desc "Fast, isolated development worktrees for agents and developers"
  homepage "https://github.com/niks0501/arboveil"
  license "MIT"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/niks0501/arboveil/releases/download/v#{version}/arboveil_#{version}_darwin_arm64.tar.gz"
      sha256 "9f53c09a36657e8bb3a0f810215c018641c3d38d654a7176ec6222e1a1b153cb"
    end
    on_intel do
      url "https://github.com/niks0501/arboveil/releases/download/v#{version}/arboveil_#{version}_darwin_amd64.tar.gz"
      sha256 "673eb1bd8a1ce1c07b75e775e8f7cdc370378aff346eac7bd59ed8cde8f2f4cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niks0501/arboveil/releases/download/v#{version}/arboveil_#{version}_linux_arm64.tar.gz"
      sha256 "27061334e25657d24fe03d1ea25c4a089bf4bf78bf7aa6f1b394506c32155684"
    end
    on_intel do
      url "https://github.com/niks0501/arboveil/releases/download/v#{version}/arboveil_#{version}_linux_amd64.tar.gz"
      sha256 "f54fb509ab370808590194aad07d06b7a5c3fca4e1f26b1ded999061be2d163c"
    end
  end

  def install
    bin.install "arboveil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arboveil --version")
  end
end
