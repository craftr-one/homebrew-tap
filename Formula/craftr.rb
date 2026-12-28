class Craftr < Formula
  desc "Work on GitHub issues with your own coding agent"
  homepage "https://craftr.one"
  url "https://raw.githubusercontent.com/craftr-one/homebrew-tap/v0.6.0/packages/craftr-0.6.0.tar.gz"
  sha256 "297407d18c4f37d9da982b1ddf288b020f4a33ced1107b81315ad2aaa5f4c9ad"

  depends_on "gh"
  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"craftr").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/craftr.mjs" "$@"
    SH
  end

  def caveats
    <<~TEXT
      Connect this computer to your account:
        craftr plug
      Log in to GitHub, for forks and pull requests:
        gh auth login
      After an update, restart the daemon if it is running:
        craftr stop && craftr start
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/craftr --version")
  end
end
