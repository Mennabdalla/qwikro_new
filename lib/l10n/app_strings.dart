import 'package:flutter/material.dart';

import '../models/order.dart';

/// Complete English (LTR) & Arabic (RTL) localization for Qwikro.
class AppStrings {
  const AppStrings(this.isArabic);

  final bool isArabic;

  static AppStrings of(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return AppStrings(code == 'ar');
  }

  String tr(String en, String ar) => isArabic ? ar : en;

  // Navigation & Roles
  String get navHome => tr('Home', 'الرئيسية');
  String get navOrders => tr('Orders', 'الطلبات');
  String get navEarning => tr('Earning', 'الأرباح');
  String get navInsights => tr('Insights', 'التحليلات');
  String get navProfile => tr('Profile', 'الحساب');

  String get personalDriver => tr('Personal Driver', 'سائق شخصي');
  String get businessDriver => tr('Business Driver', 'سائق شركات');

  // Common
  String get orWord => tr('or', 'أو');
  String get cancel => tr('Cancel', 'إلغاء');
  String get save => tr('Save', 'حفظ');
  String get done => tr('Done', 'تم');
  String get egp => tr('EGP', 'ج.م');
  String get km => tr('km', 'كم');
  String get min => tr('min', 'دقيقة');

  // Order Statuses
  String orderStatus(OrderStatus s) => switch (s) {
        OrderStatus.created => tr('Created', 'تم الإنشاء'),
        OrderStatus.assigned => tr('Assigned', 'تم التعيين'),
        OrderStatus.pickedUp => tr('Picked Up', 'تم الاستلام'),
        OrderStatus.outForDelivery => tr('Out for Delivery', 'قيد التوصيل'),
        OrderStatus.delivered => tr('Delivered', 'تم التسليم'),
      };

  // Auth
  String get loginWelcome => tr('Welcome back, Driver', 'مرحباً بعودتك أيها السائق');
  String get loginSubtitle => tr('Sign in to continue your deliveries', 'سجّل الدخول لمتابعة توصيلاتك');
  String get emailOrPhone => tr('Email or Phone', 'البريد الإلكتروني أو الهاتف');
  String get password => tr('Password', 'كلمة المرور');
  String get forgotPassword => tr('Forgot password?', 'نسيت كلمة المرور؟');
  String get signIn => tr('Sign In', 'تسجيل الدخول');
  String get createNewAccount => tr('Create New Account', 'إنشاء حساب جديد');
  String get continueAsPersonal => tr('Continue as Personal Driver', 'المتابعة كسائق شخصي');
  String get continueAsBusiness => tr('Continue as Business Driver', 'المتابعة كسائق شركات');
  String get demoQuickAccess => tr('Demo quick access (skip auth)', 'دخول سريع للتجربة (تخطي التسجيل)');

  String get chooseRole => tr('Choose Your Role', 'اختر نوع الحساب');
  String get chooseRoleSub => tr('Select how you want to drive with Qwikro', 'اختر طريقة عملك مع كويكرو');
  String get personalRoleDesc => tr('Independent deliveries, create your own orders & route plans', 'توصيلات مستقلة، أنشئ طلباتك وخطط مساراتك بنفسك');
  String get businessRoleDesc => tr('Assigned fleet orders from partner stores & dispatchers', 'طلبات أسطول معينة من المتاجر الشريكة والمنسقين');
  String get continueBtn => tr('Continue', 'متابعة');

  String get register => tr('Create Account', 'إنشاء حساب');
  String get registerSub => tr('Join Qwikro as a verified driver', 'انضم إلى كويكرو كسائق معتمد');
  String get fullName => tr('Full Name', 'الاسم الكامل');
  String get phoneNumber => tr('Phone Number', 'رقم الهاتف');
  String get vehicleType => tr('Vehicle Type', 'نوع المركبة');
  String get createAccountBtn => tr('Create Account', 'إنشاء الحساب');
  String get alreadyHaveAccount => tr('Already have an account? Sign In', 'لديك حساب بالفعل؟ سجّل الدخول');

  String get verifyPhone => tr('Verify Phone', 'تأكيد رقم الهاتف');
  String get verifyPhoneSub => tr('Enter the 6-digit code sent to your phone', 'أدخل الرمز المكون من 6 أرقام المرسل لهاتفك');
  String get verifyAndContinue => tr('Verify & Continue', 'تأكيد ومتابعة');
  String get resendCode => tr('Resend Code', 'إعادة إرسال الرمز');

  String get resetPassword => tr('Reset Password', 'إعادة تعيين كلمة المرور');
  String get resetPasswordSub => tr('We will send a recovery code to your phone', 'سنرسل رمز استعادة إلى هاتفك');
  String get sendResetCode => tr('Send Reset Code', 'إرسال رمز الاستعادة');

  // Home
  String get homeDashboard => tr('Home Dashboard', 'لوحة التحكم');
  String get driverOnline => tr('Driver Online', 'السائق متصل');
  String get driverOffline => tr('Driver Offline', 'السائق غير متصل');
  String get onlineSub => tr('Ready for new delivery orders', 'جاهز لاستقبال طلبات توصيل جديدة');
  String get offlineSub => tr('Go online to accept new trips', 'اتصل بالإنترنت لقبول رحلات جديدة');
  String get activeTrip => tr('ACTIVE TRIP', 'رحلة نشطة');
  String get openLiveTrip => tr('Open Live Trip', 'فتح الرحلة المباشرة');
  String get todaySummary => tr("TODAY'S SUMMARY", 'ملخص اليوم');
  String get todayOrders => tr("Today's Orders", 'طلبات اليوم');
  String get completed => tr('Completed', 'مكتملة');
  String get earnings => tr('Earnings', 'الأرباح');
  String get activeOrders => tr('ACTIVE ORDERS', 'الطلبات النشطة');
  String get viewAll => tr('View All', 'عرض الكل');
  String get quickActions => tr('QUICK ACTIONS', 'إجراءات سريعة');
  String get newOrder => tr('New Order', 'طلب جديد');
  String get routePlan => tr('Route Plan', 'خطة المسار');
  String get offlineSync => tr('Offline Sync', 'المزامنة');

  // Orders
  String get ordersTitle => tr('Orders', 'الطلبات');
  String get filterAll => tr('All', 'الكل');
  String get filterAssigned => tr('Assigned', 'معين');
  String get filterInProgress => tr('In Progress', 'قيد التنفيذ');
  String get filterDelivered => tr('Delivered', 'تم التسليم');
  String get noOrdersFound => tr('No orders in this filter', 'لا توجد طلبات في هذا التصنيف');

  String get createOrderTitle => tr('Create Order', 'إنشاء طلب');
  String get customerName => tr('Customer Name', 'اسم العميل');
  String get customerPhone => tr('Customer Phone', 'هاتف العميل');
  String get pickupAddress => tr('Pickup Address', 'عنوان الاستلام');
  String get dropoffAddress => tr('Dropoff Address', 'عنوان التسليم');
  String get codAmount => tr('COD Amount (EGP)', 'مبلغ التحصيل (ج.م)');
  String get orderNotes => tr('Delivery Notes', 'ملاحظات التوصيل');
  String get pickOnMap => tr('Pick on Map', 'تحديد على الخريطة');
  String get createOrderBtn => tr('Create Order', 'إنشاء الطلب');

  String get orderDetailsTitle => tr('Order Details', 'تفاصيل الطلب');
  String get orderNotFound => tr('Order not found', 'الطلب غير موجود');
  String get customerInfo => tr('CUSTOMER & ROUTE', 'العميل والمسار');
  String get customer => tr('Customer', 'العميل');
  String get phone => tr('Phone', 'الهاتف');
  String get pickup => tr('Pickup', 'الاستلام');
  String get dropoff => tr('Dropoff', 'التسليم');
  String get payment => tr('PAYMENT', 'الدفع');
  String get collectOnDelivery => tr('Collect on Delivery', 'التحصيل عند التسليم');
  String get deliveryFee => tr('Delivery Fee', 'رسوم التوصيل');
  String get startTrip => tr('Start Trip', 'بدء الرحلة');
  String get markPickedUp => tr('Mark Picked Up', 'تأكيد الاستلام');
  String get confirmDelivery => tr('Confirm Delivery', 'تأكيد التسليم');

  String get pickLocationTitle => tr('Pick Location', 'تحديد الموقع');
  String get selectedLocation => tr('SELECTED LOCATION', 'الموقع المحدد');
  String get confirmLocation => tr('Confirm Location', 'تأكيد الموقع');

  // Trip
  String get routePlanTitle => tr('Route Plan', 'خطة المسار');
  String get optimizeRoute => tr('Optimize Route', 'تحسين المسار');
  String get startNavigation => tr('Start Navigation', 'بدء الملاحة');
  String get liveTripTitle => tr('Live Trip', 'الرحلة المباشرة');
  String get currentStop => tr('CURRENT STOP', 'المحطة الحالية');
  String get navigate => tr('Navigate', 'ملاحة');
  String get callCustomer => tr('Call Customer', 'اتصال بالعميل');
  String get arriveAndConfirm => tr('Arrive & Confirm Delivery', 'الوصول وتأكيد التسليم');
  String get confirmDeliveryTitle => tr('Confirm Delivery', 'تأكيد التسليم');
  String get paymentMethod => tr('PAYMENT METHOD', 'طريقة الدفع');
  String get cash => tr('Cash', 'نقداً');
  String get card => tr('Card', 'بطاقة');
  String get proofOfDelivery => tr('PROOF OF DELIVERY', 'إثبات التسليم');
  String get takePhoto => tr('Capture Delivery Photo', 'التقاط صورة التسليم');
  String get completeDelivery => tr('Complete Delivery', 'إتمام التسليم');
  String get deliveryConfirmed => tr('Delivery Confirmed!', 'تم تأكيد التسليم!');
  String get backToHome => tr('Back to Home', 'العودة للرئيسية');

  // Earnings & Finance
  String get earningsTitle => tr('Earnings', 'الأرباح');
  String get todayEarnings => tr("TODAY'S EARNINGS", 'أرباح اليوم');
  String get weeklyEarnings => tr('WEEKLY BREAKDOWN', 'ملخص الأسبوع');
  String get netPayout => tr('Net Payout', 'صافي المستحق');
  String get tripsCompleted => tr('Trips Completed', 'الرحلات المكتملة');
  String get avgPerTrip => tr('Avg / Trip', 'المتوسط / رحلة');
  String get openWallet => tr('Open Wallet', 'فتح المحفظة');
  String get viewLedger => tr('View Ledger', 'عرض السجل');

  String get walletTitle => tr('Subscription Wallet', 'محفظة الاشتراك');
  String get availableBalance => tr('AVAILABLE BALANCE', 'الرصيد المتاح');
  String get topUpWallet => tr('Top Up Wallet', 'شحن المحفظة');
  String get withdraw => tr('Withdraw', 'سحب الرصيد');
  String get recentTransactions => tr('RECENT TRANSACTIONS', 'أحدث المعاملات');

  String get ledgerTitle => tr('Collections Ledger', 'سجل التحصيلات');
  String get totalCollected => tr('Total Collected', 'إجمالي المحصّل');
  String get pendingSettlement => tr('Pending Settlement', 'بانتظار التسوية');

  String get transactionDetailsTitle => tr('Transaction Details', 'تفاصيل المعاملة');
  String get transactionNotFound => tr('Transaction not found', 'المعاملة غير موجودة');
  String get amount => tr('Amount', 'المبلغ');
  String get date => tr('Date', 'التاريخ');
  String get status => tr('Status', 'الحالة');
  String get reference => tr('Reference', 'المرجع');

  String get subscriptionTitle => tr('Subscription & Plan', 'الاشتراك والخطة');
  String get currentPlan => tr('CURRENT PLAN', 'الخطة الحالية');
  String get proDriverPlan => tr('Pro Driver Plan', 'خطة السائق المحترف');
  String get activeStatus => tr('Active', 'نشط');
  String get zeroCommission => tr('0% commission on personal orders', 'عمولة 0% على الطلبات الشخصية');
  String get renewPlan => tr('Renew Plan', 'تجديد الخطة');

  String get offlineSyncTitle => tr('Offline Sync', 'المزامنة دون اتصال');
  String get queuedUpdates => tr('QUEUED UPDATES', 'التحديثات المعلقة');
  String get syncNow => tr('Sync Now', 'مزامنة الآن');
  String get allSynced => tr('All records synced!', 'تمت مزامنة جميع السجلات!');

  // Insights
  String get analyticsTitle => tr('Analytics & Insights', 'التحليلات والرؤى');
  String get performanceScore => tr('PERFORMANCE SCORE', 'مؤشر الأداء');
  String get onTimeRate => tr('On-Time Rate', 'نسبة الالتزام بالوقت');
  String get acceptanceRate => tr('Acceptance Rate', 'نسبة القبول');
  String get customerRating => tr('Customer Rating', 'تقييم العملاء');

  String get notificationsTitle => tr('Notifications', 'الإشعارات');
  String get markAllRead => tr('Mark all read', 'تحديد الكل كمقروء');

  String get safetyCheckTitle => tr('Safety Check', 'فحص السلامة');
  String get safetyCheckSub => tr('Confirm your vehicle & gear before starting', 'تأكد من جاهزية مركبتك ومعداتك قبل البدء');
  String get startShift => tr('Start Shift', 'بدء الوردية');
  String get safetyAlertTitle => tr('Safety Alert', 'تنبيه السلامة');
  String get sosEmergency => tr('SOS Emergency', 'طوارئ SOS');
  String get shareLiveLocation => tr('Share Live Location', 'مشاركة الموقع المباشر');

  // Profile & Settings
  String get profileTitle => tr('Account & Profile', 'الحساب والملف الشخصي');
  String get personalProfile => tr('Personal Profile', 'الملف الشخصي');
  String get subscriptionAndPlan => tr('Subscription & Plan', 'الاشتراك والخطة');
  String get subscriptionWallet => tr('Subscription Wallet', 'محفظة الاشتراك');
  String get collectionsLedger => tr('Collections Ledger', 'سجل التحصيلات');
  String get earningsAndAnalytics => tr('Earnings & Analytics', 'الأرباح والتحليلات');
  String get settingsAndLanguage => tr('Settings & Language', 'الإعدادات واللغة');
  String get helpAndSupport => tr('Help & Support', 'المساعدة والدعم');
  String get signOut => tr('Sign Out', 'تسجيل الخروج');

  String get personalProfileTitle => tr('Personal Profile', 'الملف الشخصي');
  String get driverDetails => tr('DRIVER DETAILS', 'بيانات السائق');
  String get vehicleDetails => tr('VEHICLE DETAILS', 'بيانات المركبة');
  String get licenseNumber => tr('License Number', 'رقم الرخصة');
  String get plateNumber => tr('Plate Number', 'رقم اللوحة');
  String get saveChanges => tr('Save Changes', 'حفظ التغييرات');

  String get settingsTitle => tr('Settings', 'الإعدادات');
  String get languageLabel => tr('Language', 'اللغة');
  String get english => 'English';
  String get arabic => 'العربية';
  String get themeLabel => tr('Theme', 'المظهر');
  String get lightMode => tr('Light', 'فاتح');
  String get darkMode => tr('Dark', 'داكن');
  String get notificationPrefs => tr('Notification Preferences', 'تفضيلات الإشعارات');
  String get privacyGps => tr('Privacy & GPS', 'الخصوصية والموقع');
  String get security => tr('Security', 'الأمان');
  String get settingsApplyImmediately => tr('Language and theme apply immediately.', 'يتم تطبيق اللغة والمظهر فوراً.');
  String get orderAssignmentAlerts => tr('Order Assignment & Status Alerts', 'تنبيهات تعيين الطلبات وحالتها');
  String get routeTripReminders => tr('Route & Trip Stop Reminders', 'تذكيرات المسار ومحطات الرحلة');
  String get savePreferences => tr('Save Preferences', 'حفظ التفضيلات');

  String get helpSupportTitle => tr('Help & Support', 'المساعدة والدعم');
  String get supportTickets => tr('Support Tickets', 'تذاكر الدعم');
  String get contactSupport => tr('Contact Support', 'التواصل مع الدعم');
  String get faq => tr('FREQUENTLY ASKED QUESTIONS', 'الأسئلة الشائعة');
  String get supportTicketsTitle => tr('Support Tickets', 'تذاكر الدعم');
  String get openNewTicket => tr('Open New Ticket', 'فتح تذكرة جديدة');
}

extension AppStringsX on BuildContext {
  AppStrings get s => AppStrings.of(this);
}
