# Twin Cups · Proje geçmişi

Bu dosya projenin kararlarını, özelliklerini ve bağlantılarını tek yerde toplar. Son güncelleme: 3 Aralık 2026.

## Bağlantılar

- Oyunun kodu: github.com/alperKilic06/twin-cups (özel repo)
- Herkese açık test sayfası: https://alperkilic06.github.io/twin-cups-play/ (repo: alperKilic06/twin-cups-play). Telefon eski sürümü gösterirse adrese `?v=` ve bir sayı ekle.
- Gizlilik politikası: https://alperkilic06.github.io/twin-cups-play/gizlilik.html
- Tasarım dokümanı: https://claude.ai/artifact/Xe3mQTMbhYDWam9mfkJ2Yj
- Mağaza yayın listesi: `docs/MAGAZA-YAYIN.md`

## Oyun

- Ad: **Twin Cups**. Üstte 3 kırmızı, altta 3 mavi bardak; her sırada bir top. İki sıra aynı anda karışır, oyuncu iki topu da bulmaya çalışır.
- 3D (Three.js), üstten görünüm; göz simgesiyle eğik görünüme geçilir. Bardaklar arka kenarından menteşe gibi açılır.
- Zorluk seçimi yok: kazandıkça hızlanır ve karmaşıklaşır. Tur başında toplar gösterilir, sonra karışır.
- Teknoloji: tek dosya web oyunu (`www/index.html`), Capacitor 9 ile iOS ve Android uygulaması (paket kimliği `com.alperkilic.twincups`).

## Verilen kararlar (Murat)

- İsim Twin Cups; kolay/orta/zor yok, tek seviye zinciri.
- Günlük meydan okumaya isimli çevrimiçi sıralama (Supabase); aynı isim iki oyuncuda olamaz.
- Son hamlede kalp atışı en az 5 kez tekrarlar.
- Kurallar ayrı "Nasıl oynanır?" ekranında; ses, göz ve ? simgeleri sağ üstte.
- Joker mağazada 3000 jeton; her 10. seviyede 1 Joker hediye.
- Çıkış düğmesi üstte, ses ve göz simgelerinin yanında; oyunda tek dokunuşla başlangıç ekranına döner, başlangıç ekranında Android'de uygulamayı kapatır (iOS buna izin vermez).
- Oyun modları, üçüncü sıra, her 10 seviyede değişen mekân ve gelir modeli eklendi.
- Tekrardaki yollar her topun kendi sıra renginde.
- Mağaza hazırlığına başlandı (3 Aralık 2026).

## Özellikler

- **Ses ve titreşim:** kodda üretilen sesler, ses aç/kapa; uygulamada titreşim.
- **Topun yolunu izle:** kaçırılan turda karıştırma yavaş çekimde tekrar oynar; bardaklar şeffaflaşır, toplar kendi renginde iz bırakır (üst kırmızı düz, alt mavi kesikli, orta yeşil). Masaya dokununca sona atlar.
- **Jeton ve mağaza:** bardak, top ve masa görünümleri.
- **Günlük meydan okuma:** her gün herkes aynı 5 turu oynar, gün serisi, çevrimiçi sıralama.
- **Joker:** seçim sırasında bir topun yerini kısa süre gösterir.
- **Oyun modları:** Klasik (3 can), 60 saniye, Tek can (puan ×1,5), Düello (aynı telefonda iki kişi, 5 tur, aynı karıştırma).
- **Üçüncü sıra:** 20. seviyeden itibaren (Murat 8. seviyeyi çok zor buldu, 4 Aralık 2026).
- **Mekânlar:** 10 Çay bahçesi, 20 Kahvehane, 30 Lunapark, 40 Sahil, sonra baştan.
- **Gelir modeli:** ödüllü reklamla Joker (günde 5), Joker paketleri, reklamları kaldırma, 3 oyunda bir kısa reklam. Web'de demo; uygulamada RevenueCat ve AdMob.

## Birleşen PR'lar

| PR | Konu |
|---|---|
| #1 | Capacitor ile iOS ve Android projeleri |
| #2 | Ses efektleri ve ses aç/kapa |
| #3 | Kaçırılan turda yavaş çekim tekrar ve son hamlede gerilim |
| #4 | Jeton ve mağaza: bardak, top ve masa görünümleri |
| #5 | Günlük meydan okuma ve gün serisi |
| #6 | Günlük meydan okumaya çevrimiçi sıralama |
| #7 | Aynı adı iki oyuncu kullanamaz |
| #8 | Son hamlede kalp atışı tekrarı |
| #9 | Kurallar ayrı "Nasıl oynanır?" ekranında |
| #10, #11 | Ses ve kamera düğmeleri sağ üstte simge |
| #12 | Topun yolunu izle: şeffaf bardaklar ve top izi |
| #13 | Joker hakkı |
| #14 | Çıkış düğmesi |
| #15 | Oyun modları |
| #16 | İleri seviyelerde üçüncü sıra |
| #17 | Her 10 seviyede değişen mekân |
| #18 | Gelir modeli (web'de demo) |
| #19 | Tekrarda her topun yolu kendi renginde |

## Yedek

- `v0.1-yedek` dalı: açıklamaların ayrı ekrana taşınmasından önceki hâl.
- Tüm kod ve git geçmişi `twin-cups-yedek.zip` olarak proje dosyalarında.

## Bilinen sınırlar

- Bu bulut ortamında Android SDK ve Xcode yok; uygulama derlemesi Murat'ın bilgisayarında (Android Studio / Mac + Xcode) ya da bulut derleme servisinde yapılmalı.
- Sesler bu ortamda dinlenemiyor; telefonda denenmeli.
