class ComicRenamer < Formula
  desc "Rename comic bundles into the layout a comic library app expects"
  homepage "https://github.com/bsns-casual/comic-renamer"
  url "https://github.com/bsns-casual/comic-renamer/releases/download/v0.1.0/comic-renamer-0.1.0-macos-universal.tar.gz"
  sha256 "7340502747015b4bab819241cd715a35d316a2a81dc8cd474918de4e0338b2f0"
  license "GPL-3.0-or-later"

  # macOS-only by construction: renamex_np, fclonefileat and
  # std::os::macos::fs::MetadataExt are Apple-gated.
  depends_on :macos

  def install
    bin.install "comic-renamer"
  end

  test do
    assert_match "comic-renamer #{version}", shell_output("#{bin}/comic-renamer --version")
  end
end
