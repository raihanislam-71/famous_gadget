import 'product.dart';

class ProductCatalog {
  ProductCatalog._();

  static final List<Product> searchableProducts = List<Product>.unmodifiable([
    ...Product.demoProducts,
    Product.demoForId('xiaomi-pad'),
    Product.demoForId('realme-buds'),
    Product.demoForId('boya-mic'),
    Product.demoForId('wanbo-projector'),
    Product.demoForId('logitech-webcam'),
    Product.demoForId('anker-powercore'),
    Product.demoForId('samsung-tab'),
    Product.demoForId('aventho-headset'),
  ]);
}
