class Yazi < Formula
  desc "Yazi fork with iTerm2 + tmux image preview fix"
  homepage "https://github.com/jiyeqian/yazi"
  version "dbb0cc0-iterm2-tmux.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jiyeqian/yazi/releases/download/dbb0cc0-iterm2-tmux.1/yazi-dbb0cc0-iterm2-tmux.1-aarch64-apple-darwin.zip"
      sha256 "a9a33ae42576e2a7698920a7594094f4a4f3c0cb991ae37e5f86cc81c76a0d61"
    else
      url "https://github.com/jiyeqian/yazi/releases/download/dbb0cc0-iterm2-tmux.1/yazi-dbb0cc0-iterm2-tmux.1-x86_64-apple-darwin.zip"
      sha256 "3987125c473efcd24ca98d2b4794848e9988086c5724f72e5c9f779e1179ef0d"
    end
  end

  def install
    bin.install "yazi"
    bin.install "ya"

    bash_completion.install "completions/yazi.bash" => "yazi"
    zsh_completion.install "completions/_yazi"
    fish_completion.install "completions/yazi.fish"

    bash_completion.install "completions/ya.bash" => "ya"
    zsh_completion.install "completions/_ya"
    fish_completion.install "completions/ya.fish"
  end

  test do
    assert_match "Yazi", shell_output("#{bin}/yazi --version")
    assert_match "Ya", shell_output("#{bin}/ya --version")
  end
end
