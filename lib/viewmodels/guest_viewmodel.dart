import 'package:flutter/material.dart';
import 'package:grad_project/consts/app_assets.dart';

class GuestViewModel extends ChangeNotifier {
  // Auth State
  bool _isGuest = true; // User is in guest mode
  bool _isLoggedIn = false; // User has logged in
  String _userFullName = ''; // Logged-in user's full name
  String _userEmail = ''; // Logged-in user's email
  String _userPhone = ''; // Logged-in user's phone

  bool get isGuest => _isGuest;
  bool get isLoggedIn => _isLoggedIn;
  String get userFullName => _userFullName;
  String get userEmail => _userEmail;
  String get userPhone => _userPhone;

  void setGuestMode(bool value) {
    _isGuest = value;
    notifyListeners();
  }

  // Authentication Methods
  void login(String fullName, String email, String phone) {
    _setLoading(true);
    _isGuest = false;
    _isLoggedIn = true;
    _userFullName = fullName;
    _userEmail = email;
    _userPhone = phone;
    _clearError();

    // Simulate data loading delay
    Future.delayed(const Duration(milliseconds: 1500), () {
      _setLoading(false);
      notifyListeners();
    });
    notifyListeners();
  }

  void logout() {
    _isGuest = true;
    _isLoggedIn = false;
    _userFullName = '';
    _userEmail = '';
    _userPhone = '';
    _searchHistory.clear();
    notifyListeners();
  }

  // Loading State
  bool _isDataLoading = false;
  bool get isDataLoading => _isDataLoading;

  void _setLoading(bool value) {
    _isDataLoading = value;
  }

  // Banner Data
  final List<Map<String, dynamic>> promoBanners = [
    {
      'imageUrl': AppAssets.bannerImage,
      'title': 'Gatis Ongkir\nSelama PPKM!',
      'subtitle': 'Periode Mei - Agustus 2021',
      'backgroundColor': Color(0xFF3669C9),
      'textColor': Colors.white,
    },
    {
      'imageUrl': AppAssets.bannerImage,
      'title': 'Kemerdekaan\nDiskon 70%',
      'subtitle': 'Periode Agustus 2021',
      'backgroundColor': Color(0xFF184DAD),
      'textColor': Colors.white,
    },
    {
      'imageUrl': AppAssets.bannerImage,
      'title': 'Flash Sale\nUp to 50%',
      'subtitle': 'Today Only!',
      'backgroundColor': Color(0xFFFE3A30),
      'textColor': Colors.white,
    },
  ];

  final List<Map<String, dynamic>> specialBanners = [
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'C02 - Cable Multifuntion',
      'subtitle': 'Shop now',
      'backgroundColor': Color(0xFF0ACF83),
    },
    {
      'imageUrl': AppAssets.powerDeviceImage,
      'title': 'Wireless Charger',
      'subtitle': 'Get it now',
      'backgroundColor': Color(0xFFFF6B6B),
    },
  ];

  final List<Map<String, dynamic>> bestBanners = [
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Modular\nHeadphone',
      'subtitle': 'Shop now',
      'backgroundColor': Color(0xFF3669C9),
    },
    {
      'imageUrl': AppAssets.powerDeviceImage,
      'title': 'Smart\nWatch',
      'subtitle': 'Explore',
      'backgroundColor': Color(0xFF8B5CF6),
    },
  ];

  // Product Data
  final List<Map<String, dynamic>> featuredProducts = [
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'TMA-2 HD Wireless',
      'price': 'Rp. 1.500.000',
      'rating': 4.6,
      'reviews': 86,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.tmaImage,
      'title': 'Sony WH-1000XM4',
      'price': 'Rp. 2.200.000',
      'rating': 4.8,
      'reviews': 124,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Bose QuietComfort 45',
      'price': 'Rp. 1.800.000',
      'rating': 4.7,
      'reviews': 98,
      'isSale': false,
    },
    {
      'imageUrl': 'https://picsum.photos/seed/feat4/300/300',
      'title': 'Apple AirPods Pro',
      'price': 'Rp. 2.500.000',
      'rating': 4.9,
      'reviews': 156,
      'isSale': false,
    },
  ];

  final List<Map<String, dynamic>> bestSellers = [
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'TMA-2 HD Wireless',
      'price': 'Rp. 1.500.000',
      'rating': 4.6,
      'reviews': 86,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.powerDeviceImage,
      'title': 'JBL Tune 750BTNC',
      'price': 'Rp. 1.200.000',
      'rating': 4.5,
      'reviews': 72,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Sennheiser HD 450BT',
      'price': 'Rp. 1.600.000',
      'rating': 4.7,
      'reviews': 89,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Beats Studio3',
      'price': 'Rp. 2.100.000',
      'rating': 4.6,
      'reviews': 102,
      'isSale': false,
    },
  ];

  final List<Map<String, dynamic>> newArrivals = [
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'TMA-2 HD Wireless',
      'price': 'Rp. 1.500.000',
      'rating': 4.6,
      'reviews': 86,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.powerDeviceImage,
      'title': 'Samsung Galaxy Buds Pro',
      'price': 'Rp. 1.100.000',
      'rating': 4.4,
      'reviews': 65,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Anker Soundcore Q30',
      'price': 'Rp. 950.000',
      'rating': 4.5,
      'reviews': 54,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Jabra Elite 85h',
      'price': 'Rp. 1.700.000',
      'rating': 4.6,
      'reviews': 78,
      'isSale': false,
    },
  ];

  final List<Map<String, dynamic>> topRated = [
    {
      'imageUrl': AppAssets.tmaImage,
      'title': 'TMA-2 HD Wireless',
      'price': 'Rp. 1.500.000',
      'rating': 4.6,
      'reviews': 86,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.powerDeviceImage,
      'title': 'Sony WF-1000XM4',
      'price': 'Rp. 1.900.000',
      'rating': 4.9,
      'reviews': 142,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'AirPods Max',
      'price': 'Rp. 3.200.000',
      'rating': 4.8,
      'reviews': 189,
      'isSale': false,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Bose 700',
      'price': 'Rp. 2.400.000',
      'rating': 4.7,
      'reviews': 134,
      'isSale': false,
    },
  ];

  final List<Map<String, dynamic>> specialOffers = [
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'TMA-2 HD Wireless',
      'price': 'Rp 1.000.000',
      'originalPrice': 'Rp 1.500.000',
      'rating': 4.6,
      'reviews': 86,
      'isSale': true,
    },
    {
      'imageUrl': AppAssets.powerDeviceImage,
      'title': 'JBL Flip 5',
      'price': 'Rp 700.000',
      'originalPrice': 'Rp 1.000.000',
      'rating': 4.5,
      'reviews': 68,
      'isSale': true,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Anker Soundcore Life Q20',
      'price': 'Rp 600.000',
      'originalPrice': 'Rp 900.000',
      'rating': 4.4,
      'reviews': 52,
      'isSale': true,
    },
    {
      'imageUrl': AppAssets.headPhoneImage,
      'title': 'Skullcandy Crusher',
      'price': 'Rp 1.200.000',
      'originalPrice': 'Rp 1.800.000',
      'rating': 4.3,
      'reviews': 47,
      'isSale': true,
    },
  ];

  // News Data
  final List<Map<String, dynamic>> newsArticles = [
    {
      'imageUrl': AppAssets.latestNewsImage1,
      'title': 'Philosophy That Addresses Topics Such As Goodness',
      'subtitle': 'Agar tetap kinclong, bodi motor ten...',
      'date': '13 Jan 2021',
    },
    {
      'imageUrl': AppAssets.latestNewsImage2,
      'title':
          'Many Inquiries Outside Of Academia Are Philosophical In The Broad Sense',
      'subtitle': 'In one general sense, philosophy is ass...',
      'date': '13 Jan 2021',
    },
    {
      'imageUrl': AppAssets.latestNewsImage3,
      'title': 'Tips Merawat Bodi Mobil agar Tidak Terlihat Kusam',
      'subtitle': 'Agar tetap kinclong, bodi motor ten...',
      'date': '13 Jan 2021',
    },
  ];

  // Categories
  final List<Map<String, dynamic>> categories = [
    {'label': 'Foods', 'iconAssetPath': AppAssets.foodsImage},
    {'label': 'Gift', 'iconAssetPath': AppAssets.giftImage},
    {'label': 'Fashion', 'iconAssetPath': AppAssets.fashionImage},
    {'label': 'Compute', 'iconAssetPath': AppAssets.companyImage},
    {'label': 'Gadget', 'iconAssetPath': AppAssets.gadgetImage},
  ];

  // UI State
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Methods
  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  // Filter functionality
  void filterByCategory(String category) {
    // Implement filter logic
    notifyListeners();
  }

  // Navigation callbacks
  void onSeeAllFeatured() {
    // Navigate to featured products
  }

  void onSeeAllBestSellers() {
    // Navigate to best sellers
  }

  void onSeeAllNews(BuildContext context) {
    // Navigate to news list
    Navigator.pushNamed(context, '/news-list');
  }

  void onProductTap(Map<String, dynamic> product) {
    // Navigate to product details
  }

  void onCategoryTap(String category) {
    filterByCategory(category);
  }

  void onNewsArticleTap(BuildContext context, Map<String, dynamic> article) {
    // Navigate to article details
    Navigator.pushNamed(context, '/news-detail', arguments: article);
  }

  // Search functionality
  final List<String> _searchHistory = [];
  List<String> get searchHistory => _searchHistory;

  void addToSearchHistory(String query) {
    if (query.isNotEmpty && !_searchHistory.contains(query)) {
      _searchHistory.insert(0, query);
      if (_searchHistory.length > 10) {
        _searchHistory.removeLast();
      }
      notifyListeners();
    }
  }

  void removeFromSearchHistory(String query) {
    _searchHistory.remove(query);
    notifyListeners();
  }

  void clearSearchHistory() {
    _searchHistory.clear();
    notifyListeners();
  }

  List<Map<String, dynamic>> searchProducts(String query) {
    if (query.isEmpty) {
      return [];
    }
    return featuredProducts
        .where(
          (product) => product['name'].toString().toLowerCase().contains(
            query.toLowerCase(),
          ),
        )
        .toList();
  }

  void addToWishlist(Map<String, dynamic> product) {
    // TODO: Implement wishlist logic
  }

  void shareProduct(Map<String, dynamic> product) {
    // TODO: Implement share logic
  }

  void addToCart(Map<String, dynamic> product) {
    // TODO: Implement cart logic
  }
}
