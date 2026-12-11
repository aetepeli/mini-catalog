import 'package:material_ui/material_ui.dart';
import 'models/product.dart';
import 'screens/discover_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final ValueNotifier<List<Product>> _cartNotifier = ValueNotifier<List<Product>>([]);

  void _addToCart(Product product) {
    _cartNotifier.value = [..._cartNotifier.value, product];
  }

  void _removeFromCart(int index) {
    final updated = List<Product>.from(_cartNotifier.value)..removeAt(index);
    _cartNotifier.value = updated;
  }

  void _clearCart() {
    _cartNotifier.value = [];
  }

  @override
  void dispose() {
    _cartNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: const ColorScheme.light(
          primary: Colors.black,
          secondary: Color(0xFF007AFF),
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => DiscoverScreen(cartNotifier: _cartNotifier),
            );
          case '/detail':
            // Named Route + Route Arguments kullanımı
            final product = settings.arguments as Product;
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => ProductDetailScreen(
                product: product,
                onAddToCart: _addToCart,
              ),
            );
          case '/cart':
            return MaterialPageRoute(
              builder: (_) => CartScreen(
                cartNotifier: _cartNotifier,
                onRemoveItem: _removeFromCart,
                onClearCart: _clearCart,
              ),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => DiscoverScreen(cartNotifier: _cartNotifier),
            );
        }
      },
    );
  }
}