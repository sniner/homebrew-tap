class Ossuary < Formula
  desc "Personal archive of everything, with everything known about it"
  homepage "https://github.com/sniner/ossuary"
  license "Apache-2.0"

  # ossuary-extract-pdf reads documents through poppler's pdftotext.
  depends_on "poppler"

  on_macos do
    url "https://github.com/sniner/ossuary/releases/download/v0.28.2/ossuary-v0.28.2-macos-universal.tar.gz"
    sha256 "c5664d37363dccc63fe9ccb8c7643f00b3f4fb7b2948a05a096e2e83b8f11c51"
  end

  on_linux do
    on_intel do
      url "https://github.com/sniner/ossuary/releases/download/v0.28.2/ossuary-v0.28.2-x86_64-linux-musl.tar.gz"
      sha256 "4075be110309e4e3432e3bd0674866d52966c835f064d3a88c14a735d92795f4"
    end
    on_arm do
      url "https://github.com/sniner/ossuary/releases/download/v0.28.2/ossuary-v0.28.2-aarch64-linux-musl.tar.gz"
      sha256 "75bd9bcc4be9c510828f59321694bd8e0b9bfcab10349c4add12ed3e173614e2"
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
