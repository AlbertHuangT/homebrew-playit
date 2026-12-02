class Playit < Formula
  desc "playit.gg tunnel client - expose self-hosted game servers to the internet"
  homepage "https://playit.gg"
  url "https://github.com/playit-cloud/playit-agent/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "c3b1a58c638dc4a67be338418cb117b9ae28d9e9e94d7be1e943969170fce765"
  license "BSL-1.1"
  version "2.1.0"

  head "https://github.com/playit-cloud/playit-agent.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(root: prefix, path: "packages/playit-cli")
    system "cargo", "install", *std_cargo_args(root: prefix, path: "packages/playitd")
    # Create a convenience alias so both `playit` and `playit-cli` work
    bin.install_symlink bin/"playit-cli" => "playit" if (bin/"playit-cli").exist?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playit-cli version")
  end
end
