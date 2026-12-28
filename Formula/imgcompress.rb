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
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.3/imgcompress-2026.12.27.3-macos-universal.tar.gz"
      sha256 "7eac46906f8921ba0c28e2c8b212742001ee9e9a206c206ab4f09c993a839921"
    end
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.3/imgcompress-2026.12.27.3-macos-universal.tar.gz"
      sha256 "7eac46906f8921ba0c28e2c8b212742001ee9e9a206c206ab4f09c993a839921"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.3/imgcompress-2026.12.27.3-linux-x86_64.tar.gz"
      sha256 "5b9b68968660a6e7cc61beec286b3f83dbd77e3d47c9c83d8fd2dfd953ff5b64"
    end
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.3/imgcompress-2026.12.27.3-linux-aarch64.tar.gz"
      sha256 "0b9654204f60af1e99a694477a33c4a0cf3f25a42f5bb9f09119216575341bd2"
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
