# Mini Katalog Uygulaması

Flutter ile yalnızca varsayılan `material.dart` kütüphanesi kullanılarak geliştirilmiş, temel seviye bir mobil ürün kataloğu uygulamasıdır. Proje; widget ağacı, Named Routes ve Route Arguments ile sayfa geçişleri, yerel JSON veri modelleme (`fromJson`/`toJson`), `GridView` ile kart tabanlı listeleme, anlık arama/filtreleme ve sepet state simülasyonu yapılarını kapsar.

## Özellikler

- **Discover (Ana Ekran):** Üst bilgi alanı, anlık ürün arama ve filtreleme çubuğu, kampanya banner alanı ve 2 sütunlu `GridView` ürün listesi.
- **Ürün Detay Ekranı:** `Route Arguments` ile aktarılan ürünün görseli, açıklaması, teknik özellik (`Specifications`) kartları ve sepete ekleme işlemi.
- **Sepet Ekranı (Cart):** Eklenen ürünleri listeleme, tekil ürün çıkarma, dinamik toplam tutar hesabı, boş sepet görünümü ve sipariş tamamlama (`Checkout`) simülasyonu.
- **Harici Paketsiz Mimari:** Harici durum yönetimi veya ağ paketi eklenmeden, Flutter'ın yerleşik `ValueNotifier` ve `material.dart` bileşenleriyle geliştirilmiştir.

## Kullanılan Teknolojiler ve Sürümler

- **Flutter SDK:** `3.50.3` (Channel stable)
- **Kütüphane:** Yalnızca varsayılan `package:flutter/material.dart` (ekstra paket kullanılmamıştır)
- **Geliştirme Ortamı:** Visual Studio Code & Android Studio (Android Emulator)

## Kurulum ve Çalıştırma Adımları

1. Repoyu bilgisayarınıza klonlayın:

   ```bash
   git clone https://github.com/aetepeli/mini-catalog.git
   cd mini-katalog
   ```

2. Proje bağımlılıklarını ve asset tanımlarını yükleyin:

   ```bash
   flutter pub get
   ```

3. Bir Android Emulator başlatın veya USB Hata Ayıklama açık bir Android cihaz bağlayın, ardından uygulamayı çalıştırın:
   ```bash
   flutter run
   ```

## Ekran Görüntüleri

## Veri Kaynağı Notu

Uygulamada kullanılan ürün verileri ve görseller yalnızca eğitim ve demo amaçlıdır; gerçek bir e-ticaret altyapısını temsil etmez.
