class Craftr < Formula
  desc "Work on GitHub issues with your own coding agent"
  homepage "https://craftr.one"
  url "https://raw.githubusercontent.com/craftr-one/homebrew-tap/v0.9.0/packages/craftr-0.9.0.tar.gz"
  sha256 "048ecd34b45cba552c1c04e080626235a8dbb830202f9b19274e6d23e9b15804"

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
