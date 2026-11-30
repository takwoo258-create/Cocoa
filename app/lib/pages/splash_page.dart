import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/global.dart';
import '../core/theme.dart';
import '../widgets/paper.dart';
import 'app_entry.dart';
import 'login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  Future<void> _run() async {
    final AppState state = AppScope.read(context);
    int ticks = 0;
    while (state.booting && ticks < 375) {
      await Future<void>.delayed(const Duration(milliseconds: 80));
      ticks++;
    }
    if (!mounted) return;
    if (state.booting) {
      showToast('连接服务超时，请检查服务地址或网络', isError: true);
    }
    if (!state.loggedIn) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const LoginPage()),
      );
      return;
    }
    await enterApp(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PaperBackground(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Transform.rotate(
                    angle: -0.03,
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: AppColors.cocoa,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: AppColors.paperWhite, width: 4),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: AppColors.ink.withAlpha(36),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: AppColors.paperWhite,
                        size: 44,
                      ),
                    ),
                  ),
                  const Positioned(
                    top: -8,
                    left: 16,
                    child: WashiTape(color: AppColors.tapeRose, width: 64, angle: -0.08),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'Cocoa',
                style: serifStyle(size: 32, weight: FontWeight.w800, letterSpacing: 3),
              ),
              const SizedBox(height: 8),
              Text(
                '把日常的温柔，慢慢讲给你听',
                style: serifStyle(size: 12.5, weight: FontWeight.w400, color: AppColors.inkSoft, letterSpacing: 2),
              ),
              const SizedBox(height: 32),
              const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.cocoa,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
