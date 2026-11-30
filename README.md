<div align="center">
<h1 align="center">📱 My Portofolio Mobile</h1>
<p align="center">Portofolio Mobile App for PBP</p>

Nama: Risyad Athaya Muhammad

NPM: 2506595890

Kelas: PBP F
</div>

## ⚙️ How to Run
1. **Clone this repository** from terminal using the following command
   ```bash
   $ git clone https://github.com/RisyadAthaya/myportofolio_mobile.git
   ```
   then go to the project root directory
   ```bash
   $ cd myportofolio_mobile
   ```
2. **Install the dependencies** listed in pubspec.yaml using the following command (make sure the
   Flutter SDK is already installed)
   ```bash
   $ flutter pub get
   ```
3. **Prepare a device** by starting an Android emulator / iOS simulator, or by connecting a physical
   device with USB debugging enabled, then check that it is detected using the following command
   ```bash
   $ flutter devices
   ```
4. **Run the app** using the following command
   ```bash
   $ flutter run
   ```
   then wait until the build finishes and the app will open on the selected device.

## ❓ Reflective Questions

### Tugas 7

1. Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak
   (parent-child) bekerja antar-widget!

Widget tree adalah struktur dari semua widget yang membentuk tampilan dari aplikasi Flutter.
Parent adalah widget yang membungkus widget-widget lain (yang berupa childnya). Dalam website,
mungkin bisa kita miripkan dengan div. Tetapi ada sedikit perbedaan, salah satunya adalah data dan
tema dari parent widget mengalir ke bawah ke child.

2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!

- MyHomePage = Widget custom untuk halaman utama
- Scaffold = Kerangka dasar halaman
- AppBar = Bar di bagian atas halaman
- Text = Menampilkan teks
- Padding = Ngasih jarak di sekeliling child
- Column = Nyusun child secara vertikal
- Row = Nyusun child secara horizontal
- SizedBox = Kasih jarak fixed antar-widget
- Center = Nempatin child di tengah
- GridView = Nampilin child dengan jumlah kolom tetap
- InfoCard = Kartu yang nampilin info tentang saya
- ItemCard = Kartu menu portofolio
- Card = Kartu
- Container = Wadah buat ngatur ukuran, dll
- Material = Menyediakan tampilan bergaya Material
- InkWell = Membuat area bisa ditekan
- Icon = Ikon
- SnackBar = Pesan yang muncul di bawah layar
- ScaffoldMessenger = Menampilkan SnackBar di Scaffold
- MaterialApp = Root widget

3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root 
   widget pada aplikasi Flutter!

MaterialApp adalah widget yang membungkus aplikasi dan menyediakan konfigurasi design. Hal-hal
seperti tema, navigasi, dan lainnya diatur dalam widget ini sehingga dipakai sebagai root widget.

4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih
   StatelessWidget dan kapan harus menggunakan StatefulWidget?

StatelessWidget bisa kita ibaratkan sebagai website dengan hanya html dan css (tidak persis, tapi
kurang lebih mirip). Jadi, setelah widgetnya dibuild, tidak ada lagi state yang berubah. Sedangkan,
StatefulWidget punya state yang bisa berubah selama aplikasi berjalan.

Pilih StatelessWidget ketika tampilannya statis atau bergantung hanya pada data eksternal. Pilih
StatefulWidget kalau tampilan perlu berubah karena interaksi pengguna atau data dinamis.

5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode
   build?

BuildContext adalah objek yang dapat diakses untuk melihat data apa saja yang bisa diakses oleh
sebuah widget. BuildContext bisa dibilang sebagai objek yang merepresentasikan posisi widget di
widget tree.

Penggunaannya berada di bagian build widget. Biasanya diakses dengan menggunakan metode of(),
seperti Theme.of(context).colorScheme.secondary.

6. Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak
   bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?

Hot reload mengapply kode yang baru diubah ke aplikasi yang sedang berjalan, membangun ulang widget
tree tanpa menghilangkan state aplikasi. Sedangkan, hot restart menjalankan ulang aplikasi dari
awal sehingga kode dikompilasi ulang dan semua state direset ke state awal.

Full restart benar-benar mematikan aplikasi sepenuhnya dan membangun ulang dari nol. Hot restart
diperlukan ketika ada nilai variabel global atau field static. Selain itu, bisa juga karena ada
perubahan pada main().

### Tugas 8
1. Jelaskan perbedaan antara Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop().
   Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi
   Home di drawer membawa pengguna kembali ke halaman utama.

- Navigator.push() = Menaruh halaman baru di atas halaman yang sedang tampil. Halaman lama tetap
  ada, jadi pengguna bisa kembali.
- Navigator.pushReplacement() = Mengganti halaman yang sedang tampil dengan halaman baru. Halaman
  lama dibuang dari stack, jadi tidak bisa kembali ke halaman itu.
- Navigator.pop() = Membuang halaman paling atas dari stack sehingga pengguna kembali ke halaman
  sebelumnya.

Untuk membuka formulir dari kartu aksi, Navigator.push() dipakai di onTap, supaya pengguna bisa
kembali ke halaman utama setelah selesai atau membatalkan pengisian. Lalu, opsi Home di drawer
memakai Navigator.pushReplacement() ke MyHomePage. Halaman yang sedang dibuka diganti dengan
halaman utama, sehingga stack tidak menumpuk setiap kali pengguna memilih menu.

2. Bagaimana susunan Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten?
   Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.

Scaffold adalah kerangka halaman, AppBar adalah bar judul di atas, dan Drawer adalah menu samping
untuk berpindah halaman. Kalau semua halaman memakai susunan yang sama, pengguna selalu tahu letak
judul dan menu navigasi, sehingga aplikasi terasa satu kesatuan. Contoh warna tema: warna portofolio
diatur sekali di ThemeData pada MaterialApp, lalu dipakai lewat
Theme.of(context).colorScheme.primary. Di MyHomePage, AppBar memakainya sebagai backgroundColor.
Di FormPage, AppBar dan tombol Simpan memakai warna yang sama.

3. Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan
   widget penggulir ketika ruang layar terbatas.

Formulir disusun vertikal dengan Column di dalam Padding, sehingga urutan field mudah diikuti dari
atas ke bawah dan sesuai pola aplikasi mobile pada umumnya.

- Padding = Memberi jarak antara isi formulir dan tepi layar.
- SizedBox = Memberi jarak tetap antar-field supaya tidak berdempetan.
- SingleChildScrollView = Membuat isi formulir bisa digulir.

Saat ruang layar terbatas (HP kecil, mode landscape, atau papan ketik muncul), Column bisa
melebihi tinggi layar dan menyebabkan error overflow. Dengan SingleChildScrollView, pengguna tetap
bisa menggulir untuk menjangkau semua field dan tombol Simpan.

4. Apa peran GlobalKey<FormState>, validator, dan validate() saat tombol Simpan ditekan? Berikan
   satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan
   ketik saja belum cukup.

- GlobalKey<FormState> = Kunci pada widget Form agar state-nya bisa diakses dari luar, misalnya dari
tombol Simpan.
- validator = Fungsi pada TextFormField yang mengembalikan pesan error (String) kalau input tidak
valid, dan null kalau valid.
- validate() = Dipanggil lewat _formKey.currentState!.validate() untuk menjalankan semua validator
sekaligus. Hasilnya true kalau semua valid dan false kalau ada yang gagal.

Saat Simpan ditekan, kalau validate() bernilai false, pesan error muncul di bawah field dan data
tidak disimpan. Kalau true, data baru diproses. Contoh nilai yang ditolak: pada field deskripsi,
kalau pengguna tidak mengisinya, karena value dari string input tersebut tidak boleh empty.

### Tugas 9
1. Mengapa kita menggunakan @JsonSerializable(fieldRename: FieldRename.snake) dan
   @JsonKey(includeToJson: false) alih-alih mengirim objek Map<String, dynamic> mentah langsung dari
   widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.

Dart memakai penamaan camelCase (misalnya startDate), sedangkan Django REST Framework memakai
snake_case (start_date). Dengan fieldRename: FieldRename.snake, generator json_serializable
memetakan keduanya secara otomatis dan konsisten. Map mentah memakai kunci string yang tersebar di
banyak widget, sehingga salah ketik tidak terdeteksi kompiler dan baru muncul saat runtime.
Sementara itu @JsonKey(includeToJson: false) dipakai untuk field milik server seperti id, createdAt,
atau owner, yang hanya dibaca dari respons dan tidak boleh ikut dikirim kembali.

Satu bug yang dicegah: bila widget mengirim {'startDate': ..., 'imageUrl': ...} secara manual, DRF
mencari start_date dan image_url, sehingga field wajib dianggap hilang dan server membalas 400.
Kalau field-nya opsional, datanya malah diam-diam dibuang dan tersimpan kosong. Tanpa includeToJson:
false, request PUT atau PATCH juga ikut mengirim id atau created_at yang sudah basi, dan pada
serializer yang tidak menandainya read_only, klien bisa menimpa nilai milik server (mass
assignment). Satu catatan, akronim seperti githubURL akan menjadi github_u_r_l, jadi untuk kasus
itu tetap perlu @JsonKey(name: 'github_url').

2. Mengapa Future yang diteruskan ke FutureBuilder harus diinisialisasi di dalam initState()
   alih-alih langsung di dalam build(), dan mengapa ApiClient sebaiknya melempar ApiException
   daripada mengembalikan null pada respons HTTP non-2xx?

Method build() bisa dipanggil berkali-kali, misalnya karena setState, rebuild widget induk,
munculnya keyboard, rotasi layar, atau perubahan tema. Jika Future dibuat di dalam build(), setiap
rebuild menghasilkan objek Future baru, sehingga FutureBuilder kembali ke status waiting dan
mengirim ulang request HTTP. Dampaknya UI berkedip, request terduplikasi, dan bisa terjadi loop tak
berujung bila hasilnya memicu setState. Dengan initState(), Future dibuat sekali dan disimpan di
field State; untuk refresh, field itu ditugaskan ulang di dalam setState.

Mengembalikan null membuang informasi penting: UI tidak bisa membedakan data kosong, 401 (perlu
login ulang), 404, 400 dengan error validasi, 500, atau jaringan putus. null juga mudah diabaikan
sehingga berujung pada layar kosong atau error null-dereference tanpa penjelasan, dan pada
FutureBuilder nilai snapshot.data == null menjadi ambigu antara loading, kosong, atau gagal.
ApiException yang membawa statusCode, pesan, dan body masuk ke jalur snapshot.hasError, memaksa
pemanggil menanganinya, dan memungkinkan UI menampilkan pesan yang tepat, tombol retry, atau
mengarahkan ke halaman login saat 401.

3. Bandingkan SessionAuthentication milik Django (dari Tutorial 04/07) dengan TokenAuthentication
   milik DRF (dari Tutorial 10). Mengapa myportfolio_mobile menggunakan TokenAuthentication
   sementara SessionAuthentication tetap diaktifkan pada backend Django?

SessionAuthentication menyimpan status login di server dan mengenali pengguna lewat cookie
sessionid yang dilampirkan browser secara otomatis di setiap request. Karena cookie dikirim
otomatis, mekanisme ini mewajibkan perlindungan CSRF untuk request yang mengubah data.
TokenAuthentication bekerja berbeda: klien login ke endpoint token, menerima sebuah key yang
disimpan di tabel Token, lalu mengirimkannya sendiri lewat header Authorization: Token <key> di
setiap request. Karena header tidak dikirim otomatis oleh browser, CSRF tidak relevan di sini.

Aplikasi mobile Flutter tidak punya cookie jar seperti browser, sehingga memakai session berarti
harus mengelola cookie dan token CSRF secara manual, padahal token cukup disimpan di
flutter_secure_storage dan ditempel ke header. SessionAuthentication tetap diaktifkan karena web
portfolio dari Tutorial 04/07, Django admin, dan Browsable API DRF masih bergantung pada login
berbasis session. DRF memungkinkan beberapa kelas autentikasi didaftarkan di
DEFAULT_AUTHENTICATION_CLASSES; kelas-kelas itu dicoba berurutan dan yang pertama berhasil dipakai,
jadi web dan mobile dapat berbagi backend yang sama. Perlu diingat bahwa token DRF bawaan tidak
kedaluwarsa, sehingga harus dihapus saat logout dan selalu dikirim lewat HTTPS.

4. Jelaskan peran job build (very_good_workflows) dan build_apk dalam pipeline
   .github/workflows/main.yaml milikmu (termasuk pemeriksaan apa saja yang dijalankan
   very_good_workflows di balik layar). Mengapa berkas *.g.dart dimasukkan ke .gitignore meskipun
   CI membutuhkannya untuk menganalisis dan membangun aplikasi?

Job build memanggil reusable workflow flutter_package.yml dari very_good_workflows, yang bertugas
memastikan kualitas kode. Ia melakukan checkout dan menyiapkan Flutter dengan cache, lalu memasang
dependensi lewat very_good packages get, menjalankan perintah setup bila diisi, memeriksa format
dengan dart format --set-exit-if-changed, dan menjalankan flutter analyze. Terakhir ia menjalankan
very_good test dengan coverage dan batas minimum coverage; nilai bawaan min_coverage adalah 100,
jadi job bisa gagal bila coverage-mu lebih rendah kecuali nilainya diturunkan. Job build_apk adalah
job buatanmu (isinya saya asumsikan karena belum melihat file aslinya): umumnya ia menyiapkan Java
dan Flutter, menjalankan build_runner, membangun APK dengan flutter build apk --release, lalu
mengunggahnya sebagai artifact, dan biasanya diberi needs: build agar APK hanya dibuat bila semua
pemeriksaan lolos.

Berkas *.g.dart di-.gitignore karena ia hasil generasi dari anotasi di model, bukan kode tulisan
tangan. Bila di-commit, diff pull request menjadi bising, konflik merge lebih sering terjadi, dan
file bisa basi bila model diubah tetapi generator lupa dijalankan. Dengan tidak meng-commit-nya,
sumber kebenaran cukup anotasi di model, dan CI membuat ulang file itu di setiap run sehingga
selalu sinkron dengan kode terbaru. Konsekuensinya, setiap job yang membutuhkannya (analyze, test,
build APK) harus menjalankan dart run build_runner build --delete-conflicting-outputs lebih dulu,
misalnya lewat input setup pada job build, karena input setup dijalankan sebelum langkah format.
Tanpa itu, analisis akan gagal dengan error part file tidak ditemukan.