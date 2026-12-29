class IrkkiNoweb < Formula
  desc "Terminal IRC client without browser access"
  homepage "https://rnocx.github.io/irkki/"
  url "https://github.com/rnocx/irkki/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "f4d24337ced74fadd9ac506f60ae1bb5628419b235dd56ed6ce969d2b503ff07"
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
