class Semgrep-remote-tool < Formula
    desc "Automated Semgrep update and rules checking"
    homepage "https://github.com/ajb12197/homebrew-semgrep-remote-tool"
    url "https://github.com/ajbutt/homebrew-semgrep-remote-tool/releases/download/v12.19.7/semgrep-remote-tool-12.19.7.tar.gz"
    sha256 "4bc8c5783f683fd1bdcab9af3102fd2bdc0bb45b676bdbe6ccca325e81a1c5df"
    version "12.19.7"

    def install
        bin.install Dir["*"]
        Dir["#{bin}/*"].each do |f|
        system "codesign", "--force", "--sign", "-", f if File.file?(f)
        end
      end

    def caveats
        <<~EOS
        To finish installation, add the following line to .zshrc or .bashrc  
  source #{bin}/completion.sh
Then reopen your terminal app
        EOS
    end
    end
