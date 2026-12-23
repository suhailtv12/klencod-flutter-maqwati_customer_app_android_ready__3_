import '../models/cart_item.dart';
import '../models/driver.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../models/user_profile.dart';

class MockData {
  static const List<String> categories = ['الكل', 'فاخر', 'مميز', 'عادي'];

  static const List<Product> products = [
    Product(
      id: 'p1',
      name: 'قات فاخر',
      category: 'فاخر',
      origin: 'ضلاع - صنعاء',
      price: 5000,
      badge: 'الأكثر طلباً',
      description:
          'قات ضلاعي قطف اليوم بأوراق ناعمة وطازجة، منتقى بعناية ومغلف بحافظة رطوبة للحفاظ على الطراوة والجودة حتى باب منزلك.',
      rating: 4.9,
      reviewsCount: 184,
      freshnessLabel: 'قطف اليوم • قبل 3 ساعات',
      accentShade: 0,
    ),
    Product(
      id: 'p2',
      name: 'قات مميز',
      category: 'مميز',
      origin: 'همدان - صنعاء',
      price: 4000,
      badge: 'توصيل سريع',
      description:
          'قات همداني مميز بمذاق متوازن وجودة عالية، مناسب للجلسات اليومية والمناسبات، يصل إليك مغلفاً بشكل محكم وآمن.',
      rating: 4.8,
      reviewsCount: 132,
      freshnessLabel: 'قطف اليوم • قبل 4 ساعات',
      accentShade: 1,
    ),
    Product(
      id: 'p3',
      name: 'قات ممتاز',
      category: 'فاخر',
      origin: 'أرحب - صنعاء',
      price: 3500,
      description:
          'قات أرحبي ممتاز ذو أوراق خضراء نضرة وجودة ممتازة مقابل السعر، اختيار مفضل لدى عملاء مقوتي الدائمين.',
      rating: 4.7,
      reviewsCount: 98,
      freshnessLabel: 'قطف اليوم • قبل 5 ساعات',
      accentShade: 2,
    ),
    Product(
      id: 'p4',
      name: 'قات بلدي',
      category: 'عادي',
      origin: 'يافع - لحج',
      price: 2500,
      description:
          'قات بلدي طازج وطبيعي بسعر اقتصادي، منتقى يومياً من مزارع يافع ومجهز للتوصيل الفوري في جميع أحياء المدينة.',
      rating: 4.6,
      reviewsCount: 74,
      freshnessLabel: 'قطف اليوم • قبل 6 ساعات',
      accentShade: 3,
    ),
    Product(
      id: 'p5',
      name: 'قات شامي فاخر',
      category: 'فاخر',
      origin: 'حجة - المحابشة',
      price: 6000,
      badge: 'نادر',
      description:
          'أجود أنواع القات الشامي بدرجة أولى، قطف صباحي محدود الكمية وتغليف مبرد خاص يحافظ على نضارته.',
      rating: 5.0,
      reviewsCount: 65,
      freshnessLabel: 'قطف صباحي • محدود',
      accentShade: 0,
    ),
    Product(
      id: 'p6',
      name: 'قات صوطي مميز',
      category: 'مميز',
      origin: 'الضالع - جحاف',
      price: 4500,
      description:
          'قات صوطي نقي وطازج بأوراق متماسكة ونكهة أصيلة، متوفر بكميات يومية منتظمة وتوصيل فوري.',
      rating: 4.8,
      reviewsCount: 89,
      freshnessLabel: 'قطف اليوم • قبل 4 ساعات',
      accentShade: 1,
    ),
  ];

  static const Driver defaultDriver = Driver(
    id: 'd1',
    name: 'أحمد محمد',
    phone: '+967 771234567',
    rating: 4.9,
    tripsCount: 412,
    vehicle: 'دراجة نارية خضراء - رقم 4821',
  );

  static UserProfile initialUser = UserProfile(
    name: 'خالد علي',
    phone: '+967 712345678',
    isVerified: true,
    walletBalance: 12500,
    loyaltyPoints: 250,
  );

  static List<CartItem> initialCart = [
    CartItem(product: products[0], quantity: 1, selectedBundle: 'علاقة عادية'),
    CartItem(product: products[1], quantity: 1, selectedBundle: 'علاقة عادية'),
  ];

  static List<CustomerOrder> initialOrders = [
    CustomerOrder(
      id: 'ord1',
      orderNumber: '#MQ20261234',
      items: [
        CartItem(product: products[1], quantity: 1),
      ],
      subtotal: 4000,
      deliveryFee: 1000,
      total: 4000,
      status: OrderStatus.onTheWay,
      createdAt: DateTime(2026, 12, 23, 9, 35),
      address: 'عدن - المنصورة - شارع التسعين، بجانب مسجد النور',
      paymentMethod: 'محفظة مقوتي',
      etaMinutes: 15,
      driver: defaultDriver,
    ),
    CustomerOrder(
      id: 'ord2',
      orderNumber: '#MQ20261198',
      items: [
        CartItem(product: products[0], quantity: 1),
      ],
      subtotal: 5000,
      deliveryFee: 1000,
      total: 6000,
      status: OrderStatus.delivered,
      createdAt: DateTime(2026, 12, 20, 13, 10),
      address: 'عدن - كريتر - حي الطويلة، منزل رقم 14',
      paymentMethod: 'الدفع عند الاستلام',
      etaMinutes: 0,
      driver: const Driver(
        id: 'd2',
        name: 'سالم عبدالله',
        phone: '+967 734567890',
        rating: 4.8,
        tripsCount: 289,
        vehicle: 'دراجة نارية - رقم 3190',
      ),
    ),
  ];

  static List<WalletTransaction> initialTransactions = [
    WalletTransaction(
      id: 't1',
      title: 'شحن رصيد المحفظة',
      subtitle: 'عبر حساب الكريمي جوال',
      amount: 15000,
      isCredit: true,
      date: DateTime(2026, 12, 22, 16, 40),
    ),
    WalletTransaction(
      id: 't2',
      title: 'دفع طلب #MQ20261234',
      subtitle: 'قات مميز × 1',
      amount: 4000,
      isCredit: false,
      date: DateTime(2026, 12, 23, 9, 35),
    ),
    WalletTransaction(
      id: 't3',
      title: 'مكافأة نقاط الولاء',
      subtitle: 'استبدال 100 نقطة',
      amount: 1500,
      isCredit: true,
      date: DateTime(2026, 12, 19, 11, 20),
    ),
  ];

  static List<SavedAddress> initialAddresses = [
    SavedAddress(
      id: 'a1',
      label: 'المنزل',
      city: 'عدن',
      district: 'المنصورة',
      details: 'شارع التسعين، بجانب مسجد النور، عمارة 12',
      isDefault: true,
    ),
    SavedAddress(
      id: 'a2',
      label: 'العمل / الديوان',
      city: 'عدن',
      district: 'كريتر',
      details: 'حي الطويلة، الشارع العام، الدور الثاني',
      isDefault: false,
    ),
  ];

  static List<AppNotification> initialNotifications = [
    AppNotification(
      id: 'n1',
      title: 'طلبك #MQ20261234 في الطريق إليك!',
      body: 'المندوب أحمد محمد متجه إلى عنوانك، الوقت المتوقع 15 دقيقة.',
      timeAgo: 'منذ 5 دقائق',
      isRead: false,
    ),
    AppNotification(
      id: 'n2',
      title: 'عرض خاص اليوم 🎉',
      body: 'استخدم كود MAQWATI10 للحصول على خصم 10% على القات الفاخر.',
      timeAgo: 'منذ ساعتين',
      isRead: false,
    ),
    AppNotification(
      id: 'n3',
      title: 'تم إضافة 50 نقطة ولاء',
      body: 'مبروك! حصلت على 50 نقطة بعد إتمام طلبك السابق بنجاح.',
      timeAgo: 'أمس',
      isRead: true,
    ),
  ];
}
