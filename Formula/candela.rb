# typed: false
# frozen_string_literal: true

class Candela < Formula
  desc "LLM observability proxy — traces, costs, budgets for AI dev tools"
  homepage "https://github.com/candelahq/candela"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/candelahq/candela/releases/download/v0.12.4/candela_0.12.4_Darwin_universal.tar.gz"
      sha256 "54d430d4ab8f50d02346dfae21894c9cd42de3521a766be9218ec79bb23238e2"
    end
    on_intel do
      url "https://github.com/candelahq/candela/releases/download/v0.12.4/candela_0.12.4_Darwin_universal.tar.gz"
      sha256 "54d430d4ab8f50d02346dfae21894c9cd42de3521a766be9218ec79bb23238e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/candelahq/candela/releases/download/v0.12.4/candela_0.12.4_Linux_amd64.tar.gz"
      sha256 "aa081f456077984e291348972ba9563da62810d9d56965c5c862ebf4f5793b5c"
    end
    on_arm do
      url "https://github.com/candelahq/candela/releases/download/v0.12.4/candela_0.12.4_Linux_arm64.tar.gz"
      sha256 "c79344a8df9411d059f2d21fe0b4f642b2de953cfeb6526478a67e628951a18a"
    end
  end

  def install
    bin.install "candela"
  end

  def caveats
    <<~EOS
      To get started, create a config file:

        mkdir -p ~/.config/candela
        cat > ~/.config/candela/config.yaml <<EOF
        port: 8181
        providers:
- name: google
  models: ["gemini-2.5-pro", "gemini-2.5-flash", "gemini-3.5-flash"]
- name: anthropic
  models: ["claude-sonnet-4-20250514"]
        vertex_ai:
project: YOUR_GCP_PROJECT
region: us-central1
        EOF

      Authenticate (no gcloud required):
        candela auth login             # GCP OAuth2 (default)
        candela auth login --provider aws  # AWS SSO/access keys

      Then run:
        candela start          # background daemon
        candela status         # check running state
        candela run            # foreground (debug)

      Management UI: http://127.0.0.1:8181/_local/

      Or as a login service:
        brew services start candela
    EOS
  end

  service do
    run [opt_bin/"candela", "run"]
    keep_alive true
    log_path var/"log/candela.log"
    error_log_path var/"log/candela.log"
  end

  test do
    system "#{bin}/candela", "version"
  end
end
