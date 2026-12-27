import 'package:flutter/material.dart';

import '../models/portfolio_models.dart';

class PortfolioRepository {
  static const String email = 'mohamed.adel.abdel.elaty@gmail.com';
  static const String phoneDisplay = '+20 102 418 2087 • @mohamedadel8887';
  static const String whatsappUsername = '@mohamedadel8887';
  static const String whatsappUrl = 'https://wa.me/mohamedadel8887?s=t';
  static const String githubUrl = 'https://github.com/mohamedadel289';
  static const String githubReposUrl =
      'https://github.com/mohamedadel289?tab=repositories';
  static const String linkedinUrl =
      'https://www.linkedin.com/in/mohamed-adel-abdel-elaty/';
  static const String certificateDriveUrl =
      'https://drive.google.com/file/d/1k5uJhlI7RhlvEB4rEThe0PipKdodOw1c/view?usp=sharing';
  static const String cvRelativeUrl = 'docs/Mohamed_Adel_Abdelelaty_CV.pdf';

  static const List<ProjectModel> featuredProjects = [
    ProjectModel(
      id: 'shopora',
      categories: ['bloc', 'rest'],
      period: '12/2026',
      repoUrl: 'https://github.com/mohamedadel289/ecommerce-app',
      badge: LocalizedText(
        en: 'Clean Layered • DI & JWT Auth',
        ar: 'معمارية طبقية • DI & JWT Auth',
      ),
      title: LocalizedText(
        en: 'Shopora – Modern E-Commerce App',
        ar: 'Shopora – تطبيق متجر إلكتروني متكامل',
      ),
      summary: LocalizedText(
        en: 'Responsive cross-platform e-commerce application engineered with a clean feature-first layered architecture, Cubit state management, compile-time Dependency Injection (get_it / injectable), functional error handling (dartz Either), and live JWT REST API authentication.',
        ar: 'تطبيق تجارة إلكترونية متجاوب مبني بمعمارية Feature-First Layered نظيفة، وإدارة حالة عبر Bloc / Cubit، وحقن الاعتماديات (get_it / injectable)، ومعالجة الأخطاء عبر dartz Either مع ربط التسجيل وتسجيل الدخول بـ JWT REST API.',
      ),
      highlights: [
        LocalizedText(
          en: 'Integrated live JWT registration & sign-in flows against shopora.studio REST APIs using Dio and persistent local token storage via SharedPreferences.',
          ar: 'ربط إنشاء الحساب وتسجيل الدخول الفعلي بواجهات JWT REST API عبر مكتبة Dio مع حفظ التوكن محلياً باستخدام SharedPreferences.',
        ),
        LocalizedText(
          en: 'Architected decoupled Remote & Local Data Sources with automated Dependency Injection (get_it & injectable) and functional Either<Failure, T> error handling (dartz).',
          ar: 'فصل مصادر البيانات المحلية والسحابية مع حقن الاعتماديات التلقائي (get_it & injectable) ومعالجة الأخطاء الوظيفية عبر dartz Either.',
        ),
        LocalizedText(
          en: 'Built promotional banner carousels, multi-level category & subcategory exploration, shopping cart counter & checkout summary, wishlist, and editable user profile.',
          ar: 'تطوير عروض دعائية متحركة، تصفح متعدد المستويات للأقسام والفئات الفرعية، سلة مشتريات بحساب فوري للإجمالي، المفضلة، والملف الشخصي.',
        ),
        LocalizedText(
          en: 'Designed a cohesive custom vector Shopora brand identity with SVG assets, adaptive launcher icons, Poppins typography, and responsive layouts (flutter_screenutil).',
          ar: 'تصميم هوية Shopora البصرية بشعارات SVG مخصصة وأيقونات متكيفة وخطوط Poppins وواجهات متجاوبة لجميع الشاشات عبر flutter_screenutil.',
        ),
      ],
      tags: [
        'Flutter',
        'Dart',
        'Bloc / Cubit',
        'get_it & injectable',
        'dartz (Either)',
        'Dio REST API',
        'JWT Auth',
        'SharedPreferences',
        'ScreenUtil',
      ],
      screens: [
        AppScreenItem(
          label: LocalizedText(en: 'Home', ar: 'الرئيسية'),
          assetPath: 'assets/projects/shopora/home.png',
          statusBarColor: Color(0xFFFFFFFF),
          bottomBarColor: Color(0xFF4F46E5),
          darkStatusIcons: true,
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Categories', ar: 'الأقسام'),
          assetPath: 'assets/projects/shopora/categories.png',
          statusBarColor: Color(0xFFFFFFFF),
          bottomBarColor: Color(0xFF4F46E5),
          darkStatusIcons: true,
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Cart', ar: 'السلة'),
          assetPath: 'assets/projects/shopora/cart.png',
          statusBarColor: Color(0xFFFFFFFF),
          bottomBarColor: Color(0xFFFFFFFF),
          darkStatusIcons: true,
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Profile', ar: 'حسابي'),
          assetPath: 'assets/projects/shopora/profile.png',
          statusBarColor: Color(0xFFFFFFFF),
          bottomBarColor: Color(0xFF4F46E5),
          darkStatusIcons: true,
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Login', ar: 'تسجيل الدخول'),
          assetPath: 'assets/projects/shopora/login.png',
          statusBarColor: Color(0xFF4F46E5),
          bottomBarColor: Color(0xFF4F46E5),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Register', ar: 'إنشاء حساب'),
          assetPath: 'assets/projects/shopora/register.png',
          statusBarColor: Color(0xFF4F46E5),
          bottomBarColor: Color(0xFF4F46E5),
        ),
      ],
    ),
    ProjectModel(
      id: 'evently',
      categories: ['firebase'],
      period: '08/2026 – 11/2026',
      repoUrl: 'https://github.com/mohamedadel289/evently-event-planner',
      badge: LocalizedText(
        en: 'Full-Stack Cloud App',
        ar: 'تطبيق سحابي متكامل',
      ),
      title: LocalizedText(
        en: 'Evently – Event Discovery & Planner',
        ar: 'Evently – تطبيق استكشاف وتنظيم الفعاليات',
      ),
      summary: LocalizedText(
        en: 'Cross-platform event discovery and planning app featuring categorized browsing, real-time search, favorites, owner-protected Firestore CRUD, and full Arabic/English localization.',
        ar: 'تطبيق متكامل لاستكشاف وتنظيم الفعاليات يدعم التصنيفات، البحث الفوري، المفضلة، وإدارة الفعاليات عبر Cloud Firestore مع دعم كامل للغتين العربية والإنجليزية.',
      ),
      highlights: [
        LocalizedText(
          en: 'Implemented secure Email/Password & Google Sign-In authentication using Firebase Authentication.',
          ar: 'بناء تسجيل دخول آمن بالبريد الإلكتروني وحساب Google باستخدام Firebase Authentication.',
        ),
        LocalizedText(
          en: 'Built full event CRUD (create, edit, delete) on Cloud Firestore with security rules restricting edits to event owners.',
          ar: 'إدارة كاملة للفعاليات (إنشاء، تعديل، حذف) على Cloud Firestore مع قواعد أمان تمنع التعديل إلا لصاحب الفعالية.',
        ),
        LocalizedText(
          en: 'Delivered categorized browsing, real-time search, and persistent user favorites.',
          ar: 'دعم تصفح التصنيفات والبحث اللحظي وقائمة المفضلة لكل مستخدم.',
        ),
        LocalizedText(
          en: 'Engineered full Arabic/English localization (l10n / intl) alongside persistent Light & Dark themes with Provider.',
          ar: 'دعم كامل للغتين العربية والإنجليزية (l10n) مع الوضع الليلي والنهاري عبر Provider.',
        ),
      ],
      tags: [
        'Flutter',
        'Dart',
        'Firebase Auth',
        'Google Sign-In',
        'Cloud Firestore',
        'Security Rules',
        'Provider',
        'l10n (AR/EN)',
      ],
      screens: [
        AppScreenItem(
          label: LocalizedText(en: 'Home (Light)', ar: 'الرئيسية (فاتح)'),
          assetPath: 'assets/projects/evently/home_light.png',
          statusBarColor: Color(0xFFF4F7FF),
          bottomBarColor: Color(0xFFFFFFFF),
          darkStatusIcons: true,
        ),
        AppScreenItem(
          label: LocalizedText(
            en: 'Home (Dark / AR)',
            ar: 'الرئيسية (داكن / عربي)',
          ),
          assetPath: 'assets/projects/evently/home_dark_ar.png',
          statusBarColor: Color(0xFF000F30),
          bottomBarColor: Color(0xFF000F30),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Create Event', ar: 'إنشاء فعالية'),
          assetPath: 'assets/projects/evently/create_event.png',
          statusBarColor: Color(0xFF001440),
          bottomBarColor: Color(0xFF000F30),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Login', ar: 'تسجيل الدخول'),
          assetPath: 'assets/projects/evently/login.png',
          statusBarColor: Color(0xFFF4F7FF),
          bottomBarColor: Color(0xFFF4F7FF),
          darkStatusIcons: true,
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Personalize', ar: 'التخصيص'),
          assetPath: 'assets/projects/evently/onboarding.png',
          statusBarColor: Color(0xFFF4F7FF),
          bottomBarColor: Color(0xFFF4F7FF),
          darkStatusIcons: true,
        ),
      ],
    ),
    ProjectModel(
      id: 'news',
      categories: ['bloc', 'rest'],
      period: '11/2026 – 12/2026',
      repoUrl: 'https://github.com/mohamedadel289/news-reader-app',
      badge: LocalizedText(
        en: 'MVVM & Clean Data Layer',
        ar: 'معمارية MVVM نظيفة',
      ),
      title: LocalizedText(
        en: 'News Reader App',
        ar: 'News Reader – تطبيق قراءة الأخبار العالمية',
      ),
      summary: LocalizedText(
        en: 'Modern news reader engineered with MVVM and an abstract Data-Source pattern that decouples REST API implementations from reactive Cubit/Provider presentation states.',
        ar: 'تطبيق إخباري مبني بمعمارية MVVM ونمط Abstract Data-Source لفصل طبقة البيانات وواجهات REST API عن واجهة المستخدم.',
      ),
      highlights: [
        LocalizedText(
          en: 'Structured the data layer with an abstract Repository & Data-Source pattern decoupling REST API logic from UI widgets.',
          ar: 'تصميم طبقة البيانات بنمط Repository & Data-Source لفصل استدعاءات الشبكة عن الواجهة.',
        ),
        LocalizedText(
          en: 'Applied MVVM with Cubit (flutter_bloc) and Provider to manage news states, AR/EN localization, and Light/Dark themes.',
          ar: 'استخدام MVVM مع Cubit (flutter_bloc) و Provider لإدارة الحالات والترجمة والثيمات.',
        ),
        LocalizedText(
          en: 'Enabled browsing across 7 curated categories, dynamic scrollable news-source tabs, and real-time article search.',
          ar: 'تصفح 7 أقسام إخبارية مع فلترة المصادر اللحظية والبحث الفوري في المقالات.',
        ),
        LocalizedText(
          en: 'Integrated article preview sheets, in-app WebView browsing, URL Launcher, and Android 12+ native splash branding.',
          ar: 'دمج معاينة الخبر وتصفحه داخل التطبيق عبر WebView مع شاشة بداية متوافقة مع Android 12+.',
        ),
      ],
      tags: [
        'Flutter',
        'Dart',
        'Bloc / Cubit',
        'Provider',
        'MVVM',
        'Data-Source Pattern',
        'REST API',
        'WebView',
        'l10n',
      ],
      screens: [
        AppScreenItem(
          label: LocalizedText(en: 'News Feed', ar: 'الأخبار'),
          assetPath: 'assets/projects/news/news_feed.png',
          statusBarColor: Color(0xFF171717),
          bottomBarColor: Color(0xFF171717),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Categories', ar: 'الأقسام'),
          assetPath: 'assets/projects/news/categories.png',
          statusBarColor: Color(0xFF171717),
          bottomBarColor: Color(0xFF171717),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Article Preview', ar: 'معاينة المقال'),
          assetPath: 'assets/projects/news/article_preview.png',
          statusBarColor: Color(0xFF101010),
          bottomBarColor: Color(0xFF101010),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Drawer', ar: 'القائمة'),
          assetPath: 'assets/projects/news/drawer.png',
          statusBarColor: Color(0xFF171717),
          bottomBarColor: Color(0xFF171717),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Splash', ar: 'البداية'),
          assetPath: 'assets/projects/news/splash.png',
          statusBarColor: Color(0xFF171717),
          bottomBarColor: Color(0xFF171717),
        ),
      ],
    ),
    ProjectModel(
      id: 'movies',
      categories: ['bloc', 'firebase', 'rest'],
      period: '09/2026',
      repoUrl: 'https://github.com/mohamedadel289/movies-catalog-app',
      badge: LocalizedText(
        en: 'Team Project • Git PR Workflow',
        ar: 'مشروع جماعي • Git Workflow',
      ),
      title: LocalizedText(
        en: 'Movies Catalog App (Team Project)',
        ar: 'Movies Catalog – تطبيق تصفح الأفلام (عمل جماعي)',
      ),
      summary: LocalizedText(
        en: 'Collaborative cross-platform movie discovery app built in a team using Git feature branches, combining Dio REST API movie feeds with Firebase Auth and Cloud Firestore watchlists.',
        ar: 'تطبيق استكشاف أفلام تم تطويره ضمن فريق عمل باستخدام Git Feature-Branch Workflow مع ربط Dio REST APIs و Firebase Auth وقوائم المشاهدة عبر Firestore.',
      ),
      highlights: [
        LocalizedText(
          en: 'Collaborated in a team using a structured Git feature-branch & pull-request workflow to ship modular UI features.',
          ar: 'العمل ضمن فريق باستخدام فروع Git منظمة (Feature Branches & PRs) لبناء واجهات متجاوبة.',
        ),
        LocalizedText(
          en: 'Implemented Email/Password & Password Reset authentication flows backed by Firebase Authentication.',
          ar: 'تطوير نظام التسجيل واستعادة كلمة المرور عبر Firebase Authentication.',
        ),
        LocalizedText(
          en: 'Configured persistent user profile collections, avatar selection, and Cloud Firestore watchlist storage.',
          ar: 'بناء ملف المستخدم الشخصي وقائمة المشاهدة المحفوظة سحابياً عبر Cloud Firestore.',
        ),
        LocalizedText(
          en: 'Integrated REST APIs with Dio to fetch, deserialize, and display movie categories, ratings, search results, and details.',
          ar: 'استخدام مكتبة Dio لجلب وعرض تصنيفات الأفلام والتقييمات والبحث والتفاصيل من REST APIs.',
        ),
      ],
      tags: [
        'Flutter',
        'Dart',
        'Bloc / Cubit',
        'Provider',
        'Dio',
        'REST API',
        'Firebase Auth',
        'Cloud Firestore',
        'Git Team Flow',
      ],
      screens: [
        AppScreenItem(
          label: LocalizedText(en: 'Discover', ar: 'استكشاف'),
          assetPath: 'assets/projects/movies/onboarding_1.png',
          statusBarColor: Color(0xFF090D16),
          bottomBarColor: Color(0xFF080B14),
          imageFit: BoxFit.cover,
          overlay: ScreenOverlayInfo(
            badge: 'Movies Catalog',
            title: LocalizedText(
              en: 'Find Your Next Favorite Movie',
              ar: 'اكتشف فيلمك المفضل القادم',
            ),
            description: LocalizedText(
              en: 'Browse trending categories, ratings & details via Dio REST APIs.',
              ar: 'تصفح أحدث الأفلام والتقييمات والتفاصيل عبر Dio REST APIs.',
            ),
            cta: LocalizedText(en: 'Explore Now', ar: 'استكشف الآن'),
          ),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Watchlist', ar: 'قائمة المشاهدة'),
          assetPath: 'assets/projects/movies/onboarding_2.png',
          statusBarColor: Color(0xFF092A38),
          bottomBarColor: Color(0xFF080B14),
          imageFit: BoxFit.cover,
          overlay: ScreenOverlayInfo(
            badge: 'IMDb ★ 8.4 • Action',
            title: LocalizedText(
              en: 'Rich Details & Cloud Watchlist',
              ar: 'تفاصيل كاملة وقائمة مشاهدة سحابية',
            ),
            description: LocalizedText(
              en: 'Save movies directly to your personal Firestore Watchlist & Profile.',
              ar: 'احفظ الأفلام في قائمتك الشخصية عبر Cloud Firestore.',
            ),
            cta: LocalizedText(en: '+ Add to Watchlist', ar: '+ أضف لقائمتي'),
          ),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Genres', ar: 'التصنيفات'),
          assetPath: 'assets/projects/movies/onboarding_3.png',
          statusBarColor: Color(0xFF2B0D09),
          bottomBarColor: Color(0xFF080B14),
          imageFit: BoxFit.cover,
          overlay: ScreenOverlayInfo(
            badge: 'Search & Filter',
            title: LocalizedText(
              en: 'Instant Search Across Genres',
              ar: 'بحث فوري في كافة التصنيفات',
            ),
            description: LocalizedText(
              en: 'Reactive Bloc/Cubit & Provider state management with smooth UI.',
              ar: 'إدارة حالة تفاعلية سريعة عبر Bloc/Cubit و Provider.',
            ),
            cta: LocalizedText(en: 'Browse Genres', ar: 'تصفح الأقسام'),
          ),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Profile & Auth', ar: 'الحساب'),
          assetPath: 'assets/projects/movies/onboarding_4.png',
          statusBarColor: Color(0xFF2B1810),
          bottomBarColor: Color(0xFF080B14),
          imageFit: BoxFit.cover,
          overlay: ScreenOverlayInfo(
            badge: 'Firebase Auth',
            title: LocalizedText(
              en: 'Secure Auth & Custom Avatars',
              ar: 'تسجيل آمن وملف شخصي مخصص',
            ),
            description: LocalizedText(
              en: 'Email/Password login, password reset & synced cloud history.',
              ar: 'تسجيل دخول واستعادة كلمة المرور ومزامنة السجل.',
            ),
            cta: LocalizedText(en: 'Get Started', ar: 'ابدأ الآن'),
          ),
        ),
      ],
    ),
    ProjectModel(
      id: 'islami',
      categories: ['rest', 'media'],
      period: '07/2026 – 11/2026',
      repoUrl: 'https://github.com/mohamedadel289/islami-quran-app',
      badge: LocalizedText(
        en: 'Location & Background Audio',
        ar: 'مواقيت الصلاة وبث صوتي بالخلفية',
      ),
      title: LocalizedText(
        en: 'Islami – Quran & Companion App',
        ar: 'Islami – تطبيق القرآن الكريم والرفيق الإسلامي',
      ),
      summary: LocalizedText(
        en: 'Arabic-first Islamic companion app combining Quran & Hadith reading, GPS-based prayer times with fallback handling, digital Sebha, and live background Quran radio streaming.',
        ar: 'تطبيق إسلامي متكامل لقراءة القرآن الكريم والأحاديث، مواقيت الصلاة حسب الموقع الجغرافي، السبحة الإلكترونية، وإذاعة القرآن الكريم بالخلفية.',
      ),
      highlights: [
        LocalizedText(
          en: 'Developed an Arabic-first dark-gold UI for reading Quran & Hadith alongside daily Azkar and an interactive Sebha.',
          ar: 'تصميم واجهة عربية أنيقة بالثيم الداكن والذهبي لقراءة القرآن والأحاديث والأذكار والسبحة.',
        ),
        LocalizedText(
          en: 'Built location-based prayer times via Geolocator with automatic fallback city handling and SharedPreferences persistence.',
          ar: 'حساب مواقيت الصلاة حسب الموقع عبر Geolocator مع معالجة تلقائية للمدينة البديلة وحفظ آخر قراءة.',
        ),
        LocalizedText(
          en: 'Integrated REST APIs for Hadith details and live Quran radio recitations with background playback (just_audio_background).',
          ar: 'دمج REST APIs وإذاعة القرآن الكريم مع تشغيل الصوت في الخلفية عبر just_audio_background.',
        ),
        LocalizedText(
          en: 'Organized codebase in a modular feature-first structure (data / models / presentation) with shared core theming.',
          ar: 'تنظيم الكود بمعمارية Feature-First مقسمة إلى data و models و presentation.',
        ),
      ],
      tags: [
        'Flutter',
        'Dart',
        'Feature-First',
        'REST API',
        'Geolocator',
        'just_audio_background',
        'SharedPreferences',
      ],
      screens: [
        AppScreenItem(
          label: LocalizedText(en: 'Quran Reader', ar: 'القرآن الكريم'),
          assetPath: 'assets/projects/islami/quran_tab.png',
          statusBarColor: Color(0xFF1F1B16),
          bottomBarColor: Color(0xFFB7935F),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Hadith Tab', ar: 'الأحاديث'),
          assetPath: 'assets/projects/islami/hadith_tab.png',
          statusBarColor: Color(0xFF221E19),
          bottomBarColor: Color(0xFFB7935F),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Digital Sebha', ar: 'السبحة'),
          assetPath: 'assets/projects/islami/sebha_tab.png',
          statusBarColor: Color(0xFF211D17),
          bottomBarColor: Color(0xFFB7935F),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Onboarding', ar: 'الترحيب'),
          assetPath: 'assets/projects/islami/onboarding.png',
          statusBarColor: Color(0xFF202020),
          bottomBarColor: Color(0xFF202020),
        ),
      ],
    ),
    ProjectModel(
      id: 'spaace',
      categories: ['media'],
      period: '07/2026',
      repoUrl: 'https://github.com/mohamedadel289/spaace-solar-system',
      badge: LocalizedText(
        en: 'Interactive 3D .glb Models',
        ar: 'نماذج كواكب ثلاثية الأبعاد 3D',
      ),
      title: LocalizedText(
        en: 'Spaace – 3D Solar System Explorer',
        ar: 'Spaace – مستكشف المجموعة الشمسية ثلاثي الأبعاد',
      ),
      summary: LocalizedText(
        en: 'Immersive solar-system educational app with infinite planet carousel navigation, scientific metrics, and interactive 3D .glb planet rendering right inside Flutter.',
        ar: 'تطبيق تفاعلي لاستكشاف كواكب المجموعة الشمسية مع عرض نماذج ثلاثية الأبعاد (.glb) قابلة للتدوير ومعلومات علمية مفصلة لكل كوكب.',
      ),
      highlights: [
        LocalizedText(
          en: 'Built an interactive solar-system explorer with smooth swipe/arrow infinite carousel navigation using LoopPageView.',
          ar: 'تنقل سلس بين الكواكب بالسحب والأزرار عبر LoopPageView.',
        ),
        LocalizedText(
          en: 'Rendered real-time interactive 3D planet (.glb) models using Flutter 3D Controller alongside scientific metrics & facts.',
          ar: 'عرض مجسمات ثلاثية الأبعاد حقيقية للكواكب (.glb) قابلة للتفاعل عبر Flutter 3D Controller.',
        ),
        LocalizedText(
          en: 'Crafted a responsive deep-space dark interface with smooth transitions and custom native splash configuration.',
          ar: 'تصميم واجهة فضائية داكنة متجاوبة مع انتقالات ناعمة وشاشة بداية مخصصة.',
        ),
      ],
      tags: [
        'Flutter',
        'Dart',
        'Flutter 3D Controller',
        '3D .glb Assets',
        'LoopPageView',
        'Custom Dark UI',
      ],
      screens: [
        AppScreenItem(
          label: LocalizedText(en: 'Explore Earth', ar: 'كوكب الأرض'),
          assetPath: 'assets/projects/spaace/explore_earth.png',
          statusBarColor: Color(0xFF070A0C),
          bottomBarColor: Color(0xFF0E0E0E),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Explore Mars', ar: 'كوكب المريخ'),
          assetPath: 'assets/projects/spaace/explore_mars.png',
          statusBarColor: Color(0xFF070A0C),
          bottomBarColor: Color(0xFF0E0E0E),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Explore Saturn', ar: 'كوكب زحل'),
          assetPath: 'assets/projects/spaace/explore_saturn.png',
          statusBarColor: Color(0xFF070A0C),
          bottomBarColor: Color(0xFF0E0E0E),
        ),
        AppScreenItem(
          label: LocalizedText(en: 'Launch Home', ar: 'الرئيسية'),
          assetPath: 'assets/projects/spaace/home.png',
          statusBarColor: Color(0xFF0E0E0E),
          bottomBarColor: Color(0xFF0E0E0E),
        ),
      ],
    ),
  ];

  static const List<MiniAppModel> miniApps = [
    MiniAppModel(
      title: 'Tic Tac Toe Game',
      repoUrl: 'https://github.com/mohamedadel289/Tic_Tak_Tok-Game',
      emoji: '🎮',
      description: LocalizedText(
        en: 'Two-player Flutter game featuring reactive win detection, score tracking, and round feedback.',
        ar: 'لعبة X-O للاعبين بواجهة تفاعلية وحساب فوري للفوز والنتائج.',
      ),
    ),
    MiniAppModel(
      title: 'Clean Calculator App',
      repoUrl: 'https://github.com/mohamedadel289/calculator',
      emoji: '🧮',
      description: LocalizedText(
        en: 'Responsive Flutter calculator with clean expression handling and adaptive button layout.',
        ar: 'تطبيق آلة حاسبة بتصميم متجاوب ومعالجة نظيفة للعمليات الحسابية.',
      ),
    ),
  ];

  static const List<SkillCategoryModel> skillCategories = [
    SkillCategoryModel(
      emoji: '📱',
      title: LocalizedText(
        en: 'Mobile & UI Development',
        ar: 'تطوير الموبايل والواجهات',
      ),
      skills: [
        'Flutter (Mobile & Web)',
        'Dart',
        'Responsive UI Design',
        'Material Design 3',
        'Dark / Light Theming',
        'Localization (l10n / intl)',
        'SVG & Android 12+ Native Splash',
      ],
    ),
    SkillCategoryModel(
      emoji: '🧩',
      title: LocalizedText(
        en: 'Architecture & State Management',
        ar: 'المعمارية وإدارة الحالة',
      ),
      skills: [
        'Bloc / Cubit (flutter_bloc)',
        'Provider',
        'Dependency Injection (get_it / injectable)',
        'Functional Error Handling (dartz)',
        'MVVM & Layered Architecture',
        'Repository Pattern',
        'Abstract Data-Source',
        'Feature-First Structure',
        'OOP & Clean Code',
      ],
    ),
    SkillCategoryModel(
      emoji: '🔥',
      title: LocalizedText(
        en: 'Backend, Auth & Persistence',
        ar: 'السحابة وقواعد البيانات',
      ),
      skills: [
        'JWT Authentication (REST)',
        'Firebase Authentication',
        'Google Sign-In',
        'Cloud Firestore (CRUD)',
        'Firestore Security Rules',
        'SharedPreferences',
      ],
    ),
    SkillCategoryModel(
      emoji: '🌐',
      title: LocalizedText(
        en: 'Networking & Web Integration',
        ar: 'الشبكات وربط الـ APIs',
      ),
      skills: [
        'RESTful APIs',
        'Dio',
        'HTTP Client',
        'JSON Serialization',
        'WebView (webview_flutter)',
        'URL Launcher',
        'Postman',
      ],
    ),
    SkillCategoryModel(
      emoji: '🎧',
      title: LocalizedText(
        en: 'Device Sensors, Audio & 3D',
        ar: 'الموقع، الصوتيات والـ 3D',
      ),
      skills: [
        'Geolocator (Location Services)',
        'just_audio',
        'just_audio_background',
        'Flutter 3D Controller (.glb)',
        'LoopPageView',
      ],
    ),
    SkillCategoryModel(
      emoji: '⚡',
      title: LocalizedText(
        en: 'Tools & AI-Assisted Dev',
        ar: 'الأدوات والذكاء الاصطناعي',
      ),
      skills: [
        'Git & GitHub (Feature-Branch / PRs)',
        'VS Code',
        'Android Studio',
        'Figma',
        'Cursor',
        'GitHub Copilot',
        'Claude Code',
      ],
    ),
  ];
}
