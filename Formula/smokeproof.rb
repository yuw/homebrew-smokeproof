class Smokeproof < Formula
  desc "PDF viewer and command-line tools, a fork of MuPDF"
  homepage "https://github.com/yuw/smokeproof"

  url "https://github.com/yuw/smokeproof/archive/refs/tags/v0.3.5.tar.gz"
  sha256 "c97c6b4eeb5f4bb0b86c206eb1e00e4d2018acb75ac1c9fbb0873fa046e0ede1"

  license "AGPL-3.0-or-later"

  depends_on "pandoc" => :build # manページをMarkdownから作る
  depends_on "pkgconf" => :build
  depends_on "brotli"
  depends_on "freetype"
  depends_on "gumbo-parser"
  depends_on "harfbuzz"
  depends_on "jbig2dec"
  depends_on "jpeg-turbo"
  depends_on "leptonica"
  depends_on "libarchive"
  depends_on :macos
  depends_on "openjpeg"
  depends_on "openssl@4"
  depends_on "tesseract"

  # GitHubのタグのtarballにはサブモジュールが入らない．システムのライブラリで
  # 代用できないもの（lcms2はMuPDF用の派生版，mujsとextractとcmark-gfmは
  # 内部ヘッダーを使う）だけを，SmokeProofのサブモジュールと同じコミットで取得する．
  # SmokeProofがサブモジュールを進めたら，ここのコミットとsha256も合わせて更新する
  resource "lcms2" do
    url "https://github.com/ArtifexSoftware/thirdparty-lcms2/archive/df469cee36b5ffe060ca4cb76d689bde1f1fc9f8.tar.gz"
    sha256 "3bc99dc23a804f0595e3966c938b3eda9fb6009d9c0ed6560cd8f41d2f81dc31"
  end

  resource "mujs" do
    url "https://github.com/ArtifexSoftware/mujs/archive/2c61a7bed7e7625c03c6e82e644a711ac4471c1e.tar.gz"
    sha256 "715ee396f9250e3d27a010b9f305ba2219fa5558b3f694792e4309d7057a0804"
  end

  resource "extract" do
    url "https://github.com/ArtifexSoftware/extract/archive/3f9aa0a4d58d6ad3fc9bba27d7e25b3d0462776a.tar.gz"
    sha256 "2dce9c7962516253d758a61f59fd8db08fe371168a35f3c91d3b4971d3b83646"
  end

  resource "cmark-gfm" do
    url "https://github.com/ArtifexSoftware/thirdparty-cmark-gfm/archive/74e0f5b6b62bbdd1e262c92f4bb2c6c871c6307e.tar.gz"
    sha256 "172099e1409f00b509532278cedcacd3d207ae5ea4819bd189c8b43aaac741da"
  end

  def install
    %w[lcms2 mujs extract cmark-gfm].each do |name|
      (buildpath/"thirdparty"/name).install resource(name)
    end

    # SmokeProofはいまのところMuPDFと同じ名前のファイル（mutool，mupdf-gl，libmupdf，
    # ヘッダー）をインストールする．Homebrewのmupdfと並べて入れられるよう，
    # 一式をlibexecに置き，コマンドだけを別名でbinに出す
    args = %W[
      build=release
      tesseract=yes
      verbose=yes
      prefix=#{libexec}
      CC=#{ENV.cc}
      USE_SYSTEM_LIBS=yes
      USE_SYSTEM_MUJS=no
    ]

    # macOSではMakerulesがlibcrypto以外のpkg-configを引かないので，ここで渡す
    [
      ["FREETYPE", "freetype2"],
      ["GUMBO", "gumbo"],
      ["HARFBUZZ", "harfbuzz"],
      ["LEPTONICA", "lept"],
      ["LIBJPEG", "libjpeg"],
      ["OPENJPEG", "libopenjp2"],
      ["TESSERACT", "tesseract"],
    ].each do |argname, libname|
      cflags = Utils.safe_popen_read("pkgconf", "--cflags", libname).strip
      args << "SYS_#{argname}_CFLAGS=#{cflags}"
      libs = Utils.safe_popen_read("pkgconf", "--libs", libname).strip
      args << "SYS_#{argname}_LIBS=#{libs}"
      args << "HAVE_SYS_#{argname}=yes"
    end

    # make installはHTMLの説明書も作ろうとし，それにはuniversal-ctagsなどが要る．
    # ライブラリとコマンドとmanページだけを入れる
    system "make", "install-libs", "install-apps", *args
    system "make", "man", *args
    (libexec/"share/man/man1").install Dir["build/man/*.1"]
    # README.mdとREADME.ja.mdがSmokeProofのREADME，README.MuPDFはMuPDFの元のREADME
    # CHANGES.SmokeProofはMuPDFからの改変点と日付の一覧（AGPL第5条a）
    doc.install "README.md", "README.ja.md", "README.MuPDF", "CHANGES", "CHANGES.SmokeProof", "COPYING"

    # smokeproofはsmokeproof-glの別名
    bin.install_symlink libexec/"bin/mutool" => "sptool"
    bin.install_symlink libexec/"bin/mupdf-gl" => "smokeproof-gl"
    bin.install_symlink libexec/"bin/mupdf-gl" => "smokeproof"

    # manページもコマンドの別名に合わせた名前で出す
    # （mutool-draw.1はsptool-draw.1，mupdf-gl.1はsmokeproof-gl.1とsmokeproof.1）
    (libexec/"share/man/man1").glob("*.1").each do |page|
      name = page.basename.to_s
      case name
      when /\Amutool/
        man1.install_symlink page => name.sub(/\Amutool/, "sptool")
      when "mupdf-gl.1"
        man1.install_symlink page => "smokeproof-gl.1"
        man1.install_symlink page => "smokeproof.1"
      end
    end
  end

  def caveats
    <<~EOS
      SmokeProof is installed next to Homebrew's mupdf under its own command names:
        smokeproof-gl  — the viewer (MuPDF's mupdf-gl)
        smokeproof     — the same viewer under a shorter name
        sptool         — the command-line tool (MuPDF's mutool)

      The library and headers are not linked into #{HOMEBREW_PREFIX}.
      They are in:
        #{opt_libexec}
    EOS
  end

  test do
    assert_match "Homebrew test", shell_output("#{bin}/sptool draw -F txt #{test_fixtures("test.pdf")}")
    # -vはSmokeProofのバージョンと，MuPDFからのフォークであることを表示する
    assert_match "sptool version #{version} (a fork of mutool from MuPDF", shell_output("#{bin}/sptool -v 2>&1")
    # ビューアーはテストのサンドボックスでは起動できないので，実行はしない
    assert_path_exists bin/"smokeproof-gl"
    assert_equal (bin/"smokeproof-gl").realpath, (bin/"smokeproof").realpath
    assert_path_exists man1/"sptool.1"
    # PDFの中身を調べるコマンド（0.2.0から）
    assert_match "MediaBox", shell_output("#{bin}/sptool inspect check #{test_fixtures("test.pdf")}")
    # 出力の言語は-Lで選べる（0.2.1から）
    assert_match "Page boxes", shell_output("#{bin}/sptool inspect check -L en #{test_fixtures("test.pdf")}")
    assert_match "ページボックス", shell_output("#{bin}/sptool inspect check -L ja #{test_fixtures("test.pdf")}")
    # sptool全体の出力の言語は，コマンドの前の-Lで選べる（0.2.2から）
    assert_match "Pages: 1", shell_output("#{bin}/sptool -L en info #{test_fixtures("test.pdf")}")
    assert_match "ページ数：1", shell_output("#{bin}/sptool -L ja info #{test_fixtures("test.pdf")}")
    assert_path_exists man1/"sptool-inspect.1"
  end
end
