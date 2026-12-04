# Twin Cups

Klasik "top hangi bardakta" oyununun iki sıralı, 3D versiyonu. Üstte 3 kırmızı, altta 3 mavi bardak var; her sırada bir top saklı ve iki sıra **aynı anda** karışıyor. Oyuncu karıştırma bitince 2 bardak seçer. Hedef platformlar: iOS ve Android.

- Tasarım dokümanı: https://claude.ai/artifact/Xe3mQTMbhYDWam9mfkJ2Yj
- Tarayıcı prototipi: https://claude.ai/artifact/Rn2vdcEuUiR834a98ZA34v

## Oynanış

- Tur başında topun olduğu iki bardak arka kenarından açılır, topları gösterir, kapanır ve karışır.
- İki top da doğru: 100 puan × seviye çarpanı, bir üst seviye. Bir top doğru: 30 puan × çarpan.
- Kaçırılan her top bir can götürür, başta 3 can var.
- Seviye çarpanı `1 + (seviye − 1) × 0,25`. Seri bonusu (+%20/tur, en fazla ×2) ve 3 saniye altı seçimde +25 hız bonusu.
- Seviye arttıkça karıştırma uzar ve hızlanır. 5. seviyeden sonra sıralar arası değişim, 9. seviyeden sonra iki sıranın komple yer değiştirmesi başlar.
- 6 adımdan uzun karıştırmalarda son hamle ağır çekimde, kalp atışı sesiyle gelir.
- Üstteki ses ve göz simgelerinin yanındaki kırmızı çıkış simgesi: oyun sırasında başlangıç ekranına döner (en iyi skor kaydedilir). Başlangıç ekranında Android'de uygulamayı kapatır (@capacitor/app); iOS uygulamaların kendini kapatmasına izin vermediği için orada ve web'de nasıl çıkılacağını söyler. Günlük meydan okuma sürerken çıkış yapılmaz.
- Kaçırılan bir turdan sonra "Topun yolunu izle" ile karıştırma yavaş çekimde tekrar oynatılır: bardaklar şeffaflaşır, toplar görünür ve arkalarında kendi sırasının renginde bir iz bırakır (üst sıra kırmızı düz, alt sıra mavi kesikli, üçüncü sıra yeşil ince; izler hafif kaydırılmış ve koyu kenarlı, top da aynı renk halkayla işaretli); hamle sayacı ve beyaz halkayla oyuncunun seçimi gösterilir. Masaya dokunmak tekrarı sona atlar, sağ üstteki "✕ Kapat" tekrarı kapatır; tekrar bitince masa 4 saniye sonra kendiliğinden normale döner.

Kurallar oyunun ana ekranında değil, başlığın yanındaki **?** düğmesiyle açılan "Nasıl oynanır?" ekranında. Bu ekran ilk açılışta bir kez kendiliğinden gösterilir.

## Oyun modları

Başla düğmesinin altındaki seçiciden:

- **Klasik**: 3 can, kazandıkça zorlaşır.
- **60 saniye**: süre bitene kadar puan topla; can yok, turlar kendiliğinden başlar. Süre seçimde biterse tur tamamlanır, sonra oyun biter.
- **Tek can**: ilk kaçırılan topta oyun biter; puanlar ×1.5.
- **Düello**: aynı telefonda iki oyuncu sırayla 5'er tur. Her tur çiftinde iki oyuncuya da aynı seviye ve aynı karıştırma (tohumlu) gelir; jeton ve joker yok.

Her modun en iyi skoru ayrı saklanır; seçili mod hatırlanır.

## Jeton ve mağaza

- İki topu bilince 10 jeton + seviye başına 2 jeton, tek top 3 jeton, 3 saniye altı seçimde +5.
- Mağazada (Başla düğmesinin yanında) jetonla alınan görünümler:
  - Bardak: Klasik, Çay bardağı (100), Kahve fincanı (150), Neon (250), Altın kupa (400)
  - Top: Sarı top, Mavi bilye (60), Tenis topu (80), Nazar boncuğu (200), Altın top (300)
  - Masa: Yeşil çuha, Gece mavisi (80), Kırmızı kadife (120), Ahşap masa (200)
- Joker (3000 jeton, tekrar alınabilir): seçim sırasında mor Joker düğmesi çıkar; basınca henüz seçilmemiş sıradaki topun bardağı kısa süre açılır. Turda en fazla bir kez, günlük meydan okumada kullanılamaz. Normal oyunda her 10. seviyeye çıkışta 1 Joker hediye.
- Tur bitince sıradaki tur kendiliğinden başlar (klasik ve tek can: 1,5 sn, kaçırılan turda 2,5 sn; 60 saniye: 1,3 sn). "Topun yolunu izle" ya da mağaza açıksa beklenir. Düello ve günlük meydan okumada düğmeyle devam edilir. Süreler `AUTO_NEXT_MS` / `AUTO_NEXT_MISS_MS`.
- Üçüncü sıra: 20. seviyeden itibaren (klasik, zamana karşı ve tek can modlarında) masaya üçüncü bir sıra ve üçüncü bir top gelir; her sıradan bir bardak seçilir. Üçü de doğruysa puan ×1,5 ve +10 jeton. Düelloda ve günlük meydan okumada iki sıra kalır.
- Mekânlar: normal oyunda her 10 seviyede masa yeni bir mekâna taşınır (10 Çay bahçesi, 20 Kahvehane, 30 Lunapark, 40 Sahil, sonra baştan). Masa dokusu, çerçeve, ışık ve sayfa rengi değişir; Lunapark'ta çerçevede yanıp sönen ampuller var. Yeni oyunda, günlükte ve düelloda oyuncunun kendi masası kullanılır. Mekân listesi kodda `VENUES` / `VENUE_TEX`.
- Jeton, alınan ve seçili görünümler cihazda (localStorage) saklanır.

## Günlük meydan okuma

- Her gün 5 tur (seviye 2, 4, 6, 8, 10). Karıştırmalar tarihten üretilen tohumla yapıldığı için o gün herkes aynı turları oynar; günde bir deneme.
- Doğru bilinen her top 3 jeton; günü bitirince 20 jeton + seri başına 5 (en fazla +30).
- Art arda oynanan günler seri olarak sayılır; bir gün atlanırsa seri sıfırlanır. Durum cihazda saklanır.

### Günlük sıralama (Supabase)

- Günlük turlar bitince oyuncu bir ad yazar (2–16 harf) ve sonucu sunucuya gider. "Sıralama" düğmesi o günün listesini açar: önce bilinen top sayısı, eşitlikte toplam seçim süresi.
- Oyuncu kimliği cihazda üretilen rastgele bir UUID'dir; hesap açmak gerekmez.
- Her ad (büyük/küçük harf farkı gözetmeden) onu ilk alan oyuncuya kalıcı olarak ait olur; başka bir oyuncu aynı adı seçemez.
- Kurulum: Supabase'te bir proje açın, `supabase/daily_scores.sql` ve ardından `supabase/unique_names.sql` dosyalarını SQL Editor'da çalıştırın, sonra Project Settings > API Keys'teki proje adresini ve publishable (anon) anahtarı `www/index.html` içindeki `const LB={url:'',key:''}` satırına yazın. Bu anahtar herkese açık olmak için tasarlanmıştır; tablo yalnızca okuma ve bugünün sonucunu ekleme izni verir.
- Sınır: sonuçlar tarayıcıdan gönderildiği için kararlı biri sahte skor yollayabilir. Mağazaya çıkmadan önce sonucu sunucuda doğrulayan bir Edge Function eklenebilir.

## Yapı

```
www/                  Oyunun kendisi (HTML + CSS + JS, Three.js r128), Capacitor bunu uygulamaya gömer
  vendor/three.min.js Three.js r128 (MIT, bkz. three.LICENSE)
  fonts/              Baloo 2 yazı tipi (OFL), uygulama internetsiz çalışsın diye yerel
android/              Capacitor Android projesi (Android Studio ile açılır)
ios/                  Capacitor iOS projesi (Xcode ile açılır, Swift Package Manager kullanır)
capacitor.config.json Uygulama kimliği, adı ve renkleri
```

Uygulama kimliği (bundle ID / application ID): `com.alperkilic.twincups`. Mağazaya yüklemeden önce değiştirilecekse şimdi değiştirmek en kolayı.

## Gereksinimler

- Node.js 24 veya üstü (Capacitor 9 bunu istiyor)
- Android için Android Studio (güncel sürüm, Android SDK ile)
- iOS için macOS üzerinde Xcode (güncel sürüm)

## Çalıştırma

```bash
npm install

# Tarayıcıda dene
npm run serve            # http://localhost:8080

# Android: www/ içeriğini kopyalar ve Android Studio'yu açar
npm run android

# iOS (sadece macOS): www/ içeriğini kopyalar ve Xcode'u açar
npm run ios
```

`www/` içinde bir değişiklik yaptıktan sonra `npm run sync` ile iki projeye de kopyalanır.

## Uygulamaya özel davranışlar

- Ekran dikey moda kilitli (Android manifest ve iOS Info.plist).
- Telefon titreşimi (Capacitor Haptics): bardak seçince hafif, kazanınca başarı, kaybedince hata titreşimi. Tarayıcıda sessizce atlanır.
- Durum çubuğu oyunun koyu yeşil rengine ayarlı.
- Ses efektleri Web Audio ile kodda üretiliyor (ses dosyası yok): bardak belirme, açılma, kapanma, karıştırma hışırtısı, top sekmesi, seçim, kazanma/kaybetme ve oyun sonu. Sağ üstteki hoparlör simgesiyle kapatılır, tercih hatırlanır. iPhone'da sessiz moda alınmış telefonda ses çıkmaz.

## Sonraki adımlar

1. Gerçek cihazlarda performans testi (özellikle eski Android telefonlar).
2. Uygulama ikonu ve açılış ekranı (`@capacitor/assets` ile tek görselden üretilebilir).
3. Arka plan müziği, skor tablosu.
4. TestFlight ve Google Play iç test kanalı.

## Gelir modeli (web'de demo)

Mağazada iki yeni şey var: **Joker** sekmesinde "Reklam izle" (günde 5 kez, her biri 1 Joker) ve yeni **Paket** sekmesi (Joker paketleri ve "Reklamları kaldır"). Normal oyunda her 3 oyun sonunda kısa bir oyun arası reklamı çıkar; "Reklamları kaldır" bunu kapatır, ödüllü reklam isteğe bağlı kalır.

Web test sayfasında gerçek ödeme ve gerçek reklam yoktur; satın alma ve reklam ekranları demodur.

Önerilen fiyatlar (`www/index.html` içinde `PRICES`, kolayca değiştirilir):

| Ürün | TL | USD |
|---|---|---|
| 3 Joker | 34,99 ₺ | $0.99 |
| 10 Joker (En çok tercih) | 99,99 ₺ | $2.99 |
| 25 Joker (En avantajlı) | 199,99 ₺ | $5.99 |
| Reklamları kaldır | 99,99 ₺ | $2.99 |

Ayarlar: `AD_REWARD_PER_DAY` (5), `AD_INTERSTITIAL_EVERY` (3), `AD_SECONDS` (5). Fiyat etiketi telefon dili Türkçeyse TL, değilse USD gösterir.

Uygulama tarafında sıradaki adım: `Store.buy`, `Store.rewarded` ve `Store.interstitial` fonksiyonlarını gerçek SDK'lara bağlamak (satın alma için RevenueCat ile StoreKit / Google Play Billing, reklam için AdMob). Gerçek uygulamada fiyat etiketi mağazanın kendi yerel fiyatından alınmalı; Apple ve Google TL fiyatını kademelerle belirler ve kur değişince güncelleyebilir.
