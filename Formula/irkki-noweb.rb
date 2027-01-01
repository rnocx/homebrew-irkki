class IrkkiNoweb < Formula
  desc "Terminal IRC client without browser access"
  homepage "https://rnocx.github.io/irkki/"
  url "https://github.com/rnocx/irkki/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "1cc3a7bb95d5bc01f401bce03951701730c71440178d402b3d1b529350c8d3bc"
  license "MIT"

  depends_on "go" => :build

  conflicts_with "irkki", because: "both install an irkki executable"

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = "-X github.com/rnocx/irkki/internal/version.Version=#{version}"
    system "go", "build", *std_go_args(output: bin/"irkki", ldflags: ldflags, tags: "noweb"), "./cmd/irkki"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "Irkki #{version}", shell_output("#{bin}/irkki --version")
    assert_match "terminal interface", shell_output("#{bin}/irkki --help 2>&1")
  end
end
