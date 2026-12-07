class Ossuary < Formula
  desc "Personal archive of everything, with everything known about it"
  homepage "https://github.com/sniner/ossuary"
  license "Apache-2.0"

  # ossuary-extract-pdf reads documents through poppler's pdftotext.
  depends_on "poppler"

  on_macos do
    url "https://github.com/sniner/ossuary/releases/download/v0.28.0/ossuary-v0.28.0-macos-universal.tar.gz"
    sha256 "298246fd8cb886a7b87f6e43b31416ad81c5a855696534f3d9937d8453106428"
  end

  on_linux do
    on_intel do
      url "https://github.com/sniner/ossuary/releases/download/v0.28.0/ossuary-v0.28.0-x86_64-linux-musl.tar.gz"
      sha256 "d27149be03af2eb14e06211e1c7f772ed416cc551cb91610172b99b259a11f14"
    end
    on_arm do
      url "https://github.com/sniner/ossuary/releases/download/v0.28.0/ossuary-v0.28.0-aarch64-linux-musl.tar.gz"
      sha256 "9103bfdc52276487f918fee6477e498520b19279e96b97f46c661a95a7f2347b"
    end
  end

  def install
    bin.install "ossuary", "ossuary-mount", "ossuary-mailvault", "ossuary-fix",
                "ossuary-sync", "ossuary-extract-image", "ossuary-extract-mail",
                "ossuary-extract-packed", "ossuary-extract-pdf"
  end

  def caveats
    on_linux do
      <<~EOS
        ossuary-mount mounts through fusermount3, which comes with your
        distribution's fuse3 package, not with Homebrew.
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ossuary --version")
    assert_match version.to_s, shell_output("#{bin}/ossuary-mailvault --version")
    assert_match version.to_s, shell_output("#{bin}/ossuary-sync --version")
    assert_match "pdf", shell_output("#{bin}/ossuary-extract-pdf --identify")
  end
end
