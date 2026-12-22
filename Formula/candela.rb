# typed: false
# frozen_string_literal: true

class Candela < Formula
  desc "LLM observability proxy — traces, costs, budgets for AI dev tools"
  homepage "https://github.com/candelahq/candela"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/candelahq/candela/releases/download/v0.13.0/candela_0.13.0_Darwin_universal.tar.gz"
      sha256 "42dd819f84bedf0e17cabd48a9aebffed02fedfbbbce1c66ae7d6846157682d9"
    end
    on_intel do
      url "https://github.com/candelahq/candela/releases/download/v0.13.0/candela_0.13.0_Darwin_universal.tar.gz"
      sha256 "42dd819f84bedf0e17cabd48a9aebffed02fedfbbbce1c66ae7d6846157682d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/candelahq/candela/releases/download/v0.13.0/candela_0.13.0_Linux_amd64.tar.gz"
      sha256 "8e0d65fbcda08c1da6b63c635293421e95f671ce570eb0773c6248f6a8c20ce1"
    end
    on_arm do
      url "https://github.com/candelahq/candela/releases/download/v0.13.0/candela_0.13.0_Linux_arm64.tar.gz"
      sha256 "471fe870bfbe539fb1d5b5ccb2fcb1fdd40e53e8fbe6c5ec4703ef31b57416f1"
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
