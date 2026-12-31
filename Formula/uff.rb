class Uff < Formula
  desc "Find the process that keeps a volume from being ejected"
  homepage "https://github.com/sniner/uff"
  url "https://github.com/sniner/uff/releases/download/v0.1.0/uff-v0.1.0-macos-universal"
  sha256 "9a53977492ebd9e681c34ac60c5fe92d44428a317e9c23514059593bae5ef1da"
  license "GPL-3.0-or-later"

  depends_on :macos

  def install
    bin.install "uff-v#{version}-macos-universal" => "uff"
    # A release asset downloaded as a bare file has no executable bit.
    chmod 0755, bin/"uff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uff --version")

    # The system disk is refused with exit status 2.
    assert_match "system disk", shell_output("#{bin}/uff /usr 2>&1", 2)
  end
end
