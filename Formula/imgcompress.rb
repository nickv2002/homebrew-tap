class Imgcompress < Formula
  desc "Compress and convert PNG, JPEG, WebP, GIF, AVIF, JPEG XL and HEIC images"
  homepage "https://nickv2002.github.io/ImageCompress/"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # One universal tarball serves both Mac architectures.
  on_macos do
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.11.28.2/imgcompress-2026.11.28.2-macos-universal.tar.gz"
      sha256 "d578ab454bb95968bcefd8075499e09cb7386790ea4e19d4b22bfa925f03b5a5"
    end
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.11.28.2/imgcompress-2026.11.28.2-macos-universal.tar.gz"
      sha256 "d578ab454bb95968bcefd8075499e09cb7386790ea4e19d4b22bfa925f03b5a5"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.11.28.2/imgcompress-2026.11.28.2-linux-x86_64.tar.gz"
      sha256 "f280ede1373edcfb58a7cbc5f9563d998b3376c033e633cfdc86128d697f96ba"
    end
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.11.28.2/imgcompress-2026.11.28.2-linux-aarch64.tar.gz"
      sha256 "aae82d6e29cf7b1f0d178cf270c5c11569c8e68f05b7a5a18d3c597ca29f9f51"
    end
  end

  def install
    # gifsicle stays private to imgcompress (in libexec) so it never clashes with Homebrew's gifsicle;
    # imgcompress resolves its bin/ link and finds it there.
    libexec.install "imgcompress", "gifsicle"
    (libexec/"licenses").install Dir["licenses/*"] if File.directory?("licenses")
    bin.install_symlink libexec/"imgcompress"
    generate_completions_from_executable(bin/"imgcompress", "completions")
    (man1/"imgcompress.1").write Utils.safe_popen_read(bin/"imgcompress", "man")
  end

  test do
    system bin/"imgcompress", "tools", "--check" # fails if the bundled gifsicle is not found
  end
end
