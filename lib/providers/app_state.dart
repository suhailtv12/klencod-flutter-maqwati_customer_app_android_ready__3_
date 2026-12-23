import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../models/user_profile.dart';

class AppState extends ChangeNotifier {
  final List<Product> _products = List.of(MockData.products);
  final List<CartItem> _cart = List.of(MockData.initialCart);
  final Set<String> _favoriteIds = {'p1', 'p2'};
  final List<CustomerOrder> _orders = List.of(MockData.initialOrders);
  final List<WalletTransaction> _transactions =
      List.of(MockData.initialTransactions);
  final List<SavedAddress> _addresses = List.of(MockData.initialAddresses);
  final List<AppNotification> _notifications =
      List.of(MockData.initialNotifications);

  final UserProfile user = MockData.initialUser;

  int currentTab = 0; // 0: الرئيسية, 1: المفضلة, 2: الأصناف, 3: الطلبات, 4: حسابي
  String selectedCategory = 'الكل';
  String searchQuery = '';
  double deliveryFee = 1000;
  double promoDiscount = 0;
  String? appliedPromoCode;

  List<Product> get products => _products;
  List<CartItem> get cart => _cart;
  List<CustomerOrder> get orders => _orders;
  List<WalletTransaction> get transactions => _transactions;
  List<SavedAddress> get addresses => _addresses;
  List<AppNotification> get notifications => _notifications;

  int get unreadNotificationsCount =>
      _notifications.where((n) => !n.isRead).length;

  int get cartItemCount =>
      _cart.fold<int>(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _cart.fold<double>(0, (sum, item) => sum + item.totalPrice);

  double get total =>
      (subtotal + (_cart.isEmpty ? 0 : deliveryFee) - promoDiscount)
          .clamp(0, double.infinity);

  List<Product> get filteredProducts {
    return _products.where((p) {
      final matchesCategory =
          selectedCategory == 'الكل' || p.category == selectedCategory;
      final q = searchQuery.trim();
      final matchesSearch = q.isEmpty ||
          p.name.contains(q) ||
          p.origin.contains(q) ||
          p.category.contains(q);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  List<Product> get favoriteProducts =>
      _products.where((p) => _favoriteIds.contains(p.id)).toList();

  bool isFavorite(String productId) => _favoriteIds.contains(productId);

  void setTab(int index) {
    currentTab = index;
    notifyListeners();
  }

  void setCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    searchQuery = query;
    notifyListeners();
  }

  void toggleFavorite(String productId) {
    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
    } else {
      _favoriteIds.add(productId);
    }
    notifyListeners();
  }

  void addToCart(Product product, {String bundle = 'علاقة عادية', int qty = 1}) {
    final existingIdx = _cart.indexWhere(
      (item) => item.product.id == product.id && item.selectedBundle == bundle,
    );
    if (existingIdx >= 0) {
      _cart[existingIdx].quantity += qty;
    } else {
      _cart.add(CartItem(
        product: product,
        quantity: qty,
        selectedBundle: bundle,
      ));
    }
    notifyListeners();
  }

  void updateQuantity(int index, int delta) {
    if (index < 0 || index >= _cart.length) return;
    _cart[index].quantity += delta;
    if (_cart[index].quantity <= 0) {
      _cart.removeAt(index);
    }
    notifyListeners();
  }

  void removeFromCart(int index) {
    if (index < 0 || index >= _cart.length) return;
    _cart.removeAt(index);
    notifyListeners();
  }

  bool applyPromoCode(String code) {
    final normalized = code.trim().toUpperCase();
    if (normalized == 'MAQWATI10' || normalized == 'YEMEN') {
      appliedPromoCode = normalized;
      promoDiscount = (subtotal * 0.10).roundToDouble();
      notifyListeners();
      return true;
    }
    return false;
  }

  void topUpWallet(double amount, String method) {
    user.walletBalance += amount;
    _transactions.insert(
      0,
      WalletTransaction(
        id: 't_${DateTime.now().millisecondsSinceEpoch}',
        title: 'شحن رصيد المحفظة',
        subtitle: 'عبر $method',
        amount: amount,
        isCredit: true,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  bool redeemPoints(int pointsToRedeem) {
    if (user.loyaltyPoints < pointsToRedeem || pointsToRedeem <= 0) {
      return false;
    }
    final cashValue = pointsToRedeem * 10.0; // كل نقطة = 10 ريال
    user.loyaltyPoints -= pointsToRedeem;
    user.walletBalance += cashValue;
    _transactions.insert(
      0,
      WalletTransaction(
        id: 't_${DateTime.now().millisecondsSinceEpoch}',
        title: 'استبدال نقاط الولاء',
        subtitle: 'استبدال $pointsToRedeem نقطة',
        amount: cashValue,
        isCredit: true,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
    return true;
  }

  CustomerOrder placeOrder({
    required String address,
    required String paymentMethod,
  }) {
    final orderNum = '#MQ${20261235 + _orders.length}';
    final orderSubtotal = subtotal;
    final orderTotal = total;

    if (paymentMethod == 'محفظة مقوتي' && user.walletBalance >= orderTotal) {
      user.walletBalance -= orderTotal;
      _transactions.insert(
        0,
        WalletTransaction(
          id: 't_${DateTime.now().millisecondsSinceEpoch}',
          title: 'دفع طلب $orderNum',
          subtitle: '${_cart.length} أصناف',
          amount: orderTotal,
          isCredit: false,
          date: DateTime.now(),
        ),
      );
    }

    user.loyaltyPoints += 30;

    final newOrder = CustomerOrder(
      id: 'ord_${DateTime.now().millisecondsSinceEpoch}',
      orderNumber: orderNum,
      items: _cart
          .map((e) => CartItem(
                product: e.product,
                quantity: e.quantity,
                selectedBundle: e.selectedBundle,
              ))
          .toList(),
      subtotal: orderSubtotal,
      deliveryFee: deliveryFee,
      discount: promoDiscount,
      total: orderTotal,
      status: OrderStatus.ordered,
      createdAt: DateTime.now(),
      address: address,
      paymentMethod: paymentMethod,
      etaMinutes: 25,
      driver: MockData.defaultDriver,
    );

    _orders.insert(0, newOrder);
    _cart.clear();
    promoDiscount = 0;
    appliedPromoCode = null;
    notifyListeners();
    return newOrder;
  }

  void addAddress(SavedAddress addr) {
    if (addr.isDefault) {
      for (final a in _addresses) {
        a.isDefault = false;
      }
    }
    _addresses.add(addr);
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }
}
