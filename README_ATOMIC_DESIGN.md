# 📱 Tienda Atómica - Ecommerce App

Una aplicación de ecommerce desarrollada en Flutter siguiendo los principios del **Diseño Atómico** para una arquitectura de UI escalable y mantenible.

## 🎯 Arquitectura: Diseño Atómico

Este proyecto implementa el patrón de Diseño Atómico creado por Brad Frost, organizando los componentes de UI en una jerarquía clara:

```
lib/
├── models/
│   └── product.dart           # Modelo de datos para productos
├── providers/
│   └── cart_provider.dart     # Manejo de estado del carrito
└── ui/
    ├── atoms/                 # Componentes básicos e indivisibles
    │   ├── product_title.dart
    │   ├── product_price.dart
    │   └── product_image.dart
    ├── molecules/             # Grupos de átomos funcionando juntos
    │   ├── product_card.dart
    │   └── cart_item_row.dart
    ├── organisms/             # Secciones reutilizables de la interfaz
    │   ├── product_grid.dart
    │   └── shopping_cart_list.dart
    ├── templates/             # Estructuras de página
    │   ├── home_template.dart
    │   └── cart_template.dart
    └── pages/                 # Páginas completas con datos
        ├── home_page.dart
        └── cart_page.dart
```

## 🔧 Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo móvil
- **Provider**: Manejo de estado
- **Material Design**: Sistema de diseño e iconos
- **FontAwesome Flutter**: Iconos profesionales adicionales
- **Diseño basado en iconos**: Interfaz consistente y rápida

## 🚀 Características

### ⚛️ Átomos
- **ProductTitle**: Widget de texto para mostrar nombres de productos
- **ProductPrice**: Widget para mostrar precios con formato
- **ProductImage**: Widget optimizado que usa iconos profesionales
- **ProductIcon**: Widget especializado para mostrar iconos de productos

## 🎨 Sistema de Iconos Profesionales

### Ventajas de Usar Iconos
- ✅ **Carga instantánea**: No depende de conexión a internet
- ✅ **Consistencia visual**: Todos los productos lucen uniformes
- ✅ **Escalabilidad perfecta**: Vectoriales, se ven bien en cualquier tamaño
- ✅ **Menor uso de datos**: No consume ancho de banda
- ✅ **Mejor rendimiento**: No hay tiempos de carga
- ✅ **Accesibilidad**: Más fácil de identificar para usuarios

### Iconos de Productos Implementados
- 💻 **Laptop**: `Icons.laptop_mac` - Azul
- 📱 **Smartphone**: `Icons.smartphone` - Verde  
- 🎧 **Audífonos**: `Icons.headphones` - Naranja
- ⌨️ **Teclado**: `Icons.keyboard` - Púrpura
- 🖥️ **Monitor**: `Icons.monitor` - Rosa
- 🖱️ **Mouse**: `Icons.mouse` - Azul gris
- 📷 **Cámara**: `Icons.camera_alt` - Marrón
- 📱 **Tablet**: `Icons.tablet_mac` - Teal
- ⌚ **Smartwatch**: `Icons.watch` - Índigo
- 🔊 **Altavoz**: `Icons.speaker` - Naranja profundo

### 🧬 Moléculas
- **ProductCard**: Tarjeta que combina imagen, título, precio y botón de añadir al carrito
- **CartItemRow**: Fila del carrito con controles de cantidad y eliminación

### 🦠 Organismos
- **ProductGrid**: Cuadrícula de productos usando ProductCard
- **ShoppingCartList**: Lista de items del carrito con funcionalidades completas

### 📄 Templates y Páginas
- **HomeTemplate**: Estructura base de la página principal
- **CartTemplate**: Estructura base de la página del carrito
- **HomePage**: Página principal con productos
- **CartPage**: Página del carrito de compras

## 🛒 Funcionalidades del Carrito

- ✅ Añadir productos al carrito
- ✅ Incrementar/decrementar cantidad
- ✅ Eliminar productos individuales
- ✅ Vaciar carrito completo
- ✅ Cálculo automático de totales
- ✅ Contador de items en el AppBar
- ✅ Navegación entre páginas

## 🎨 Beneficios del Diseño Atómico

1. **Reutilización**: Los componentes pueden ser reutilizados en diferentes contextos
2. **Mantenibilidad**: Cambios en un átomo se reflejan en toda la aplicación
3. **Escalabilidad**: Fácil añadir nuevas features siguiendo la misma estructura
4. **Consistencia**: Garantiza un diseño coherente en toda la aplicación
5. **Testing**: Facilita las pruebas unitarias de componentes individuales

## 🏃‍♂️ Cómo Ejecutar

1. Asegúrate de tener Flutter instalado
2. Clona este repositorio
3. Ejecuta `flutter pub get` para instalar dependencias
4. Ejecuta `flutter run` para iniciar la aplicación

## 📱 Funcionalidades Futuras

- [ ] Persistencia de datos local
- [ ] Integración con API backend
- [ ] Sistema de autenticación
- [ ] Historial de pedidos
- [ ] Filtros y búsqueda de productos
- [ ] Favoritos
- [ ] Pasarela de pagos

## 🤝 Contribuir

Este proyecto está diseñado como ejemplo educativo del patrón de Diseño Atómico en Flutter. ¡Las contribuciones son bienvenidas!

---

*Desarrollado con ❤️ siguiendo los principios del Diseño Atómico*