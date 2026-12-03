# Twin Cups · Mağaza yayın kontrol listesi

Durum işaretleri: ☐ yapılacak · ☑ hazır. "Murat" yazan adımlar hesap ya da kişisel bilgi gerektirir; onları yalnızca Murat yapabilir.

## Ortak (iki mağaza)

| Adım | Kim | Durum |
|---|---|---|
| Gizlilik politikası, herkese açık sayfa: https://alperkilic06.github.io/twin-cups-play/gizlilik.html | Claude | ☑ hazır (iletişim e-postası eklenecek) |
| Uygulama ikonu 1024×1024 (`store/icon-1024.png`), iOS ve Android uygulama ikonları (`assets/`, `npx @capacitor/assets generate`) | Claude | ☑ hazır |
| Mağaza ekran görüntüleri (`store/screenshots/`) | Claude | ☑ hazır |
| Kısa ve uzun açıklama, anahtar kelimeler (`docs/MAGAZA-METINLERI.md`) | Claude | ☑ hazır |
| Kategori: Oyunlar > Bulmaca (ikinci: Gündelik) | Murat | ☐ mağaza panelinde seçilecek |
| Yaş sınıflandırma anketi (şiddet yok, kumar yok, satın alma ve reklam var) | Murat | ☐ |
| Vergi ve banka bilgileri (şahıs ya da şirket) | Murat | ☐ |
| AdMob hesabı, uygulama ve reklam birimi kimlikleri | Murat | ☐ kimlikler koda girilecek |
| RevenueCat hesabı, ürünler ve API anahtarları | Murat | ☐ anahtarlar koda girilecek |
| Reklam izni ekranı (KVKK/GDPR, Google UMP) | Claude | ☑ kodda hazır, AdMob panelinde mesaj oluşturulmalı |
| Destek / iletişim e-postası | Murat | ☐ |

## Apple App Store

| Adım | Kim | Durum |
|---|---|---|
| Apple Developer Program üyeliği (yıllık 99 $) | Murat | ☐ |
| Mac + Xcode ile derleme ve yükleme (Mac yoksa bulut derleme: Codemagic, Ionic Appflow vb.) | Murat | ☐ |
| App Store Connect'te uygulama kaydı, paket kimliği `com.alperkilic.twincups` | Murat | ☐ |
| Uygulama içi ürünler (aşağıdaki ürün kimlikleri) | Murat | ☐ |
| ATT "Uygulama Takibi" izin metni (`NSUserTrackingUsageDescription`) | Claude | ☑ Info.plist'te |
| App Privacy formu (reklam kimliği, satın alma geçmişi, oyuncu adı) | Murat | ☐ |
| TestFlight testi, ardından inceleme (genelde 1-3 gün) | Murat | ☐ |

## Google Play

| Adım | Kim | Durum |
|---|---|---|
| Google Play Console hesabı (tek seferlik 25 $) ve kimlik doğrulama | Murat | ☐ |
| Yeni kişisel hesapta kapalı test: en az 12 test kullanıcısı, 14 gün | Murat | ☐ |
| Veri güvenliği formu ve "reklam içerir" beyanı | Murat | ☐ |
| İmzalı AAB paketi (Android Studio > Build > Generate Signed Bundle) | Murat | ☐ |
| Uygulama içi ürünler (aşağıdaki ürün kimlikleri) | Murat | ☐ |

## Ürün kimlikleri (iki mağazada da aynı)

| Kimlik | Tür | Önerilen fiyat |
|---|---|---|
| `twincups.jokers3` | Tüketilebilir | 34,99 ₺ / $0.99 |
| `twincups.jokers10` | Tüketilebilir | 99,99 ₺ / $2.99 |
| `twincups.jokers25` | Tüketilebilir | 199,99 ₺ / $5.99 |
| `twincups.noads` | Tüketilemez (kalıcı) | 99,99 ₺ / $2.99 |

Fiyatlar öneridir; Apple ve Google TL fiyatını kendi kademelerinden belirler.

## Koda girilecek anahtarlar

`www/index.html` içinde `NATIVE` nesnesi:

- `revenuecat.ios`, `revenuecat.android`: RevenueCat genel (public) SDK anahtarları
- `admob.rewarded.ios/android`, `admob.interstitial.ios/android`: AdMob reklam birimi kimlikleri
- AdMob uygulama kimliği: `ios/App/App/Info.plist` içinde `GADApplicationIdentifier`, `android/app/src/main/AndroidManifest.xml` içinde `com.google.android.gms.ads.APPLICATION_ID`

Şu an bunların yerinde Google'ın resmi **test** kimlikleri var. Anahtarlar boşken uygulama web'deki demo akışlarını kullanır.

## Ekran görüntüleri

- `store/screenshots/ios-6.7-1..6.png`: 1290×2796 (Apple 6.7" iPhone; 6.9" yerine de kabul edilir)
- `store/screenshots/android-1..6.png`: 1080×2160 (Google Play telefon)

## Derleme notları

- Node 24 gerekir. Eklentiler: `@revenuecat/purchases-capacitor`, `@capacitor-community/admob`, `@capacitor/app`. Değişiklikten sonra `npx cap sync`.
- RevenueCat eklentisi Capacitor 8 için yayımlanmış, Capacitor 9 ile "uyarı" veriyor; ilk gerçek cihaz denemesinde satın alma akışı mutlaka test edilmeli.
- RevenueCat panelinde: dört ürünü ekle, `twincups.noads` ürününü `noads` adlı entitlement'a bağla; Joker paketlerini "consumable" olarak işaretle.
- AdMob panelinde: iOS ve Android için uygulama + "Ödüllü" ve "Geçiş (interstitial)" reklam birimleri oluştur; "Gizlilik ve mesajlaşma" bölümünde GDPR ve IDFA açıklama mesajı yayınla.
