[English](README.md) · **Türkçe**

# Solidget

**KDE masaüstünüz için tek, sağlam bir widget.** Canlı sistem istatistikleri, bilgisayarınızın özellikleri ve günlük işleriniz; hepsi şık bir panoda.

[Web sitesi](https://livlign.github.io/solidget/) · [KDE Store](https://store.kde.org/p/2378131/)

![Masaüstünde Solidget](docs/hero.png)

## Neler sunuyor?

- **Birçok kutucuk.** CPU, GPU, bellek, sıcaklıklar, ağ, depolama, güç ve fanlar; en çok kaynak kullanan uygulamalar, sistem sağlığı, Bluetooth, saat ve hava durumu, takvim, müzik kontrolleri, günün fotoğrafı, dünya saatleri, odaklanma sayacı, yapışkan not, günün sözü ve çalışma süresi. Bunları seçtiğiniz bir arka plan üzerinde görüntüleyin: gerçek gökyüzü, kalp atışı, uykulu bir yüz, gezegenler veya kendi resminiz.
- **Bir piksel evcil hayvanı** (kaniş veya kedi); kendine ait odası ve yatağıyla. Onu sevin, ödül verin, getir götür oynayın, yıkayın, parka, kara veya plaja götürün; ortalığı dağıtırsa temizleyin.
- **Tarzınızı yansıtın.** Her biri kutucukları farklı biçimde düzenleyen 10 stil (Plasma, Glass, Flat, Clear, Pixel, Instrument, Bento, Neon, Soft, Brutal) × 23 renk teması. *Soft Bento*, *Neon Nights* veya *Retro Terminal* gibi hazır görünümlerden birini seçip dilediğiniz gibi özelleştirin.
- **Her alana uyar.** Köşede bir kart, kenar çubuğu veya boş bir monitörün tamamı; yatay ya da dikey. Kutucuklar kendiliğinden yerleşir.
- **Düzeni siz belirleyin.** Kutucukları sürükleyin, boyutlandırın ve ihtiyacınız olmayanları gizleyin.
- **Gizlilik varsayılan olarak korunur.** Bilgisayarınızın adı, Wi-Fi adı, IP adresi, Bluetooth cihazları ve konum gizlenir; ekran görüntülerini güvenle paylaşabilirsiniz.
- **Bilgisayarınızı yormaz.** Bir CPU çekirdeğinin birkaç yüzdesini kullanır ve arka plan hizmeti çalıştırmaz.
- **Türkçe arayüz.** Arayüz, Plasma’nın dil ayarını izler; Türkçe çeviri dahildir.

## Kurulum

**KDE Plasma 6** kullanan tüm Linux dağıtımlarında çalışır: Fedora KDE, Kubuntu 25.04+, Debian 13, openSUSE Tumbleweed, Arch, Manjaro, KDE neon, Bazzite ve diğerleri. Plasma 5 (Ubuntu 24.04, Debian 12) desteklenmez.

Bir kutucuk boş mu görünüyor? **Ayarlar → Genel → Sistem denetimi** bölümünü açın. Eksik bileşenleri ve yüklemek için gereken komutu gösterir.

**Plasma üzerinden (en kolay yöntem).** Masaüstüne sağ tıklayın → **Araç Ekle…** → **Yeni Araçlar Edinin** → **Yeni Plasma Araçlarını İndir**. “Solidget” için arama yapıp **Yükle**'ye tıklayın. Güncellemeler Discover'da görünür. Ayrıca [KDE Store'da](https://store.kde.org/p/2378131/) da bulunur.

**Fedora'da (Copr).** Bilgisayardaki herkes için kurulur ve sisteminizle birlikte güncellenir:

```sh
sudo dnf copr enable livlign/solidget
sudo dnf install solidget
```

Ardından **Araç Ekle…** menüsünden ekleyin.

**Dosyadan.** [En son sürümden](https://github.com/livlign/solidget/releases/latest) `solidget-….plasmoid` dosyasını indirin. Ardından **Araç Ekle…** → **Yeni Araçlar Edinin** → **Yerel Dosyadan Araç Yükle** adımlarını izleyin.

Solidget'i **Araç Ekle** menüsünden masaüstünüze sürükleyin. Görünümünü, kutucukları ve yerleşimini değiştirmek için üzerine gelin ve **Ayarlar**'a tıklayın.

<details>
<summary>Kaynak koddan kurulum (kurcalamayı sevenlere)</summary>

```sh
git clone https://github.com/livlign/solidget.git
cd solidget
./install.sh
```

| Komut | Ne yapar |
|---|---|
| `./install.sh` | Kurar veya günceller ve masaüstünüze ekler |
| `./install.sh --no-add` | Yalnızca kurar veya günceller |
| `./install.sh --place full` | Konumunu değiştirir: `full`, `left`, `right`, `top`, `bottom`, `tl`, `tr`, `bl`, `br`, `corner` |
| `./install.sh --ram` | RAM türünüzü ve hızını gösterir (parolanızı bir kez sorar) |
| `./install.sh --uninstall` | Kaldırır |

Güncellemeden sonra yeni sürümün yüklenmesi için Plasma'yı yeniden başlatın:
`systemctl --user restart plasma-plasmashell`

</details>

## İnternete neler bağlanır?

Her şey bilgisayarınızda çalışır. Bazı kutucuklar yalnızca görüntülendiklerinde herkese açık verileri alır. Solidget ayrıca günde bir kez yeni sürüm olup olmadığını kontrol eder:

| Kutucuk | Bağlandığı hizmet | Nedeni |
|---|---|---|
| Saat ve hava durumu, Çalışma süresi (gökyüzü sahnesi) | open-meteo.com, ipwho.is | Hava durumu, gün doğumu/batımı ve şehir ayarlamadıysanız yaklaşık konumunuz |
| Dünya saatleri | open-meteo.com | Şehir başına bir kez saat dilimini bulmak |
| Günün fotoğrafı | bing.com | Günün fotoğrafını günde bir kez almak |
| Güncelleme denetimi | api.github.com | En son sürüm numarası; günde bir kez (kapatmak için Ayarlar → Genel → Güncellemeler) |

Hesap, izleme veya analiz yoktur.

## Geliştirmeye katkı

Hata bildirimleri ve fikirleriniz için [Issues](https://github.com/livlign/solidget/issues) bölümüne yazabilirsiniz. Koda katkıda bulunmak istiyorsanız önce [CONTRIBUTING.md](CONTRIBUTING.md) dosyasını okuyun; kısadır.

Bir güvenlik sorunu mu buldunuz? [SECURITY.md](SECURITY.md) dosyasına bakın.

## Lisans

GPL-2.0-or-later. Pakete dahil yazı tipleri (Silkscreen, Manrope ve JetBrains Mono), SIL Open Font License kapsamındadır (bkz. `package/contents/fonts/OFL-*.txt`).
