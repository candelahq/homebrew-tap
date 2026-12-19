# typed: false
# frozen_string_literal: true

class Candela < Formula
  desc "LLM observability proxy — traces, costs, budgets for AI dev tools"
  homepage "https://github.com/candelahq/candela"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/candelahq/candela/releases/download/v0.12.10/candela_0.12.10_Darwin_universal.tar.gz"
      sha256 "6786793701ed27f715542067696ec6f8889f91892e8bfa1df3488f58623b7bea"
    end
    on_intel do
      url "https://github.com/candelahq/candela/releases/download/v0.12.10/candela_0.12.10_Darwin_universal.tar.gz"
      sha256 "6786793701ed27f715542067696ec6f8889f91892e8bfa1df3488f58623b7bea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/candelahq/candela/releases/download/v0.12.10/candela_0.12.10_Linux_amd64.tar.gz"
      sha256 "7e5ae8add296750f3ae720ccac92711d5a63cf0f43467c804793f1907331324d"
    end
    on_arm do
      url "https://github.com/candelahq/candela/releases/download/v0.12.10/candela_0.12.10_Linux_arm64.tar.gz"
      sha256 "f3786620ecec2bd776f8eb769201dd6d1a7628419776f17b3e4fa3ea49b856ae"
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
