import '../models/product.dart';

// JSON simülasyonu - gerçek API yerine hardcoded veri
// Raporda belirtilen wantapi.com yerine DummyJSON mantığı kullanıldı
const List<Map<String, dynamic>> _mockJson = [
  {
    'id': 1,
    'name': 'iPhone 15 Pro',
    'category': 'Telefon',
    'price': 1299.0,
    'description':
        'Apple\'ın en güçlü iPhone\'u. Titanium tasarım, A17 Pro çip ve gelişmiş kamera sistemi ile donatılmıştır. USB-C bağlantısı ve Action Button ile verimliliğinizi artırın.',
    'imageUrl': 'https://fakestoreapi.com/img/81fAn9iMsdL._AC_UY879_.jpg',
    'specifications': {
      'Ekran': '6.1 inç',
      'Kamera': '48 MP',
      'Batarya': '3274 mAh',
      'Renk': '5 renk',
    },
  },
  {
    'id': 2,
    'name': 'MacBook Pro 14"',
    'category': 'Bilgisayar',
    'price': 1999.0,
    'description':
        'M3 Pro çip ile donatılmış MacBook Pro, profesyonel kullanıcılar için üstün performans sunar. Liquid Retina XDR ekran ve uzun pil ömrü ile her yerde çalışabilirsiniz.',
    'imageUrl': 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg',
    'specifications': {
      'İşlemci': 'Apple M3 Pro',
      'RAM': '18 GB',
      'Depolama': '512 GB SSD',
      'Ekran': '14.2 inç',
    },
  },
  {
    'id': 3,
    'name': 'iPad Air',
    'category': 'Tablet',
    'price': 749.0,
    'description':
        'M2 çipli iPad Air, ince ve hafif tasarımıyla güçlü bir performans sunar. Apple Pencil ve Magic Keyboard desteği ile yaratıcılığınızı özgürce ifade edin.',
    'imageUrl': 'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg',
    'specifications': {
      'Ekran': '10.9 inç',
      'Çip': 'Apple M2',
      'Depolama': '64 GB',
      'Renk': '5 renk',
    },
  },
  {
    'id': 4,
    'name': 'HomePod',
    'category': 'Aksesuar',
    'price': 299.0,
    'description':
        'HomePod, 360 derece ses ve güçlü bas ile müziği her köşeye taşır. Siri entegrasyonu ve akıllı ev kontrolü ile hayatınızı kolaylaştırır.',
    'imageUrl': 'https://fakestoreapi.com/img/61mtL65D4cL._AC_SX679_.jpg',
    'specifications': {
      'Boyut': '6.6 inç',
      'Ses': '360 derece',
      'Renk': '2 renk',
      'Bağlantı': 'Wi-Fi 6',
    },
  },
  {
    'id': 5,
    'name': 'HomePod Mini',
    'category': 'Aksesuar',
    'price': 99.0,
    'description':
        'HomePod Mini, küçük boyutuna rağmen büyük ses sunar. Siri ile kolayca kontrol edin, müzik çalın ve akıllı ev cihazlarınızı yönetin.',
    'imageUrl': 'https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_FMwebp_QL65_.jpg',
    'specifications': {
      'Boyut': '3.3 inç',
      'Ses': '360 derece',
      'Renk': '5 renk',
      'Bağlantı': 'Wi-Fi 6',
    },
  },
  {
    'id': 6,
    'name': 'AirPods Pro (2nd Gen)',
    'category': 'Aksesuar',
    'price': 249.0,
    'description':
        'AirPods Pro 2. nesil, aktif gürültü engelleme ve Adaptive Audio ile mükemmel ses deneyimi sunar. H2 çip ile daha iyi performans ve uzun pil ömrü elde edin.',
    'imageUrl': 'https://fakestoreapi.com/img/61U7T1koQqL._AC_SX679_.jpg',
    'specifications': {
      'Gürültü': 'Aktif Engelleme',
      'Pil': '6 saat',
      'Kılıf Pili': '30 saat',
      'Suya Dayanıklı': 'IPX4',
    },
  },
  {
    'id': 7,
    'name': 'AirPods Max',
    'category': 'Aksesuar',
    'price': 549.0,
    'description':
        'AirPods Max, premium over-ear tasarımı ve H1 çip ile üstün ses kalitesi sunar. Adaptif EQ, aktif gürültü engelleme ve Spatial Audio ile sinema deneyimini evinize taşıyın.',
    'imageUrl': 'https://fakestoreapi.com/img/71HblAHs1xL._AC_UY879_-2.jpg',
    'specifications': {
      'Sürücü': '40 mm',
      'Pil': '20 saat',
      'Gürültü': 'Aktif Engelleme',
      'Renk': '5 renk',
    },
  },
  {
    'id': 8,
    'name': 'Apple Watch Series 9',
    'category': 'Saat',
    'price': 399.0,
    'description':
        'Apple Watch Series 9, S9 çip ve Double Tap özelliği ile akıllı saat deneyimini yeniden tanımlar. Sağlık takibi, fitness özellikleri ve Always-On Retina ekranı ile her an yanınızda.',
    'imageUrl': 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg',
    'specifications': {
      'Ekran': '45 mm',
      'Çip': 'Apple S9',
      'Sağlık': 'ECG, SpO2',
      'Suya Dayanıklı': '50 metre',
    },
  },
];

class ProductService {
  // JSON'dan model listesine dönüşüm simülasyonu
  static List<Product> getProducts() {
    return _mockJson.map((json) => Product.fromJson(json)).toList();
  }

  static List<String> getCategories(List<Product> products) {
    final cats = products.map((p) => p.category).toSet().toList();
    cats.sort();
    return cats;
  }

  static List<Product> filterByCategory(
      List<Product> products, String category) {
    return products.where((p) => p.category == category).toList();
  }

  static List<Product> search(List<Product> products, String query) {
    final q = query.toLowerCase();
    return products
        .where((p) =>
            p.name.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q))
        .toList();
  }
}
