class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.169"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.169/planton-os-v0.0.169-darwin-arm64"
      sha256 "31aeb8290c0749afb0d38fbaa5a15726ba237e95046a8f7a4c4159dd68901944"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.169/planton-os-v0.0.169-darwin-amd64"
      sha256 "1a9909eeabe9b44ebdf893a83a1dc08bccf56236723b06f483b89b582b0ccec8"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.169/planton-os-v0.0.169-linux-arm64"
      sha256 "d690413073c665629b845119c59be98d01d45b5e4653ab82e194cc60464cd4b8"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.169/planton-os-v0.0.169-linux-amd64"
      sha256 "fce0ae8ecae18d5492043fc6748960d8512a927de7df13f5bf853cdad8b82cd1"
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
