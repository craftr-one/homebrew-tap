class Craftr < Formula
  desc "Work on GitHub issues with your own coding agent"
  homepage "https://craftr.one"
  url "https://raw.githubusercontent.com/craftr-one/homebrew-tap/v0.4.0/packages/craftr-0.4.0.tar.gz"
  sha256 "7a960f7a915520c1f6bcde054fc0e7e65cdf01d362548ede5599f0d94a02a23f"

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
