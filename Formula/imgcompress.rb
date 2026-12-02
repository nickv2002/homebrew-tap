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
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.01.1/imgcompress-2026.12.01.1-macos-universal.tar.gz"
      sha256 "d14d4a3f21232c18a0dfe1a64e5d78edb26c7bb874b0d5fb69d084f7a1969957"
    end
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.01.1/imgcompress-2026.12.01.1-macos-universal.tar.gz"
      sha256 "d14d4a3f21232c18a0dfe1a64e5d78edb26c7bb874b0d5fb69d084f7a1969957"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.01.1/imgcompress-2026.12.01.1-linux-x86_64.tar.gz"
      sha256 "1f756f7a31e057d0e921e762afc374e02837d981e02531bbc5242ebbac41aa44"
    end
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.01.1/imgcompress-2026.12.01.1-linux-aarch64.tar.gz"
      sha256 "ac2ce5a37762a0596b1910dd711e3d4d6c3ebec4279c3ef4038d3150f297249a"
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
