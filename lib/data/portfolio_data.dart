import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../models/portfolio_models.dart';

/// Single source of truth for Muhammad Khurram Shahzad's portfolio content.
/// Update strings, links, or add new projects here — the UI adapts automatically.
class PortfolioData {
  PortfolioData._();

  // ── Profile ────────────────────────────────────────────────────────────────
  static const String fullName = 'Muhammad Khurram Shahzad';
  static const String shortName = 'M. Khurram Shahzad';
  static const String handle = 'MrKhurraam';
  static const String roleHeadline =
      'Senior Flutter Engineer — Mobile, Desktop POS & Real-Time Systems';
  static const String heroPitch =
      'I build production-grade Flutter applications across Android, iOS, Windows Desktop, and Web — '
      'from offline-first enterprise POS systems with hardware & payment terminals to secure, '
      'cryptography-backed mobile apps and AI-powered vision backends.';
  static const String location = 'Rawalpindi, Pakistan (Remote & Global)';
  static const String email = 'mkhurram.dev@gmail.com';
  static const String secondaryEmail = 'mrkhurraam@gmail.com';
  static const String phone = '+92 300 1770290';
  static const String whatsappUrl = 'https://wa.me/923001770290';
  static const String avatarAsset = 'assets/images/profile_avatar.jpg';
  static const String githubUrl = 'https://github.com/MrKhurraam';
  static const String linkedInUrl =
      'https://www.linkedin.com/in/muhammad-khurram-shahzad-416218239';
  static const String koderspointAwardUrl =
      'https://www.linkedin.com/posts/muhammad-khurram-shahzad-416218239_employeeoftheyear-gratitude-koderspoint-share-7149462321046753280-X0U9';

  static const String aboutStory =
      'I approach Flutter engineering with a production-first mindset — owning the '
      'hard parts beyond UI: database locking and offline queue recovery, Windows '
      'packaging and hardware protocols, financial reconciliation accuracy, and '
      'smooth Play Store & App Store release cycles.\n\n'
      'Rather than over-engineering with trendy abstractions, I choose pragmatic '
      'architectures (Provider, BLoC, Riverpod, Repository/Service layers) that '
      'keep large codebases fast, testable, and maintainable under real-world load.';

  static const List<({String value, String label})> heroStats = [
    (value: '4+', label: 'Years in Flutter'),
    (value: '15+', label: 'Shipped Apps'),
    (value: '3.92', label: 'BS IT CGPA'),
    (value: '4', label: 'Platforms Shipped'),
  ];

  // ── Core Capabilities (Flutter, Cryptography, AI, Enterprise POS) ──────────
  static const List<CapabilityItem> capabilities = [
    CapabilityItem(
      title: 'Cross-Platform Flutter Engineering',
      subtitle: 'Mobile • Windows Desktop • Web',
      description:
          'Clean, scalable Flutter apps using BLoC, Provider, Riverpod, and GetX with '
          '3-tier & MVVM architectures, custom animations, Navigator 2.0, deep linking, '
          'and rock-solid responsive layouts.',
      skills: [
        'Flutter & Dart',
        'BLoC / Riverpod / Provider / GetX',
        'Clean Architecture & MVVM',
        'Custom Animations & Shaders',
        'Play Store & App Store CI/CD',
      ],
      icon: Icons.flutter_dash_rounded,
      accentColor: AppColors.primary,
    ),
    CapabilityItem(
      title: 'Cryptography & App Security',
      subtitle: 'Data Protection • Auth • Integrity',
      description:
          'Protecting sensitive business, payment, and user data using symmetric encryption, '
          'SHA-256 / HMAC hashing, encrypted local persistence, Flutter Secure Storage, '
          'OAuth2 / JWT token rotation, and tamper-safe API communication.',
      skills: [
        'AES / XOR / Payload Encryption',
        'SHA-256 & HMAC-SHA256 Signing',
        'FlutterSecureStorage & Token Vaults',
        'OAuth2 / JWT Interceptors',
        'Role & Privilege Access Control',
      ],
      icon: Icons.enhanced_encryption_rounded,
      accentColor: AppColors.secondary,
    ),
    CapabilityItem(
      title: 'AI, Computer Vision & ML Backends',
      subtitle: 'Flutter Clients + Python / Flask / PyTorch',
      description:
          'Bridging Flutter frontends with custom AI pipelines — from training and serving '
          'PyTorch object-recognition models via Flask REST APIs to deploying deep-learning '
          'image transformation servers and intelligent mobile experiences.',
      skills: [
        'PyTorch & Detecto Models',
        'Python Flask ML REST APIs',
        'Image & Face Processing Pipelines',
        'Real-Time Camera-to-Model Flows',
        'AI-Assisted Engineering Workflows',
      ],
      icon: Icons.auto_awesome_rounded,
      accentColor: AppColors.accentRose,
    ),
    CapabilityItem(
      title: 'Enterprise POS, Hardware & Real-Time',
      subtitle: 'Offline-First • Terminals • Live Sync',
      description:
          'Engineering mission-critical retail & academic POS systems with Drift (SQLite) '
          'offline order queues, Socket.IO multi-terminal sync, PC-EFTPOS payment pinpads, '
          '58mm/80mm ESC/POS thermal receipt printers, and high-speed barcode scanners.',
      skills: [
        'Drift (SQLite) & Offline Queues',
        'Socket.IO Multi-Terminal Sync',
        'PC-EFTPOS & Stripe Payments',
        'ESC/POS Thermal & PDF Printing',
        'Laravel & Firebase Backends',
      ],
      icon: Icons.point_of_sale_rounded,
      accentColor: AppColors.accentGold,
    ),
  ];

  // ── Architecture Blueprints (Interactive Lab) ──────────────────────────────
  static const List<ArchitectureBlueprint> blueprints = [
    ArchitectureBlueprint(
      id: 'pos',
      title: 'Offline-First Enterprise POS',
      subtitle: 'iBookPOS & iPOS Multi-Terminal Pipeline',
      accentColor: AppColors.accentGold,
      engineeringNote:
          'Designed so checkout never stops even if store internet drops — orders persist '
          'locally in Drift SQLite, reconcile over Socket.IO, and print via raw ESC/POS bytes.',
      steps: [
        ArchitectureStep(
          label: 'Fast Input',
          tech: 'Barcode Focus Traversal',
          detail: 'Zero-latency hardware scanner capture & cart mixins',
          icon: Icons.qr_code_scanner_rounded,
        ),
        ArchitectureStep(
          label: 'Local Persistence',
          tech: 'Drift (SQLite) + Secure Storage',
          detail: 'Offline transaction queue, encrypted auth tokens & caching',
          icon: Icons.storage_rounded,
        ),
        ArchitectureStep(
          label: 'Hardware & Pay',
          tech: 'PC-EFTPOS + ESC/POS',
          detail: 'Pinpad payment handshake, timeout recovery & thermal receipts',
          icon: Icons.print_rounded,
        ),
        ArchitectureStep(
          label: 'Live Sync',
          tech: 'Dio REST + Socket.IO',
          detail: 'Real-time sales sync, stock levels & multi-terminal state',
          icon: Icons.sync_rounded,
        ),
      ],
    ),
    ArchitectureBlueprint(
      id: 'ai',
      title: 'Flutter + PyTorch Vision Pipeline',
      subtitle: 'Car Model Recognizer & AI Image Servers',
      accentColor: AppColors.accentRose,
      engineeringNote:
          'Trained a custom Detecto/PyTorch model and wrapped it in a lightweight Flask '
          'inference API so mobile devices get fast predictions without bloated app binaries.',
      steps: [
        ArchitectureStep(
          label: 'Capture',
          tech: 'Flutter Camera & Compression',
          detail: 'Smart client-side image capture, resize & EXIF cleanup',
          icon: Icons.camera_alt_rounded,
        ),
        ArchitectureStep(
          label: 'Secure Transit',
          tech: 'Multipart HTTPS + Token Auth',
          detail: 'Chunked upload with retry policies & payload validation',
          icon: Icons.lock_outline_rounded,
        ),
        ArchitectureStep(
          label: 'ML Inference',
          tech: 'Flask + PyTorch (Detecto)',
          detail: 'Classifies vehicle make, generation & color on GPU/CPU server',
          icon: Icons.psychology_rounded,
        ),
        ArchitectureStep(
          label: 'Interactive UI',
          tech: 'Reactive Streams + Maps',
          detail: 'Renders confidence metadata & contextual location overlays',
          icon: Icons.insights_rounded,
        ),
      ],
    ),
    ArchitectureBlueprint(
      id: 'telehealth',
      title: 'Real-Time Telehealth & Dispatch',
      subtitle: 'eleMED™ 4-Module Ecosystem',
      accentColor: AppColors.primary,
      engineeringNote:
          'Unified 4 distinct user roles (Patient, Doctor, Dispatcher, Driver) with live '
          'video consultations, ambulance GPS telemetry, and Stripe checkout.',
      steps: [
        ArchitectureStep(
          label: 'Auth & Roles',
          tech: 'Laravel OAuth + Role Guard',
          detail: 'Scoped permissions across 4 role-specific dashboards',
          icon: Icons.verified_user_rounded,
        ),
        ArchitectureStep(
          label: 'Live Comms',
          tech: 'ZegoCloud + Firestore Chat',
          detail: 'Low-latency HD video consultations & real-time messaging',
          icon: Icons.video_call_rounded,
        ),
        ArchitectureStep(
          label: 'Live Tracking',
          tech: 'Google Maps + Geo Streams',
          detail: 'Real-time ambulance route tracking & ETA updates',
          icon: Icons.location_on_rounded,
        ),
        ArchitectureStep(
          label: 'Billing & Alerts',
          tech: 'Stripe + OneSignal',
          detail: 'PCI-safe payments & instant dispatch push notifications',
          icon: Icons.credit_card_rounded,
        ),
      ],
    ),
  ];

  // ── Projects (Live & High-Appeal Apps First) ───────────────────────────────
  static const List<ProjectItem> projects = [
    ProjectItem(
      id: 'uow-pulse',
      title: 'UOW Pulse',
      tagline: 'University of Wollongong Campus Ordering & Perks App',
      description:
          'Official mobile companion for University of Wollongong (Pulse Ltd) allowing '
          'students and staff to browse campus outlets, place orders, redeem digital '
          'coupons and perks, scan barcodes, and receive live Socket.IO order updates.',
      company: 'Impact IT Solutions',
      category: ProjectCategory.mobile,
      platforms: ['Android', 'iOS'],
      techStack: [
        'Flutter',
        'GetX',
        'Node.js',
        'Socket.IO',
        'Dio',
        'Awesome Notifications',
        'Barcode & Coupons',
      ],
      highlights: [
        'Live on both Google Play Store and Apple App Store',
        'Real-time order status updates via Socket.IO & rich push notifications',
        'Digital membership barcode & interactive coupon redemption experience',
      ],
      accentColor: AppColors.primary,
      icon: Icons.school_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.iitsols.pulseuowltd&hl=en',
      appStoreUrl: 'https://apps.apple.com/us/app/uow-pulse-ltd/id6476544403',
      iconAsset: 'assets/images/apps/uow_pulse_icon.jpg',
      screenshots: [
        'assets/images/apps/uow_pulse_shot1.jpg',
        'assets/images/apps/uow_pulse_shot2.jpg',
      ],
      featured: true,
    ),
    ProjectItem(
      id: 'elemed',
      title: 'eleMED™',
      tagline: '4-Module Telehealth & Live Ambulance Dispatch Platform',
      description:
          'Comprehensive medical care ecosystem connecting Patients, Doctors, '
          'Dispatchers, and Ambulance Drivers. Features HD video consultations, '
          'live ambulance GPS tracking, realtime chat, and Stripe billing.',
      company: 'Koderspoint',
      category: ProjectCategory.mobile,
      platforms: ['Android', 'iOS'],
      techStack: [
        'Flutter',
        'Laravel',
        'ZegoCloud Video',
        'Stripe',
        'Google Maps',
        'Firebase',
        'OneSignal',
      ],
      highlights: [
        '4 role-based modules: Patient, Doctor, Dispatcher & Driver',
        'HD audio/video calling via ZegoCloud & live Firebase chat',
        'Real-time ambulance tracking on Google Maps + Stripe checkout',
      ],
      accentColor: AppColors.accentRose,
      icon: Icons.local_hospital_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.elemed.app&hl=en&gl=US',
      appStoreUrl:
          'https://apps.apple.com/pk/app/elemed/id6451230141?platform=iphone',
      iconAsset: 'assets/images/apps/elemed_icon.png',
      featured: true,
    ),
    ProjectItem(
      id: 'myclickerr',
      title: 'MyClickerr',
      tagline: 'Photographer Directory, Portfolio & Booking Marketplace',
      description:
          'Two-sided booking platform to discover and hire photographers for special '
          'occasions, featuring portfolios, realtime Firebase chat, Stripe payments, '
          'SQLite caching, and Google Maps booking locations.',
      company: 'Koderspoint',
      category: ProjectCategory.mobile,
      platforms: ['Android', 'iOS'],
      techStack: [
        'Flutter',
        'BLoC & Provider',
        'Laravel',
        'Stripe',
        'SQLite',
        'Google Maps',
        'OneSignal',
      ],
      highlights: [
        'Hybrid BLoC + Provider architecture with offline SQLite caching',
        'Photographer portfolios, realtime chat & Stripe booking checkout',
        'Published live on both Google Play and Apple App Store',
      ],
      accentColor: AppColors.primary,
      icon: Icons.camera_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.dexcode.photo_lab',
      appStoreUrl:
          'https://apps.apple.com/in/app/my-clickerr/id1670190038?platform=iphone',
      iconAsset: 'assets/images/apps/myclickerr_icon.png',
      screenshots: [
        'assets/images/apps/myclickerr_shot1.png',
        'assets/images/apps/myclickerr_shot2.png',
        'assets/images/apps/myclickerr_shot3.png',
      ],
      featured: true,
    ),
    ProjectItem(
      id: 'qout',
      title: 'Qout (قوت)',
      tagline: 'Interactive Mental-Skills & Learning Platform',
      description:
          'Interactive educational platform built with CodePro designed to develop '
          'mental abilities across multiple age groups, combining engaging learning '
          'modules for students with progress tools for trainers.',
      company: 'CodePro (Part-time)',
      category: ProjectCategory.mobile,
      platforms: ['Android'],
      techStack: ['Flutter', 'REST APIs', 'Localization (RTL/LTR)', 'Clean UI'],
      highlights: [
        'Interactive exercises tailored for learners & trainers',
        'Full Arabic/English localization with smooth RTL support',
        'Published live on Google Play Store',
      ],
      accentColor: AppColors.primary,
      icon: Icons.psychology_alt_rounded,
      playStoreUrl: 'https://play.google.com/store/apps/details?id=net.qout.app',
      iconAsset: 'assets/images/apps/qout_icon.jpg',
      screenshots: [
        'assets/images/apps/qout_shot1.jpg',
        'assets/images/apps/qout_shot2.jpg',
      ],
      featured: true,
    ),
    ProjectItem(
      id: 'impact-reporting',
      title: 'Impact Reporting',
      tagline: 'Real-Time Business Analytics & Executive Dashboard',
      description:
          'Mobile executive reporting app paired with enterprise retail systems. '
          'Visualizes live sales metrics, revenue trends, outlet comparisons, and '
          'operational KPIs through interactive charts and smooth micro-animations.',
      company: 'Impact IT Solutions',
      category: ProjectCategory.mobile,
      platforms: ['Android'],
      techStack: ['Flutter', 'GetX', 'Node.js', 'fl_chart', 'Dio', 'Lottie'],
      highlights: [
        'Interactive financial charts, percentage indicators & date filters',
        'Real-time multi-outlet sales & revenue performance tracking',
        'Lightweight, responsive dashboard built for business owners on the go',
      ],
      accentColor: AppColors.secondary,
      icon: Icons.analytics_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.iitsols.ireport&hl=en',
      iconAsset: 'assets/images/apps/impact_reporting_icon.jpg',
      screenshots: [
        'assets/images/apps/impact_reporting_shot1.jpg',
        'assets/images/apps/impact_reporting_shot2.jpg',
      ],
      featured: true,
    ),
    ProjectItem(
      id: 'iih-tpa',
      title: 'IIH — Insurance & TPA Companion',
      tagline: 'Healthcare Provider Network & Medical Profile Portal',
      description:
          'Health insurance and Third-Party Administrator (TPA) companion app '
          'enabling members to search accredited hospitals and clinics, browse provider '
          'networks, and manage medical insurance profiles seamlessly.',
      company: 'CodePro (Part-time)',
      category: ProjectCategory.mobile,
      platforms: ['Android'],
      techStack: ['Flutter', 'REST APIs', 'Maps & Search', 'Secure Auth'],
      highlights: [
        'Fast healthcare provider directory & network filtering',
        'Member medical profile & digital insurance details',
        'Built for reliability in production healthcare workflows',
      ],
      accentColor: AppColors.secondary,
      icon: Icons.health_and_safety_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=iih.tpa.com',
      iconAsset: 'assets/images/apps/iih_tpa_icon.jpg',
    ),
    ProjectItem(
      id: 'alpha-study',
      title: 'Alpha Study Center',
      tagline: 'International Curricula (IB, IGCSE, SAT) Education App',
      description:
          'Mobile platform for Alpha Study Center supporting students across IB, '
          'IGCSE, and SAT programs with schedules, academic resources, and center '
          'communications.',
      company: 'CodePro (Part-time)',
      category: ProjectCategory.mobile,
      platforms: ['Android'],
      techStack: ['Flutter', 'REST APIs', 'Push Notifications', 'Responsive UI'],
      highlights: [
        'Tailored for international school curricula (IB, IGCSE, SAT)',
        'Streamlined course & student resource access',
        'Live on Google Play Store',
      ],
      accentColor: AppColors.accentGold,
      icon: Icons.menu_book_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.alpha.edujo',
      iconAsset: 'assets/images/apps/alpha_study_icon.jpg',
      screenshots: [
        'assets/images/apps/alpha_study_shot1.jpg',
        'assets/images/apps/alpha_study_shot2.jpg',
      ],
    ),
    ProjectItem(
      id: 'dressage-coach',
      title: 'Dressage Coach',
      tagline: 'Equestrian Coaching, Video Tracking & Lesson Planner',
      description:
          'Specialized coaching platform for horse riders and trainers featuring '
          'rider/coach profiles, structured lesson plans, video performance tracking, '
          'notes management, and Firebase chat.',
      company: 'Koderspoint',
      category: ProjectCategory.mobile,
      platforms: ['Android'],
      techStack: ['Flutter', 'BLoC', 'MVVM', 'Firebase', 'Laravel'],
      highlights: [
        'Clean MVVM + BLoC architecture backed by Laravel & Firebase',
        'Video tracking, lesson scheduling & collaborative coaching notes',
      ],
      accentColor: AppColors.secondary,
      icon: Icons.sports_score_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.devsintech.dressagecoach&hl=en&gl=US',
      iconAsset: 'assets/images/apps/dressage_coach_icon.jpg',
      screenshots: [
        'assets/images/apps/dressage_coach_shot1.jpg',
        'assets/images/apps/dressage_coach_shot2.jpg',
      ],
    ),
    ProjectItem(
      id: 'pak-currency',
      title: 'Pak Currency Converter & Info',
      tagline: 'Banknote Authenticity Guide & Live FX Converter',
      description:
          'Utility app providing State Bank of Pakistan banknote security guidelines '
          'to verify genuine vs. counterfeit currency, paired with live public-API '
          'exchange rate conversion.',
      company: 'Khastech Solutions',
      category: ProjectCategory.mobile,
      platforms: ['Android', 'iOS'],
      techStack: ['Flutter', 'REST APIs', 'Offline Reference'],
      highlights: [
        'Official SBP security-feature verification checklist',
        'Live multi-currency converter shipped on Android & iOS',
      ],
      accentColor: AppColors.primary,
      icon: Icons.currency_exchange_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.oef.real.currencyscanner.free',
      appStoreUrl:
          'https://apps.apple.com/in/app/pak-currency-converter-info/id6443694090',
      iconAsset: 'assets/images/apps/pak_currency_icon.jpg',
    ),
    ProjectItem(
      id: 'future-face',
      title: 'Future Face — AI Age Travel',
      tagline: 'AI-Powered Age Progression & Regression App',
      description:
          'Flutter client connected to an AI face-transformation server that ages '
          'or de-ages portrait photos from camera or gallery, complete with event '
          'logging and Provider state management.',
      company: 'Khastech Solutions',
      category: ProjectCategory.aiOpenSource,
      platforms: ['Android'],
      techStack: ['Flutter', 'Provider', 'AI Image API', 'Camera/Gallery'],
      highlights: [
        'End-to-end camera/gallery upload to AI inference backend',
        'Smooth before/after age transformation workflow',
      ],
      accentColor: AppColors.accentRose,
      icon: Icons.face_retouching_natural_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.kt.future_face',
      iconAsset: 'assets/images/apps/future_face_icon.jpg',
      screenshots: [
        'assets/images/apps/future_face_shot1.jpg',
        'assets/images/apps/future_face_shot2.jpg',
      ],
    ),
    ProjectItem(
      id: 'class3-textbooks',
      title: 'All-in-One Class 3 Textbooks',
      tagline: 'Offline Digital Textbook Reader with Interactive Drawing',
      description:
          'Educational reader delivering SNC Class 3 subjects (English, Math, '
          'Islamiat, GK, Urdu) with offline file caching, reading progress tracking, '
          'and on-page annotations via Flutter Painter.',
      company: 'Khastech Solutions',
      category: ProjectCategory.mobile,
      platforms: ['Android'],
      techStack: ['Flutter', 'Provider', 'Local Storage', 'Flutter Painter'],
      highlights: [
        'Downloads & caches full textbooks for offline study',
        'Interactive canvas drawing directly over textbook pages',
      ],
      accentColor: AppColors.accentGold,
      icon: Icons.auto_stories_rounded,
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.oef.allinone.SNC.class3',
      iconAsset: 'assets/images/apps/class3_textbooks_icon.jpg',
    ),
    ProjectItem(
      id: 'ibookpos',
      title: 'iBookPOS',
      tagline: 'Enterprise Desktop POS & Academic Inventory Platform',
      description:
          'Full-scale Windows & cross-platform Flutter POS engineered for bookshops, '
          'academic bookstores, and general retail. Unifies back-office inventory and '
          'front-desk checkout with real-time Socket.IO sync, supplier PO matching, '
          'offline order queuing, and hardware integrations.',
      company: 'Impact IT Solutions',
      category: ProjectCategory.desktopPos,
      platforms: ['Windows Desktop', 'Cross-Platform'],
      techStack: [
        'Flutter Desktop',
        'Provider',
        'Node.js',
        'Drift (SQLite)',
        'Socket.IO',
        'PC-EFTPOS',
        'ESC/POS Thermal',
        'Dio',
      ],
      highlights: [
        'Offline-first Drift (SQLite) order queue using connectivity_plus & mutex locking to prevent duplicate writes',
        'EFTPOS terminal handshake, split tenders, vouchers & end-of-day GST reconciliation',
        'GoDEX DT2 thermal label printing (ZPL → EZPL adaptation) & 58mm/80mm ESC/POS receipts',
        'Batched 90,000+ record catalog import & startup profiling to keep checkout latency low',
      ],
      accentColor: AppColors.accentGold,
      icon: Icons.point_of_sale_rounded,
      iconAsset: 'assets/images/apps/ibookpos_icon.png',
      previewAsset: 'assets/images/ibookpos_preview.jpg',
      featured: true,
    ),
    ProjectItem(
      id: 'ipos',
      title: 'iPOS',
      tagline: 'High-Speed Retail & Hospitality Point of Sale',
      description:
          'Modern Flutter POS suite designed for fast-paced retail counters and '
          'hospitality workflows. Streamlines multi-cart checkout, variable products, '
          'discounts, end-of-day sales reconciliation, and live multi-outlet reporting.',
      company: 'Impact IT Solutions',
      category: ProjectCategory.desktopPos,
      platforms: ['Windows Desktop', 'Tablet'],
      techStack: [
        'Flutter',
        'Node.js',
        'REST APIs',
        'Socket.IO',
        'Thermal Printing',
        'Offline Cache',
      ],
      highlights: [
        'Fast keyboard & barcode scanner workflows for high-volume checkout',
        'Multi-station session tracking, refunds, parked carts & split payments',
        'Seamless integration with Impact Reporting & cloud inventory',
      ],
      accentColor: AppColors.accentGold,
      icon: Icons.storefront_rounded,
      iconAsset: 'assets/images/apps/ipos_icon.png',
      featured: true,
    ),
    ProjectItem(
      id: 'car-recognizer',
      title: 'Car Model Recognizer (AI FYP)',
      tagline: 'Flutter + Flask + PyTorch Vehicle Recognition System',
      description:
          'Final Year Project combining a Flutter mobile app, Google Maps, and a '
          'Python Flask REST API serving a custom PyTorch (Detecto) model that '
          'identifies car make, generation, and color from a photo.',
      company: 'Academic / Open Source',
      category: ProjectCategory.aiOpenSource,
      platforms: ['Android', 'Python Flask'],
      techStack: ['Flutter', 'Python', 'Flask', 'PyTorch (Detecto)', 'Google Maps'],
      highlights: [
        'Trained custom PyTorch object-detection model for vehicle classification',
        'Deployed Flask inference API returning model, generation & color',
      ],
      accentColor: AppColors.accentRose,
      icon: Icons.directions_car_rounded,
      githubUrl: 'https://github.com/MrKhurraam/CarModelRecognizer',
      featured: true,
    ),
    ProjectItem(
      id: 'encryption-practice',
      title: 'Flutter Cryptography & Security Lab',
      tagline: 'Applied Encryption, Hashing & Secure Data Patterns',
      description:
          'Dedicated Flutter/Dart engineering repository exploring symmetric '
          'encryption, cryptographic hashing, key derivation, and secure payload '
          'handling for production mobile and desktop apps.',
      company: 'Open Source',
      category: ProjectCategory.aiOpenSource,
      platforms: ['Dart', 'Flutter'],
      techStack: ['Dart', 'Cryptography', 'SHA-256', 'AES / Symmetric', 'Security'],
      highlights: [
        'Hands-on exploration of Dart encryption & hashing primitives',
        'Powers the live Cryptography Studio right here in this portfolio',
      ],
      accentColor: AppColors.secondary,
      icon: Icons.shield_rounded,
      githubUrl: 'https://github.com/MrKhurraam/EncryptionPractice',
    ),
    ProjectItem(
      id: 'hacker-news-bloc',
      title: 'Hacker News (BLoC + SQLite)',
      tagline: 'Offline-First Reactive News Reader',
      description:
          'Clean BLoC architecture showcase fetching live Hacker News stories, '
          'persisting them into SQLite for instant offline reads, and syncing fresh '
          'updates seamlessly on pull-to-refresh.',
      company: 'Open Source',
      category: ProjectCategory.aiOpenSource,
      platforms: ['Android', 'iOS'],
      techStack: ['Flutter', 'BLoC', 'SQLite', 'REST API'],
      highlights: [
        'Pure BLoC reactive state management with SQLite cache-first strategy',
        'Clean repository pattern & separation of concerns',
      ],
      accentColor: AppColors.primary,
      icon: Icons.newspaper_rounded,
      githubUrl: 'https://github.com/MrKhurraam/hacker_news',
    ),
  ];

  // ── Experience Timeline (Impact-Focused & Consistent Seniority) ────────────
  static const List<ExperienceItem> experience = [
    ExperienceItem(
      role: 'Senior Flutter Engineer (Mobile & Desktop)',
      company: 'Impact IT Solutions',
      period: 'Jul 2024 – Present',
      badge: 'Current',
      summary:
          'Owning Flutter architecture and production reliability across multi-outlet '
          'Windows Desktop POS systems and live iOS & Android apps.',
      highlights: [
        'Engineered offline-first Drift (SQLite) sync with mutex locking, EFTPOS payment terminals, GoDEX EZPL & ESC/POS thermal printing, and 90k+ row catalog imports across iBookPOS & iPOS.',
        'Shipped and maintained UOW Pulse (Android & iOS) and Impact Reporting (Android) with Node.js / Socket.IO real-time updates.',
      ],
      accentColor: AppColors.primary,
    ),
    ExperienceItem(
      role: 'Flutter Engineer (Part-Time Contract)',
      company: 'CodePro (Code-Pro.io)',
      period: 'Part-Time Contract',
      badge: '3 Live Apps',
      summary:
          'Delivered three production Android applications end-to-end across EdTech '
          'and Healthcare Insurance verticals.',
      highlights: [
        'Shipped Qout (interactive learning), IIH (healthcare TPA provider network), and Alpha Study Center (IB/IGCSE/SAT) live to Google Play.',
        'Implemented bilingual RTL/LTR layouts, REST API integrations, and production store releases.',
      ],
      accentColor: AppColors.secondary,
    ),
    ExperienceItem(
      role: 'Flutter Engineer',
      company: 'Koderspoint',
      period: 'Feb 2023 – Jul 2024',
      badge: 'Employee of the Year',
      badgeUrl: koderspointAwardUrl,
      summary:
          'Led Flutter delivery on multi-module client applications with Stripe '
          'payments, real-time tracking, video calling, and Laravel / Firebase backends.',
      highlights: [
        'Awarded Employee of the Year & Employee of the Month (Aug 2023) for ownership, architecture quality, and on-time releases.',
        'Shipped eleMED™ (4-module telehealth + ambulance GPS), MyClickerr (booking marketplace), and Dressage Coach across Google Play & App Store.',
      ],
      accentColor: AppColors.accentGold,
    ),
    ExperienceItem(
      role: 'Flutter Developer',
      company: 'Khastech Solutions',
      period: 'Jul 2022 – Dec 2022',
      badge: '3 Live Apps',
      summary:
          'Progressed rapidly from intern to full-time developer, shipping consumer '
          'mobile apps to Google Play and the Apple App Store.',
      highlights: [
        'Delivered Pak Currency Converter (Android & iOS), Future Face AI, and All-in-One Class 3 Textbooks.',
      ],
      accentColor: AppColors.accentRose,
    ),
    ExperienceItem(
      role: 'BS Information Technology',
      company: 'PMAS Arid Agriculture University, Rawalpindi',
      period: 'Graduated Jul 2022',
      summary:
          '4-year Bachelor’s degree in Information Technology with a foundation in '
          'software engineering, databases, and applied computer vision.',
      highlights: [
        'Mentored undergraduate programming students as a University Teacher Assistant (TA).',
        'Built an AI Car Model Recognizer (Flutter + Python Flask + PyTorch) as Final Year Project.',
      ],
      accentColor: AppColors.primary,
    ),
  ];

  // ── Achievements ───────────────────────────────────────────────────────────
  static const List<AchievementItem> achievements = [
    AchievementItem(
      title: 'Employee of the Year',
      detail: 'Recognized at Koderspoint for ownership & Flutter excellence',
      icon: Icons.emoji_events_rounded,
      accentColor: AppColors.accentGold,
    ),
    AchievementItem(
      title: 'Employee of the Month',
      detail: 'Awarded in August 2023 for high-impact client delivery',
      icon: Icons.workspace_premium_rounded,
      accentColor: AppColors.primary,
    ),
    AchievementItem(
      title: '3.92 CGPA — 1st Position',
      detail: 'Top of IT Department in final 2 years at PMAS-AAUR',
      icon: Icons.school_rounded,
      accentColor: AppColors.secondary,
    ),
    AchievementItem(
      title: 'Full Merit Scholarship & TA',
      detail: 'Performance-based scholarship throughout entire degree',
      icon: Icons.military_tech_rounded,
      accentColor: AppColors.accentRose,
    ),
  ];
}
