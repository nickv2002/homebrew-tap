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
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.01.2/imgcompress-2026.12.01.2-macos-universal.tar.gz"
      sha256 "7dee026b691cddda7bb8d77d77a6ab71e5df7712bcd85a2238d47ce2bed14631"
    end
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.01.2/imgcompress-2026.12.01.2-macos-universal.tar.gz"
      sha256 "7dee026b691cddda7bb8d77d77a6ab71e5df7712bcd85a2238d47ce2bed14631"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.01.2/imgcompress-2026.12.01.2-linux-x86_64.tar.gz"
      sha256 "257dcf7eaaa881195fefbf42a3a0de29e08011f4ef4e040298401195f2a935a0"
    end
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.01.2/imgcompress-2026.12.01.2-linux-aarch64.tar.gz"
      sha256 "584120320003fe83618e9b5b423872b4e4b9076fc6c4d3621a97e434100434de"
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
