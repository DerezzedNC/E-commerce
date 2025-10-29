/// Helper para generar URLs de imágenes de productos
class ProductImageService {
  // Base URLs para diferentes servicios de imágenes
  static const String _picsum = 'https://picsum.photos';
  static const String _unsplash = 'https://source.unsplash.com';
  
  /// Genera una URL de imagen usando Lorem Picsum (imágenes genéricas)
  static String getPicsumImage({
    int width = 300,
    int height = 200,
    int seed = 1,
  }) {
    return '$_picsum/$width/$height?random=$seed';
  }
  
  /// Genera una URL de imagen usando Unsplash con búsqueda por categoría
  static String getUnsplashImage({
    int width = 300,
    int height = 200,
    required String category,
  }) {
    return '$_unsplash/${width}x$height/?$category';
  }
  
  /// URLs específicas para diferentes tipos de productos
  static String getLaptopImage() => getUnsplashImage(category: 'laptop,computer');
  static String getPhoneImage() => getUnsplashImage(category: 'smartphone,phone');
  static String getHeadphonesImage() => getUnsplashImage(category: 'headphones,audio');
  static String getKeyboardImage() => getUnsplashImage(category: 'keyboard,tech');
  static String getMonitorImage() => getUnsplashImage(category: 'monitor,screen');
  static String getMouseImage() => getUnsplashImage(category: 'mouse,computer');
  
  /// Fallback para imágenes genéricas de tecnología
  static String getTechImage({int seed = 1}) {
    return getUnsplashImage(category: 'technology,gadget');
  }
  
  /// Lista de colores para placeholder
  static const List<String> placeholderColors = [
    '2196F3', // Blue
    '4CAF50', // Green  
    'FF9800', // Orange
    '9C27B0', // Purple
    'F44336', // Red
    '607D8B', // Blue Grey
  ];
  
  /// Genera placeholder con color específico
  static String getColorPlaceholder({
    int width = 300,
    int height = 200,
    String? color,
    String text = 'Producto',
  }) {
    final placeholderColor = color ?? placeholderColors[0];
    return 'https://via.placeholder.com/${width}x$height/$placeholderColor/FFFFFF?text=$text';
  }
}