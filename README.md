# Mini Katalog Uygulaması

Flutter ile geliştirilmiş, DummyJSON API'sinden gerçek ürün verisi çeken bir e-ticaret katalog uygulaması.

## Özellikler

- 🛍️ Ürün listesi (GridView)
- 🔍 Anlık arama / filtreleme
- 📄 Ürün detay sayfası
- 🛒 Sepet (setState ile simülasyon)
- 🌐 DummyJSON API entegrasyonu

## Kullanılan Flutter Sürümü

Flutter 3.x (Dart 3.0+)

## Kurulum ve Çalıştırma

```bash
# Bağımlılıkları yükle
flutter pub get

# Emülatör veya cihazda çalıştır
flutter run
```

## Proje Yapısı

```
lib/
├── main.dart
├── models/
│   ├── product.dart
│   └── cart_item.dart
└── screens/
    ├── home_screen.dart
    ├── detail_screen.dart
    └── cart_screen.dart
```

## Ekranlar

| Ekran | Açıklama |
|-------|----------|
| HomeScreen | GridView ürün listesi + arama |
| DetailScreen | Ürün detayı + sepete ekle |
| CartScreen | Sepet yönetimi + checkout |
