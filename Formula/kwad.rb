class Kwad < Formula
  desc "Review and clear out files, one approved change at a time"
  homepage "https://github.com/naay99999/kwad"
  url "https://github.com/naay99999/kwad/releases/download/v0.1.0/kwad-0.1.0-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "781c0088a6b444e92f93d6b2458a8e96393711905e818bf46b52e587d987332b"
  license "MIT"

  depends_on :macos

  def install
    bin.install "kwad"
  end

  test do
    (testpath/"Downloads/a.txt").write "same"
    (testpath/"Downloads/a (1).txt").write "same"
    assert_match "Identical to a.txt", shell_output("#{bin}/kwad scan")
  end
end
