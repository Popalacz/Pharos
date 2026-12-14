/// Sample store data for the offline demo (`--dart-define=PHAROS_DEMO=true`).
///
/// The JSON shapes match what the `pharosapi` module returns, so the real mappers in
/// `lib/data` parse them unchanged.
class DemoCatalog {
  DemoCatalog._();

  static const String storeName = 'Pharos Demo';
  static const double freeShippingThreshold = 300.0;
  static const String voucherCode = 'DEMO10';
  static const double voucherRate = 0.10;

  /// Images are bundled as assets and served by the same web server as the app.
  static String assetUrl(String fileName) =>
      Uri.base.resolve('assets/assets/demo/$fileName').toString();

  static const List<DemoCategory> categories = [
    DemoCategory(id: 1, name: 'Oświetlenie', description: 'Lampy biurkowe, podłogowe i kinkiety LED.', imageFile: 'cat1.jpg'),
    DemoCategory(id: 2, name: 'Smart Home', description: 'Żarówki, czujniki i huby do inteligentnego domu.', imageFile: 'cat2.jpg'),
    DemoCategory(id: 3, name: 'Audio', description: 'Słuchawki, głośniki i soundbary.', imageFile: 'cat3.jpg'),
    DemoCategory(id: 4, name: 'Akcesoria', description: 'Kable, ładowarki i drobiazgi.', imageFile: 'cat4.jpg'),
  ];

  static const List<DemoProduct> products = [
    DemoProduct(
      id: 1,
      name: 'Lampa biurkowa LED Pharos',
      description: 'Lampa biurkowa LED z regulacją jasności i barwy światła. Idealna do pracy przy komputerze.',
      price: 149.99,
      categoryId: 1,
      manufacturer: 'Pharos',
      color: 'Czarny',
      stock: 24,
    ),
    DemoProduct(
      id: 2,
      name: 'Lampa podłogowa Lumio Arc',
      description: 'Łukowa lampa podłogowa w złotym wykończeniu. Ciepłe, rozproszone światło do salonu.',
      price: 389.00,
      categoryId: 1,
      manufacturer: 'Lumio',
      color: 'Złoty',
      stock: 8,
    ),
    DemoProduct(
      id: 3,
      name: 'Kinkiet LED Nordic',
      description: 'Minimalistyczny kinkiet LED w skandynawskim stylu. Montaż bez narzędzi.',
      price: 129.00,
      priceOld: 159.00,
      categoryId: 1,
      manufacturer: 'Lumio',
      color: 'Biały',
      stock: 15,
    ),
    DemoProduct(
      id: 4,
      name: 'Inteligentna żarówka Wi-Fi RGB',
      description: 'Żarówka E27 sterowana z aplikacji i głosem. 16 milionów kolorów, harmonogramy i sceny.',
      price: 59.99,
      categoryId: 2,
      manufacturer: 'Pharos',
      color: 'Biały',
      stock: 120,
    ),
    DemoProduct(
      id: 5,
      name: 'Czujnik ruchu Zigbee',
      description: 'Kompaktowy czujnik ruchu i światła. Uruchamia sceny oświetlenia, gdy wchodzisz do pokoju.',
      price: 79.00,
      categoryId: 2,
      manufacturer: 'Pharos',
      color: 'Biały',
      stock: 40,
    ),
    DemoProduct(
      id: 6,
      name: 'Smart Hub Pharos Home',
      description: 'Centrum sterowania domem. Łączy urządzenia Zigbee i Wi-Fi w jednej aplikacji.',
      price: 349.00,
      priceOld: 429.00,
      categoryId: 2,
      manufacturer: 'Pharos',
      color: 'Czarny',
      stock: 12,
    ),
    DemoProduct(
      id: 7,
      name: 'Słuchawki Hi-Fi Gold',
      description: 'Profesjonalne słuchawki studyjne z pałąkiem pokrytym złotym lakierem. Pełne, naturalne brzmienie.',
      price: 899.00,
      categoryId: 3,
      manufacturer: 'Sonora',
      color: 'Złoty',
      stock: 6,
    ),
    DemoProduct(
      id: 8,
      name: 'Głośnik Pharos Beam',
      description: 'Przenośny głośnik Bluetooth z basem, który słychać w całym domu. Do 20 godzin muzyki.',
      price: 449.00,
      categoryId: 3,
      manufacturer: 'Pharos',
      color: 'Czarny',
      stock: 18,
    ),
    DemoProduct(
      id: 9,
      name: 'Soundbar Sonora Studio',
      description: 'Soundbar 3.1 z bezprzewodowym subwooferem. Kino domowe bez plątaniny kabli.',
      price: 1299.00,
      categoryId: 3,
      manufacturer: 'Sonora',
      color: 'Czarny',
      stock: 3,
    ),
    DemoProduct(
      id: 10,
      name: 'Słuchawki bezprzewodowe Sonora Air',
      description: 'Lekkie słuchawki z aktywną redukcją hałasu i 30 godzinami pracy na baterii.',
      price: 549.00,
      priceOld: 649.00,
      categoryId: 3,
      manufacturer: 'Sonora',
      color: 'Biały',
      stock: 22,
    ),
    DemoProduct(
      id: 11,
      name: 'Kabel USB-C 2 m',
      description: 'Wzmocniony kabel USB-C w oplocie nylonowym. Ładowanie do 100 W i transmisja danych.',
      price: 39.00,
      categoryId: 4,
      manufacturer: 'Pharos',
      color: 'Czarny',
      stock: 200,
    ),
    DemoProduct(
      id: 12,
      name: 'Ładowarka bezprzewodowa Lumio',
      description: 'Ładowarka indukcyjna 15 W z podświetleniem. Pasuje do większości telefonów z Qi.',
      price: 99.00,
      categoryId: 4,
      manufacturer: 'Lumio',
      color: 'Biały',
      stock: 55,
    ),
  ];

  static const List<DemoCarrier> carriers = [
    DemoCarrier(id: 1, name: 'Kurier Pharos Express', delay: '1-2 dni robocze', price: 14.99),
    DemoCarrier(id: 2, name: 'Paczkomat 24/7', delay: '2-3 dni robocze', price: 9.99),
    DemoCarrier(id: 3, name: 'Odbiór osobisty', delay: 'Dziś, po potwierdzeniu', price: 0.0),
  ];

  static const List<Map<String, String>> paymentMethods = [
    {'code': 'blik', 'name': 'BLIK', 'description': 'Płatność kodem z aplikacji banku (symulacja)'},
    {'code': 'ps_wirepayment', 'name': 'Przelew tradycyjny', 'description': 'Dane do przelewu w wiadomości e-mail (symulacja)'},
    {'code': 'ps_cashondelivery', 'name': 'Płatność przy odbiorze', 'description': 'Gotówką lub kartą u kuriera (symulacja)'},
  ];

  static const List<Map<String, String>> reviewSeeds = [
    {'author': 'Marek V.', 'grade': '5', 'content': 'Świetna jakość, polecam!', 'date': '2026-11-01'},
    {'author': 'Ania K.', 'grade': '4', 'content': 'Produkt zgodny z opisem, szybka dostawa.', 'date': '2026-10-15'},
    {'author': 'Piotr S.', 'grade': '5', 'content': 'Dokładnie tego szukałem. Działa bez zarzutu.', 'date': '2026-09-28'},
  ];

  static DemoProduct? findProduct(int productId) {
    for (final DemoProduct product in products) {
      if (product.id == productId) {
        return product;
      }
    }

    return null;
  }

  static DemoCarrier? findCarrier(int carrierId) {
    for (final DemoCarrier carrier in carriers) {
      if (carrier.id == carrierId) {
        return carrier;
      }
    }

    return null;
  }
}

class DemoCategory {
  const DemoCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.imageFile,
  });

  final int id;
  final String name;
  final String description;
  final String imageFile;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'id_parent': 0,
        'image': DemoCatalog.assetUrl(imageFile),
      };
}

class DemoCarrier {
  const DemoCarrier({
    required this.id,
    required this.name,
    required this.delay,
    required this.price,
  });

  final int id;
  final String name;
  final String delay;
  final double price;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'delay': delay,
        'price': price,
      };
}

class DemoProduct {
  const DemoProduct({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.categoryId,
    required this.manufacturer,
    required this.color,
    required this.stock,
    this.priceOld,
  });

  final int id;
  final String name;
  final String description;
  final double price;
  final double? priceOld;
  final int categoryId;
  final String manufacturer;
  final String color;
  final int stock;

  Map<String, dynamic> toJson() {
    final double? oldPrice = priceOld;

    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'price_old': ?oldPrice,
      if (oldPrice != null) 'discount_percentage': ((1 - price / oldPrice) * 100).round(),
      'images': [
        DemoCatalog.assetUrl('p${id}_1.jpg'),
        DemoCatalog.assetUrl('p${id}_2.jpg'),
      ],
      'stock': stock,
      'out_of_stock': 0,
      'available_for_order': true,
      'minimal_quantity': 1,
      'reference': 'PH-DEMO-${id.toString().padLeft(3, '0')}',
      'manufacturer_name': manufacturer,
      'available_now': 'Dostępny od ręki',
      'available_later': 'Dostępny wkrótce',
    };
  }
}
