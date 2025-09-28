import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ikotech/src/common/utils/constant.dart';
import 'package:ikotech/src/common/utils/functions.dart';
import 'package:ikotech/src/data/api/splash_setting_Api.dart';
import 'dart:async';
import 'package:package_info_plus/package_info_plus.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   String _localVersion = '';
//   String _splashImageUrl = '';
//   Color _backgroundColor = Colors.white;
//   bool _dataLoaded = false;

//   @override
//   void initState() {
//     super.initState();
//     _initializeSplash();
//   }

//   Future<void> _initializeSplash() async {
//     final stopwatch = Stopwatch()..start();

//     await _getAppVersion();
//     await _fetchSplashData();

//     final elapsed = stopwatch.elapsed;
//     const minDisplayTime = Duration(seconds: 2);

//     if (elapsed < minDisplayTime) {
//       await Future.delayed(minDisplayTime - elapsed);
//     }

//     _navigateToHome();
//   }

//   Future<void> _getAppVersion() async {
//     final packageInfo = await PackageInfo.fromPlatform();
//     _localVersion = packageInfo.version;
//   }

//   Future<void> _fetchSplashData() async {
//     try {
//       final response = await SplashSetting.settingMethodApi();
//       final jsonData = jsonDecode(response);
//       final data = jsonData['data'] ?? {};

//       final logo = data['mobile_logo'] as String? ?? '';
//       // final nameComapny = data['display_company_name'] as String? ?? Constant.companyName;
//       final bgColorHex = data['background_theme_color'] as String? ?? '#FFFFFF';
//       final textColorHex = data['text_color'] as String? ?? '#000000';
//       getLog(data['mobile_banner'], "mobile_banner");
//       final homeBanner = data['mobile_banner'];

//       if (homeBanner != null && homeBanner is List) {
//         Constant.bannerImages = [
//           ...List<String>.from(homeBanner.whereType<String>()),
//         ];
//       }else{
//         Constant.bannerImages=[homeBanner];
//       }
//       // Constant.bannerImages = homeBanner;
//       Constant.companyLogo = logo;
//       Constant.backgroundThemeColor = bgColorHex;
//       Constant.textColour = textColorHex;
//       // Constant.companyHomeBanner = homeBanner;

//       setState(() {
//         _splashImageUrl = logo;
//         _backgroundColor = FunctionsUtils.hexToColor(bgColorHex);
//         _dataLoaded = true;
//       });
//     } catch (e) {
//       print('Splash data error: $e');
//       // Fallback defaults
//       Constant.companyLogo = '';
//       Constant.backgroundThemeColor = '#FFFFFF';
//       Constant.textColour = '#000000';

//       setState(() {
//         _splashImageUrl = '';
//         _backgroundColor = Colors.white;
//         _dataLoaded = true;
//       });
//     }
//   }

//   void _navigateToHome() {
//     context.go('/welcomeScreen');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _backgroundColor,
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           Center(
//             child: _dataLoaded
//                 ? FunctionsUtils.buildCachedImage(
//                     _splashImageUrl,
//                     width: MediaQuery.of(context).size.width * 0.5,
//                     fit: BoxFit.contain,
//                   )
//                 : const CupertinoActivityIndicator(radius: 20),
//           ),
//           Positioned(
//             bottom: 40,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: Text(
//                 'Version $_localVersion',
//                 style: const TextStyle(color: Colors.black87, fontSize: 14),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  String _localVersion = '';
  String _splashImageUrl = '';
  Color _backgroundColor = Colors.white;
  bool _dataLoaded = false;

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeSplash();
  }

  void _initializeAnimations() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // First small -> normal -> huge zoom out
    _scaleAnimation = TweenSequence([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.6, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 20.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 60,
      ),
    ]).animate(_controller);

    // Fade in at start, fade out when zooming
    _fadeAnimation = TweenSequence([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.0, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 60,
      ),
    ]).animate(_controller);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _navigateToHome();
      }
    });
  }

  Future<void> _initializeSplash() async {
    await _getAppVersion();
    await _fetchSplashData();

    // Start animation
    _controller.forward();
  }

  Future<void> _getAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    _localVersion = packageInfo.version;
  }

  Future<void> _fetchSplashData() async {
    try {
      final response = await SplashSetting.settingMethodApi();
      final jsonData = jsonDecode(response);
      final data = jsonData['data'] ?? {};

      final logo = data['mobile_logo'] as String? ?? '';
      final bgColorHex = data['background_theme_color'] as String? ?? '#FFFFFF';
      final textColorHex = data['text_color'] as String? ?? '#000000';

      final homeBanner = data['mobile_banner'];
      if (homeBanner != null && homeBanner is List) {
        Constant.bannerImages = [
          ...List<String>.from(homeBanner.whereType<String>()),
        ];
      } else {
        Constant.bannerImages = [homeBanner];
      }

      Constant.companyLogo = logo;
      Constant.backgroundThemeColor = bgColorHex;
      Constant.textColour = textColorHex;

      setState(() {
        _splashImageUrl = logo;
        _backgroundColor = FunctionsUtils.hexToColor(bgColorHex);
        _dataLoaded = true;
      });
    } catch (e) {
      print('Splash data error: $e');

      Constant.companyLogo = '';
      Constant.backgroundThemeColor = '#FFFFFF';
      Constant.textColour = '#000000';

      setState(() {
        _splashImageUrl = '';
        _backgroundColor = Colors.white;
        _dataLoaded = true;
      });
    }
  }

  void _navigateToHome() {
    context.go('/welcomeScreen');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: _dataLoaded && _splashImageUrl.isNotEmpty
                ? AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _scaleAnimation.value,
                        child: Opacity(
                          opacity: _fadeAnimation.value,
                          child: FunctionsUtils.buildCachedImage(
                            _splashImageUrl,
                            width: MediaQuery.of(context).size.width * 0.5,
                            fit: BoxFit.contain,
                          ),
                        ),
                      );
                    },
                  )
                : const CupertinoActivityIndicator(radius: 20),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Version $_localVersion',
                style: const TextStyle(color: Colors.black87, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
