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

## Yapı

```
www/
  index.html          Oyunun tamamı (HTML + CSS + JS, Three.js r128)
  vendor/three.min.js Three.js r128 (MIT, bkz. three.LICENSE), uygulama çevrimdışı çalışsın diye yerel
```

## Yerelde çalıştırma

```bash
npx http-server www -p 8080
# tarayıcıda http://localhost:8080
```

## Sonraki adımlar

1. Capacitor ile `www/` klasörünü iOS ve Android projelerine sarmak (`@capacitor/core`, `@capacitor/ios`, `@capacitor/android`).
2. Gerçek cihazlarda performans testi (özellikle eski Android telefonlar).
3. Baloo 2 yazı tipini Google Fonts yerine yerel dosya olarak eklemek (çevrimdışı kullanım için).
4. Ses efektleri, titreşim (haptics), skor tablosu.
5. TestFlight ve Google Play iç test kanalı.
