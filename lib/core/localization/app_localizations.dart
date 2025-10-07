import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Splash
      'sliding_text': 'Adam Health',

      // Home
      'banner1': 'Daily care for your child',
      'banner11':
          'Combines gentle care with a safe formula free of harmful substances, giving your little one moisturizing and protection that lasts all day.',
      'banner11_button': 'Shop Now',
      'banner2':
          'With Moveflex... Regain your strength and live your life freely',
      'banner22':
          'Studied ingredients to support joints and cartilage, effectively and safely.',
      'categories': 'Most Popular Products',
      'newest_items': 'Latest Products',
      'more': 'More',
      'add_to_cart': 'Add to Cart',
      'remove_from_cart': 'Remove from Cart',
      'read_more': 'Read More',
      'read_less': 'Read Less',
      'more_option': 'Select an option',
      'r_s': 'R.S',

      // Category
      'category1': 'Newborn Care',
      'category2': 'Child Care',
      'category3': 'Normal Hair',
      'category4': 'Straight Hair',
      'category5': 'Curly Hair',

      // Drawer
      'home': 'Home',
      'help': 'Help',
      'contact_us': 'Contact Us',
      'faqs': 'FAQs',
      'language': 'Language',
      'dark_mode': 'Dark',
      'light_mode': 'Light',
      'system_mode': 'Auto',
      'change_theme': 'Theme',
      'settings': 'Settings',

      // Profile
      'profile': 'Profile',
      'past_orders': 'Past Orders',
      'privacy': 'Privacy Policy',
      'refund': 'Refund Policy',
      'logout': 'Logout',
      'about_us': 'About Us',
      'terms': 'Terms and Conditions',
      'user_name': 'Username',

      // Item Details
      'description': 'Description',
      'no_description': 'No description ',

      // Cart
      'cart': 'Shopping Cart',
      'main_cart': 'Cart',
      'total': 'Total:',
      'item_total': 'Products Price',
      'discount': 'Discount',
      'checkout': 'Checkout',
      'address': 'Address',
      'no_cart': 'Cart is Empty',

      // Favorite
      'fav': 'Favorites',
      'no_fav': 'No products in favorites',
      'all_added': 'All products added to cart',
      'add_all_to_cart': 'Add All to Cart',
      // Search
      'search': 'Search',
      'searchhere': 'Search here',
      'serchtoshow': 'Search to show results',
      'noresult': 'No results',
      'resut': 'Results',

      // Store
      'store': 'Store',
      'all_product': 'All Products',
      'filter': 'Filter Products',
      'sort_by': 'Sort by:',
      'default_sorting': 'Default',
      'high_price': 'Highest Price',
      'newest_first': 'Newest First',
      'popularity': 'Most Popular',
      'apply': 'Apply',
      'only_sale': 'Sale Products Only',
      'on_stock': 'In Stock Only',

      // User Details Form
      'user_info': 'User Information',
      'first_name': 'First Name',
      'last_name': 'Last Name',
      'email': 'Email',
      'phone': 'Phone Number',
      'whatsapp': 'WhatsApp Number',
      'country': 'Country',
      'city': 'City',
      'street': 'Street Name',
      'building': 'Building Number',
      'apartment': 'Apartment Number',
      'floor': 'Floor Number',
      'continue_payment': 'Continue to Payment',

      // Validation Messages
      'enter_first_name': 'Enter first name',
      'enter_last_name': 'Enter last name',
      'enter_email': 'Enter email',
      'invalid_email': 'Invalid email',
      'enter_phone': 'Enter phone number',
      'invalid_saudi_phone': 'Invalid Saudi number, must start with 05',
      'enter_whatsapp': 'Enter WhatsApp number',
      'enter_address': 'Enter address',
      'enter_country': 'Enter country',
      'enter_city': 'Enter city',
      'enter_street': 'Enter street name',
      'enter_building': 'Enter building number',
      'enter_apartment': 'Enter apartment number',
      'enter_floor': 'Enter floor number',

      // Error Messages
      'payment_error': 'Payment error',
      'order_error': 'Order creation error',
    },
    'ar': {
      // Splash
      'sliding_text': 'صحة ادم',

      // Home
      'banner1': 'عناية بتدولين كل يوم لطفلك',
      'banner11':
          'يجمع بين العناية اللطيفة والتركيبة الآمنة الخالية من المواد الضارة، ليمنح صغيرك ترطيب وحماية تدوم طول اليوم.',
      'banner11_button': 'تسوق الآن',
      'banner2': 'مع موفليكس… استعيد قوتك وعيش حياتك بحرية ',
      'banner22': 'مكونات مدروسة لدعم المفاصل والغضاريف، بفعالية وأمان.',
      'categories': 'المنتجات الاكثر شيوعا',
      'newest_items': 'احدث المنتجات',
      'more': 'المزيد',
      'add_to_cart': 'اضف الي السلة',
      'remove_from_cart': 'احذف من السله',
      'read_more': 'قراءة المزيد',
      'read_less': 'قراءة أقل',
      'r_s': 'ر.س',

      'more_option': 'تحديد احد الخيارات',
      // search
      'search': 'البحث',
      'searchhere': 'ابحث هنا',

      'serchtoshow': 'ابحث لعرض النتائج',
      'noresult': 'لا توجد نتائج',
      'resut': 'النتائج',

      // Category
      'category1': 'العناية بالمولود',
      'category2': 'العناية بالاطفال',
      'category3': 'الشعر العادي',
      'category4': 'الشعر اليس',
      'category5': 'الشعر الكيرلي',

      // Drawer
      'home': 'الرئيسية',
      'help': 'المساعدة',
      'contact_us': 'اتصل بنا',
      'faqs': 'الأسئلة الشائعة',
      'language': 'اللغة',
      'dark_mode': 'داكن',
      'light_mode': 'فاتح',
      'system_mode': 'تلقائي',
      'change_theme': 'المظهر',
      'settings': 'الإعدادات',

      // Profile
      'profile': 'الملف الشخصي',
      'past_orders': 'الطلبات السابقة',
      'privacy': 'سياسه الخصوصية',
      'refund': 'سياسه الاسترجاع',
      'logout': 'تسجيل الخروج',
      'about_us': 'من نحن',
      'terms': 'الأحكام والشروط',
      'user_name': 'اسم المستخدم',

      // Item Details
      'description': 'وصف المنتج',
      'no_description': 'لا يوجد وصف ',

      // Cart
      'cart': 'سلة التسوق',
      'main_cart': 'العربة',

      'total': 'المجموع:',
      'item_total': 'سعر المنتجات',
      'discount': 'الخصم',
      'checkout': 'انمام الطلب',
      'address': 'العنوان',
      'no_cart': 'السلة فارغة',

      // Favorite
      'fav': 'المفضله',
      'no_fav': 'لا توجد منتجات في المفضلة',
      'all_added': 'تم إضافة جميع المنتجات للسلة',
      'add_all_to_cart': 'اضف الجميع الي السلة',

      // Store
      'store': 'المتجر',

      'all_product': 'جميع المنتجات',
      'filter': 'فلترة المنتجات',
      'sort_by': 'ترتيب حسب:',
      'default_sorting': 'الافتراضي',
      'high_price': 'الأعلى سعرا',
      'newest_first': 'الأحدث أولاً',
      'popularity': 'الأكثر شيوعاً',
      'apply': 'تطبيق',
      'only_sale': 'المنتجات المخفضة فقط',
      'on_stock': 'لمتوفر في المخزون فقط',

      // User Details Form
      'user_info': 'معلومات المستخدم',
      'first_name': 'الاسم الأول',
      'last_name': 'الاسم الثاني',
      'email': 'البريد الإلكتروني',
      'phone': 'رقم الهاتف',
      'whatsapp': 'رقم الواتساب',
      'country': 'الدولة',
      'city': 'المدينة',
      'street': 'اسم الشارع',
      'building': 'رقم المبنى',
      'apartment': 'رقم الشقة',
      'floor': 'رقم الدور',
      'continue_payment': 'متابعة للدفع',

      // Validation Messages
      'enter_first_name': 'ادخل الاسم الأول',
      'enter_last_name': 'ادخل الاسم الثاني',
      'enter_email': 'ادخل البريد الإلكتروني',
      'invalid_email': 'البريد الإلكتروني غير صالح',
      'enter_phone': 'ادخل رقم الهاتف',
      'invalid_saudi_phone': 'رقم سعودي غير صالح الرقم يجب أن يبدأ بـ 05',
      'enter_whatsapp': 'ادخل رقم الواتساب',
      'enter_address': 'ادخل العنوان',
      'enter_country': 'ادخل الدولة',
      'enter_city': 'ادخل المدينة',
      'enter_street': 'ادخل اسم الشارع',
      'enter_building': 'ادخل رقم المبنى',
      'enter_apartment': 'ادخل رقم الشقة',
      'enter_floor': 'ادخل رقم الدور',

      // Error Messages
      'payment_error': 'خطأ في بدء الدفع',
      'order_error': 'خطأ في إنشاء الطلب',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]![key] ?? key;
  }

  // Splash
  String get slidingText => translate('sliding_text');

  // Home
  String get banner1 => translate('banner1');
  String get banner11 => translate('banner11');
  String get banner11Button => translate('banner11_button');
  String get banner2 => translate('banner2');
  String get banner22 => translate('banner22');
  String get categories => translate('categories');
  String get newestItems => translate('newest_items');
  String get more => translate('more');
  String get addToCart => translate('add_to_cart');
  String get removeFromCart => translate('remove_from_cart');
  String get readMore => translate('read_more');
  String get readLess => translate('read_less');

  String get moreOption => translate('more_option');
  String get rS => translate('r_s');

  // Category
  String get category1 => translate('category1');
  String get category2 => translate('category2');
  String get category3 => translate('category3');
  String get category4 => translate('category4');
  String get category5 => translate('category5');

  // Drawer
  String get home => translate('home');
  String get help => translate('help');
  String get contactUs => translate('contact_us');
  String get faqs => translate('faqs');
  String get language => translate('language');
  String get darkMode => translate('dark_mode');
  String get lightMode => translate('light_mode');
  String get systemMode => translate('system_mode');
  String get changeTheme => translate('change_theme');
  String get settings => translate('settings');

  // Profile
  String get profile => translate('profile');
  String get pastOrders => translate('past_orders');
  String get privacy => translate('privacy');
  String get refund => translate('refund');
  String get logout => translate('logout');
  String get aboutUs => translate('about_us');
  String get terms => translate('terms');
  String get userName => translate('user_name');

  // Item Details
  String get description => translate('description');
  String get noDescription => translate('no_description');

  // Cart
  String get cart => translate('cart');
  String get mainCart => translate('main_cart');
  String get total => translate('total');
  String get itemTotal => translate('item_total');
  String get discount => translate('discount');
  String get checkout => translate('checkout');
  String get address => translate('address');
  String get noCart => translate('no_cart');

  // Favorite
  String get fav => translate('fav');
  String get noFav => translate('no_fav');
  String get allAdded => translate('all_added');
  String get addAllToCart => translate('add_all_to_cart');

  // Search
  String get searchHere => translate('searchhere');
  String get searchToShow => translate('serchtoshow');
  String get search => translate('search');

  String get noResult => translate('noresult');
  String get result => translate('resut');

  // Store
  String get store => translate('store');
  String get allProduct => translate('all_product');
  String get filter => translate('filter');
  String get sortBy => translate('sort_by');
  String get defaultSorting => translate('default_sorting');
  String get highPrice => translate('high_price');
  String get newestFirst => translate('newest_first');
  String get popularity => translate('popularity');
  String get apply => translate('apply');
  String get onlySale => translate('only_sale');
  String get onStock => translate('on_stock');

  // User Details Form
  String get userInfo => translate('user_info');
  String get firstName => translate('first_name');
  String get lastName => translate('last_name');
  String get email => translate('email');
  String get phone => translate('phone');
  String get whatsapp => translate('whatsapp');
  String get country => translate('country');
  String get city => translate('city');
  String get street => translate('street');
  String get building => translate('building');
  String get apartment => translate('apartment');
  String get floor => translate('floor');
  String get continuePayment => translate('continue_payment');

  // Validation Messages
  String get enterFirstName => translate('enter_first_name');
  String get enterLastName => translate('enter_last_name');
  String get enterEmail => translate('enter_email');
  String get invalidEmail => translate('invalid_email');
  String get enterPhone => translate('enter_phone');
  String get invalidSaudiPhone => translate('invalid_saudi_phone');
  String get enterWhatsapp => translate('enter_whatsapp');
  String get enterAddress => translate('enter_address');
  String get enterCountry => translate('enter_country');
  String get enterCity => translate('enter_city');
  String get enterStreet => translate('enter_street');
  String get enterBuilding => translate('enter_building');
  String get enterApartment => translate('enter_apartment');
  String get enterFloor => translate('enter_floor');

  // Error Messages
  String get paymentError => translate('payment_error');
  String get orderError => translate('order_error');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
