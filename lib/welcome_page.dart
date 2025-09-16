import 'package:flutter/material.dart';
import 'package:flutter_application_wallet/sign_in.dart';

void main() {
  runApp(const WelcomePage());
}

/// App Root
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Payments Onboarding',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins', // اختياري لو مفعّل الخط
        scaffoldBackgroundColor: const Color.fromARGB(255, 21, 22, 31),
        //Color(0xFF12131A), // خلفية داكنة
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1663FF),
          brightness: Brightness.dark,
        ),
      ),
      home: const OnboardingScreen(),
    );
  }
}

/// بيانات كل صفحة (صورة + عنوان + وصف)
class OnboardData {
  final String image;
  final String title;
  final String subtitle;

  const OnboardData({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

/// شاشة الأون-بوردينج (3 صفحات)
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  final pages = const <OnboardData>[
    OnboardData(
      image: 'assets/img/wallet1.png',
      title: 'Fastest Payment in the world',
      subtitle:
          'Integrate multiple payment methods to help you speed up the process quickly',
    ),
    OnboardData(
      image: 'assets/img/wallet2.png',
      title: 'Secure & Reliable',
      subtitle:
          'Advanced protection, 2FA, and instant alerts keep your money safe 24/7',
    ),
    OnboardData(
      image: 'assets/img/wallet3.png',
      title: 'Analytics that matter',
      subtitle:
          'Track revenue, payouts, and conversion rates with real-time charts',
    ),
  ];

  void _next() {
    if (_index < pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      // آخر صفحة — عدّل هنا حسب اللي تحب تعمله بعد Finish
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const SignIn()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = pages[_index];
    final media = MediaQuery.of(context);
    final isLast = _index == pages.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // المنطقة العلوية للصورة (بنسبة كبيرة من الارتفاع)
              Expanded(
                flex: 6,
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: AspectRatio(
                      aspectRatio: 9 / 11,
                      child: PageView.builder(
                        controller: _controller,
                        itemCount: pages.length,
                        onPageChanged: (i) => setState(() => _index = i),
                        itemBuilder: (_, i) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // الصورة في النص وحجمها مظبوط
                              SizedBox(
                                height:
                                    MediaQuery.of(context).size.height *
                                    0.4, // 40% من ارتفاع الشاشة
                                child: Image.asset(
                                  pages[i].image,
                                  fit: BoxFit.contain, // يحافظ على تناسب الصورة
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // مؤشر الصفحات (دوتس)
              _DotsIndicator(length: pages.length, index: _index),

              const SizedBox(height: 18),

              // العنوان
              Text(
                data.title,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.25,
                ),
              ),

              const SizedBox(height: 16),

              // الوصف
              Text(
                data.subtitle,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: Colors.white.withOpacity(0.72),
                ),
              ),

              const Spacer(),

              // الزر
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1663FF),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                    textStyle: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: Text(
                    isLast ? 'Finish' : (_index == 0 ? 'Next' : 'Continue'),
                  ),
                ),
              ),

              SizedBox(height: media.padding.bottom + 18),
            ],
          ),
        ),
      ),
    );
  }
}

/// ويدجت مؤشر الصفحات (الدوتس)
class _DotsIndicator extends StatelessWidget {
  final int length;
  final int index;

  const _DotsIndicator({required this.length, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (i) {
        final isActive = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: isActive ? 34 : 8,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF1663FF)
                : Colors.white.withOpacity(0.24),
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }),
    );
  }
}
