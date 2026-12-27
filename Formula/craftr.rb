class Craftr < Formula
  desc "Take tasks from Craftr and build them with your own coding agent"
  homepage "https://craftr.one"
  url "https://raw.githubusercontent.com/craftr-one/homebrew-tap/v0.1.0/packages/craftr-0.1.0.tar.gz"
  sha256 "1d1875ebb182e7a85d7dcbbe0ce02500d43bcfbb33e391da61b105e88e4ff713"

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
      After an update, restart the daemon if it is running:
        craftr stop && craftr start
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/craftr --version")
  end
end
