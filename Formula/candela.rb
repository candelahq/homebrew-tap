# typed: false
# frozen_string_literal: true

class Candela < Formula
  desc "LLM observability proxy — traces, costs, budgets for AI dev tools"
  homepage "https://github.com/candelahq/candela"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/candelahq/candela/releases/download/v0.12.7/candela_0.12.7_Darwin_universal.tar.gz"
      sha256 "50074ed624a7d2789e99a2e8973b4ee04c75efa6bfad25229394f15008a20ee3"
    end
    on_intel do
      url "https://github.com/candelahq/candela/releases/download/v0.12.7/candela_0.12.7_Darwin_universal.tar.gz"
      sha256 "50074ed624a7d2789e99a2e8973b4ee04c75efa6bfad25229394f15008a20ee3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/candelahq/candela/releases/download/v0.12.7/candela_0.12.7_Linux_amd64.tar.gz"
      sha256 "f1ab6a91b07a258f07c7dfa8e9069bbe55dda0db53d594154292c4fef2f47a10"
    end
    on_arm do
      url "https://github.com/candelahq/candela/releases/download/v0.12.7/candela_0.12.7_Linux_arm64.tar.gz"
      sha256 "8b917cc4c10780ee37be19961f894ff4adb36d62d3be0df1b90ae6c1a658af3c"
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
