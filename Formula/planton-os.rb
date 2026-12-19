class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.175"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.175/planton-os-v0.0.175-darwin-arm64"
      sha256 "63e3e9fa8c6fee3ee562a425ca71958d1fdd81ab8d5fa0130b83603cf5ce700c"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.175/planton-os-v0.0.175-darwin-amd64"
      sha256 "99b3e0c3314d74ce38d2b1b602f25163ecb445f46e1989d9461a1b231dce716e"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.175/planton-os-v0.0.175-linux-arm64"
      sha256 "5d599e0e99749b8709a6f1b5e25b3b4fa993635becde89a269b215c065c02808"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.175/planton-os-v0.0.175-linux-amd64"
      sha256 "4ae9161bd03fa22e55ffc0873326eb970087cd17db467650edd5cf03034ebba4"
    end
  end

  # The status system's sign-in (planton-os status login) runs through Cloudflare's own CLI.
  depends_on "cloudflared"

  def install
    bin.install Dir["planton-os-*"].first => "planton-os"
  end

  test do
    system "#{bin}/planton-os", "version"
  end
end
