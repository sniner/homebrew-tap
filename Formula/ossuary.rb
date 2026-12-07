class Ossuary < Formula
  desc "Personal archive of everything, with everything known about it"
  homepage "https://github.com/sniner/ossuary"
  license "Apache-2.0"

  # ossuary-extract-pdf reads documents through poppler's pdftotext.
  depends_on "poppler"

  on_macos do
    url "https://github.com/sniner/ossuary/releases/download/v0.28.1/ossuary-v0.28.1-macos-universal.tar.gz"
    sha256 "a401577f718a329b86de961cc8fddbfa5b66d8322fc46bd280358b8db6de0c6e"
  end

  on_linux do
    on_intel do
      url "https://github.com/sniner/ossuary/releases/download/v0.28.1/ossuary-v0.28.1-x86_64-linux-musl.tar.gz"
      sha256 "13ad8203ef0048fc32e6f02736ea0e6e50e93032b51ac94a70101e69809cf21a"
    end
    on_arm do
      url "https://github.com/sniner/ossuary/releases/download/v0.28.1/ossuary-v0.28.1-aarch64-linux-musl.tar.gz"
      sha256 "6fbd8d3d49b01e90fb4292b86f66bde9b04caaa27b9222db652236af029e20c5"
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
