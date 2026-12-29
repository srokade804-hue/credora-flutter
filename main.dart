import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const CredoraApp());

class CredoraApp extends StatefulWidget {
  const CredoraApp({super.key});
  @override
  State<CredoraApp> createState() => _CredoraAppState();
}

class _CredoraAppState extends State<CredoraApp> {
  AppLanguage language = AppLanguage.english;

  void setLanguage(AppLanguage value) => setState(() => language = value);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Credora',
      debugShowCheckedModeBanner: false,
      supportedLocales: const [Locale('en'), Locale('hi'), Locale('mr')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: CredoraColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: CredoraColors.teal,
          brightness: Brightness.light,
          primary: CredoraColors.navy,
          secondary: CredoraColors.teal,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: CredoraColors.navy,
          foregroundColor: Colors.white,
          centerTitle: false,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF3F6F9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: HomeScreen(language: language, onLanguageChanged: setLanguage),
    );
  }
}

enum AppLanguage { english, hindi, marathi }

class CredoraColors {
  static const navy = Color(0xFF101D35);
  static const teal = Color(0xFF19C5B4);
  static const background = Color(0xFFF5F7FA);
  static const muted = Color(0xFF8292A8);
}

class Copy {
  static const Map<String, Map<AppLanguage, String>> _words = {
    'tagline': {
      AppLanguage.english: 'SMARTER FINANCE. SIMPLER LIFE.',
      AppLanguage.hindi: 'स्मार्ट वित्त। आसान जीवन।',
      AppLanguage.marathi: 'स्मार्ट आर्थिक सेवा. सोपे जीवन.',
    },
    'welcome': {
      AppLanguage.english: 'Welcome to Credora',
      AppLanguage.hindi: 'Credora में आपका स्वागत है',
      AppLanguage.marathi: 'Credora मध्ये तुमचे स्वागत आहे',
    },
    'intro': {
      AppLanguage.english: 'Explore a simple, transparent loan experience.',
      AppLanguage.hindi: 'एक आसान और पारदर्शी ऋण अनुभव देखें।',
      AppLanguage.marathi: 'सोप्या आणि पारदर्शक कर्ज अनुभवाची ओळख करून घ्या.',
    },
    'demo': {
      AppLanguage.english: 'DEMO MODE ONLY',
      AppLanguage.hindi: 'केवल डेमो मोड',
      AppLanguage.marathi: 'फक्त डेमो मोड',
    },
    'amount': {
      AppLanguage.english: 'Choose demo amount',
      AppLanguage.hindi: 'डेमो राशि चुनें',
      AppLanguage.marathi: 'डेमो रक्कम निवडा',
    },
    'duration': {
      AppLanguage.english: 'Repayment period',
      AppLanguage.hindi: 'चुकौती अवधि',
      AppLanguage.marathi: 'परतफेडीचा कालावधी',
    },
    'days': {
      AppLanguage.english: 'days',
      AppLanguage.hindi: 'दिन',
      AppLanguage.marathi: 'दिवस',
    },
    'estimate': {
      AppLanguage.english: 'Demo repayment estimate',
      AppLanguage.hindi: 'डेमो पुनर्भुगतान अनुमान',
      AppLanguage.marathi: 'डेमो परतफेड अंदाज',
    },
    'apply': {
      AppLanguage.english: 'Check demo eligibility',
      AppLanguage.hindi: 'डेमो पात्रता जांचें',
      AppLanguage.marathi: 'डेमो पात्रता तपासा',
    },
    'not_real': {
      AppLanguage.english: 'No real loan, money transfer, credit check or KYC is performed.',
      AppLanguage.hindi: 'कोई वास्तविक ऋण, धन हस्तांतरण, क्रेडिट जांच या KYC नहीं होता।',
      AppLanguage.marathi: 'खरे कर्ज, पैसे हस्तांतरण, क्रेडिट तपासणी किंवा KYC होत नाही.',
    },
    'profile': {
      AppLanguage.english: 'Demo profile',
      AppLanguage.hindi: 'डेमो प्रोफ़ाइल',
      AppLanguage.marathi: 'डेमो प्रोफाइल',
    },
    'support': {
      AppLanguage.english: 'Help & support',
      AppLanguage.hindi: 'मदद और सहायता',
      AppLanguage.marathi: 'मदत आणि सहाय्य',
    },
    'status': {
      AppLanguage.english: 'Application status',
      AppLanguage.hindi: 'आवेदन की स्थिति',
      AppLanguage.marathi: 'अर्जाची स्थिती',
    },
    'home': {
      AppLanguage.english: 'Home',
      AppLanguage.hindi: 'होम',
      AppLanguage.marathi: 'मुख्यपृष्ठ',
    },
    'hello': {
      AppLanguage.english: 'Hello, Demo User',
      AppLanguage.hindi: 'नमस्ते, डेमो यूज़र',
      AppLanguage.marathi: 'नमस्कार, डेमो वापरकर्ता',
    },
    'continue': {
      AppLanguage.english: 'Continue',
      AppLanguage.hindi: 'आगे बढ़ें',
      AppLanguage.marathi: 'पुढे जा',
    },
  };

  static String t(String key, AppLanguage language) =>
      _words[key]?[language] ?? _words[key]?[AppLanguage.english] ?? key;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.language, required this.onLanguageChanged});
  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double amount = 5000;
  int days = 14;

  String tr(String key) => Copy.t(key, widget.language);

  @override
  Widget build(BuildContext context) {
    final estimated = amount * 1.02;
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(color: CredoraColors.teal, borderRadius: BorderRadius.circular(11)),
            child: const Center(child: Text('C', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: CredoraColors.navy))),
          ),
          const SizedBox(width: 10),
          const Text('CREDORA', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4)),
        ]),
        actions: [
          PopupMenuButton<AppLanguage>(
            tooltip: 'Choose language',
            icon: const Icon(Icons.translate),
            onSelected: widget.onLanguageChanged,
            itemBuilder: (_) => const [
              PopupMenuItem(value: AppLanguage.english, child: Text('English')),
              PopupMenuItem(value: AppLanguage.hindi, child: Text('हिन्दी')),
              PopupMenuItem(value: AppLanguage.marathi, child: Text('मराठी')),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [CredoraColors.navy, Color(0xFF1B3557)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('tagline'), style: const TextStyle(color: CredoraColors.teal, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                const SizedBox(height: 18),
                Text(tr('welcome'), style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(tr('intro'), style: const TextStyle(color: Color(0xFFD5DEEA), height: 1.4)),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(color: CredoraColors.teal.withOpacity(.16), borderRadius: BorderRadius.circular(30), border: Border.all(color: CredoraColors.teal.withOpacity(.55))),
                  child: Text(tr('demo'), style: const TextStyle(color: CredoraColors.teal, fontSize: 11, fontWeight: FontWeight.w800)),
                ),
              ]),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('amount'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: CredoraColors.navy)),
                  const SizedBox(height: 10),
                  Text('₹${amount.round()}', style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: CredoraColors.navy)),
                  Slider(
                    value: amount, min: 1000, max: 10000, divisions: 18,
                    activeColor: CredoraColors.teal,
                    onChanged: (v) => setState(() => amount = v),
                  ),
                  const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('₹1,000', style: TextStyle(color: CredoraColors.muted)),
                    Text('₹10,000', style: TextStyle(color: CredoraColors.muted)),
                  ]),
                  const SizedBox(height: 14),
                  Text(tr('duration'), style: const TextStyle(fontWeight: FontWeight.bold, color: CredoraColors.navy)),
                  const SizedBox(height: 10),
                  Wrap(spacing: 8, children: [7, 14, 21, 30].map((d) => ChoiceChip(
                    label: Text('$d ${tr('days')}'),
                    selected: days == d,
                    selectedColor: CredoraColors.teal.withOpacity(.22),
                    onSelected: (_) => setState(() => days = d),
                  )).toList()),
                  const Divider(height: 28),
                  Text(tr('estimate'), style: const TextStyle(color: CredoraColors.muted)),
                  const SizedBox(height: 4),
                  Text('₹${estimated.toStringAsFixed(0)}', style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: CredoraColors.navy)),
                  const SizedBox(height: 3),
                  const Text('Illustrative only • Assumed 2% demo fee', style: TextStyle(fontSize: 11, color: CredoraColors.muted)),
                  const SizedBox(height: 16),
                  SizedBox(width: double.infinity, child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: CredoraColors.teal, foregroundColor: CredoraColors.navy, padding: const EdgeInsets.symmetric(vertical: 15)),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DemoResultScreen(amount: amount.round(), days: days, language: widget.language))),
                    child: Text(tr('apply'), style: const TextStyle(fontWeight: FontWeight.bold)),
                  )),
                ]),
              ),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: _QuickTile(icon: Icons.person_outline, label: tr('profile'), onTap: () => _showInfo(context, tr('profile'), tr('hello')))),
              const SizedBox(width: 10),
              Expanded(child: _QuickTile(icon: Icons.receipt_long_outlined, label: tr('status'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DemoStatusScreen(language: widget.language))))),
              const SizedBox(width: 10),
              Expanded(child: _QuickTile(icon: Icons.support_agent, label: tr('support'), onTap: () => _showInfo(context, tr('support'), 'support@credora.example'))),
            ]),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFEAF8F6), borderRadius: BorderRadius.circular(16)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.info_outline, color: CredoraColors.navy),
                const SizedBox(width: 10),
                Expanded(child: Text(tr('not_real'), style: const TextStyle(color: CredoraColors.navy, fontSize: 12, height: 1.4))),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  void _showInfo(BuildContext context, String title, String message) {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
    ));
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(16),
    onTap: onTap,
    child: Card(child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Column(children: [
        Icon(icon, color: CredoraColors.teal, size: 25),
        const SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: CredoraColors.navy)),
      ]),
    )),
  );
}

class DemoResultScreen extends StatelessWidget {
  const DemoResultScreen({super.key, required this.amount, required this.days, required this.language});
  final int amount;
  final int days;
  final AppLanguage language;
  @override
  Widget build(BuildContext context) {
    final total = amount * 1.02;
    return Scaffold(
      appBar: AppBar(title: const Text('Demo eligibility')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SizedBox(height: 25),
          const Icon(Icons.verified_outlined, size: 72, color: CredoraColors.teal),
          const SizedBox(height: 18),
          const Text('Demo result generated', textAlign: TextAlign.center, style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: CredoraColors.navy)),
          const SizedBox(height: 10),
          const Text('This is a sample screen only. No eligibility decision has been made.', textAlign: TextAlign.center, style: TextStyle(color: CredoraColors.muted, height: 1.5)),
          const SizedBox(height: 25),
          _SummaryLine(label: 'Requested demo amount', value: '₹$amount'),
          _SummaryLine(label: 'Demo duration', value: '$days days'),
          _SummaryLine(label: 'Illustrative total', value: '₹${total.toStringAsFixed(0)}'),
          const Spacer(),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: CredoraColors.navy, padding: const EdgeInsets.all(15)),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DemoStatusScreen(language: language))),
            child: const Text('View demo application status'),
          ),
          const SizedBox(height: 12),
          const Text('No loan is approved, created or disbursed by this prototype.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: CredoraColors.muted)),
        ]),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({required this.label, required this.value});
  final String label, value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(color: CredoraColors.muted)),
      Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: CredoraColors.navy)),
    ]),
  );
}

class DemoStatusScreen extends StatelessWidget {
  const DemoStatusScreen({super.key, required this.language});
  final AppLanguage language;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(Copy.t('status', language))),
    body: Center(child: Padding(
      padding: const EdgeInsets.all(26),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.hourglass_empty_rounded, size: 64, color: CredoraColors.teal),
        const SizedBox(height: 16),
        const Text('Sample application created', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: CredoraColors.navy), textAlign: TextAlign.center),
        const SizedBox(height: 8),
        const Text('Status: DEMO ONLY\nThis status is not connected to a lender or credit bureau.', textAlign: TextAlign.center, style: TextStyle(color: CredoraColors.muted, height: 1.6)),
      ]),
    )),
  );
}
