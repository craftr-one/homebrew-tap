class Craftr < Formula
  desc "Work on GitHub issues with your own coding agent"
  homepage "https://craftr.one"
  url "https://raw.githubusercontent.com/craftr-one/homebrew-tap/v0.3.0/packages/craftr-0.3.0.tar.gz"
  sha256 "17b153d83ca8b4ffbf17fe488ea32e90ae573185d8149a4d9d0f5ebdd4fa6688"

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
