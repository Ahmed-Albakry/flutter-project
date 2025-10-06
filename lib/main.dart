import 'package:flutter/material.dart';

void main() {
  runApp(const TasbeehApp());
}

class TasbeehApp extends StatelessWidget {
  const TasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Force RTL for Arabic layout
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تسبيح بسيط',
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: TasbeehHome(),
      ),
    );
  }
}

class TasbeehHome extends StatefulWidget {
  const TasbeehHome({super.key});

  @override
  State<TasbeehHome> createState() => _TasbeehHomeState();
}

class _TasbeehHomeState extends State<TasbeehHome> {
  // ثلاث عبارات افتراضية — تقدر تغيرهم لو حبّيت
  final List<String> phrases = ['سبحان الله', 'الحمد لله', 'الله أكبر'];
  static const int perPhrase = 33;

  int phraseIndex = 0; // عبارة حالية
  int counter = 0;     // عداد داخل العبارة
  int rounds = 0;      // عدد الدورات الكاملة (كل دورة = مرور على 3 عبارات)

  void increment() {
    setState(() {
      counter++;
      if (counter >= perPhrase) {
        // انتهت الـ33 للعبارة الحالية -> ننتقل للعبارة التالية
        counter = 0;
        phraseIndex = (phraseIndex + 1) % phrases.length;
        // لو رجعنا للبداية فزِّدنا عدد الدورات
        if (phraseIndex == 0) rounds++;
      }
    });
  }

  void resetCurrent() {
    setState(() {
      counter = 0;
    });
  }

  void resetAll() {
    setState(() {
      counter = 0;
      phraseIndex = 0;
      rounds = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String currentPhrase = phrases[phraseIndex];
    final String nextPhrase = phrases[(phraseIndex + 1) % phrases.length];

    return Scaffold(
      appBar: AppBar(
        title: const Text('تسبيح'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'إعادة كل شيء',
            icon: const Icon(Icons.refresh),
            onPressed: resetAll,
          )
        ],
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: increment,         
        child: SafeArea(
          child: Center(
            child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 8),
              Text(
                currentPhrase,
                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                '$counter / $perPhrase',
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              Text(
                'التالي: $nextPhrase',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              const SizedBox(height: 24),
              Text('عدد الدورات المكتملة: $rounds', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 40),
            ],
          ),
          )
        ),
      ),
    );
  }
}