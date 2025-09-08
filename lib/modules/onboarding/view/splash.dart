import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kanha_bmc/localDatabase/shared_preferences.dart';
import 'package:kanha_bmc/modules/onboarding/view/login.dart';
import 'package:kanha_bmc/modules/homeDashboard/view/dashboard.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _attemptAutoLogin();
  }

  Future<void> _attemptAutoLogin() async {
    bool isLoggedIn = await SharedPrefHelper.hasLoginData();
    Future.delayed(const Duration(seconds: 5), () {
      if (isLoggedIn) {
        Get.off(() => DashboardScreen());
      } else {
        Get.off(() => LoginScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: OrientationBuilder(
          builder: (context, orientation) {
            bool isLandscape = orientation == Orientation.landscape;
            return Stack(
              children: <Widget>[
                SizedBox(
                  width: Get.width,
                  height: Get.height,
                  child: Image.asset(
                    'assets/images/bg_image.png',
                    fit: BoxFit.cover,
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        height:
                            isLandscape ? Get.height * 0.4 : Get.height * 0.2,
                        width: isLandscape ? Get.width * 0.5 : null,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
