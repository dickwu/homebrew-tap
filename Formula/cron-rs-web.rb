class CronRsWeb < Formula
  desc "Web dashboard for cron-rs — single binary with embedded Next.js UI"
  homepage "https://github.com/dickwu/cron-rs-web"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dickwu/cron-rs-web/releases/download/v#{version}/cron-rs-web-aarch64-apple-darwin.tar.gz"
      sha256 "9d501edfaf208b2fad2c4bb93e3f91be3df8c7859ad323439f998685a872e2f3"
    end

    on_intel do
      url "https://github.com/dickwu/cron-rs-web/releases/download/v#{version}/cron-rs-web-x86_64-apple-darwin.tar.gz"
      sha256 "1f7250e9985af734239a0c0f9c1d19b1298b54c301fcdfb3bfe80beafbdd787e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dickwu/cron-rs-web/releases/download/v#{version}/cron-rs-web-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4752331d11ca39919b08499a6af000a3125d67c3797b459d36b09629b6375ff"
    end

    on_intel do
      url "https://github.com/dickwu/cron-rs-web/releases/download/v#{version}/cron-rs-web-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd6c6779a04a1e487fcaaf0b6d571b7e77eb13ec250b081dc4622fde265b8242"
    end
  end

  def install
    bin.install "cron-rs-web-server"
  end

  def caveats
    <<~EOS
      cron-rs-web is the dashboard for a running cron-rs daemon
      (https://github.com/dickwu/cron-rs/releases):
        cron-rs init && cron-rs daemon

      Then start the web dashboard:
        cron-rs-web-server
        # Open http://localhost:3000
    EOS
  end

  test do
    assert_match "cron-rs", shell_output("#{bin}/cron-rs-web-server --help")
  end
end
