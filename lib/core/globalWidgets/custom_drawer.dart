import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:kanha_bmc/core/app_assets/app_assets.dart';
import 'package:kanha_bmc/localDatabase/shared_preferences.dart';
import 'package:kanha_bmc/modules/homeDashboard/view/dashboard.dart';
import 'package:kanha_bmc/modules/profile/view/profile.dart';
import 'package:kanha_bmc/res/colors.dart';
import '../../modules/master/view/master_homepage.dart';
import '../../modules/procurement/view/procurement_homepage.dart';
import '../../modules/reports/view/report_homepage.dart';
import '../../modules/settings/view/setting.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        double width = Get.width;
        double height = Get.height;

        return Drawer(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/bg_image.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                // Header section with logo
                Container(
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).padding.top + 20,
                    left: 0,
                    bottom: 10,
                  ),
                  alignment: Alignment.centerLeft,
                  child: Image.asset(
                    "assets/images/logo.png",
                    height: 70,
                    width: 120,
                    fit: BoxFit.contain,
                  ),
                ),

                // Main menu items
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      children: [
                        _buildDrawerItem(
                          icon: Icons.dashboard_outlined,
                          title: "Dashboard",
                          onTap: () {
                            Get.back();
                            Get.to(DashboardScreen());
                          },
                        ),
                        _buildDrawerItem(
                          icon: Icons.people_outline,
                          title: "Masters",
                          onTap: () {
                            Get.back();
                            Get.to(MasterHomepageScreen());
                          },
                        ),
                        _buildDrawerItem(
                          icon: Icons.shopping_cart_outlined,
                          title: "Procurement",
                          onTap: () {
                            Get.back();
                            Get.to(ProcurementHomepageScreen());
                          },
                        ),
                        _buildDrawerItem(
                          icon: Icons.description_outlined,
                          title: "Reports",
                          onTap: () {
                            Get.back();
                            Get.to(ReportsHomepageScreen());
                          },
                        ),
                        _buildDrawerItem(
                          icon: Icons.person_outline,
                          title: "Profile",
                          onTap: () {
                            Get.back();
                            Get.to(ProfileScreen());
                          },
                        ),

                        Spacer(), // Push bottom items to the bottom

                        // Bottom section with divider
                        Container(
                          width: double.infinity,
                          height: 1,
                          color: Colors.white,
                          margin: EdgeInsets.symmetric(vertical: 16),
                        ),

                        _buildDrawerItem(
                          icon: Icons.settings_outlined,
                          title: "Setting",
                          onTap: () {
                            Get.back();
                            Get.to(SettingsScreen());
                          },
                        ),
                        _buildDrawerItem(
                          icon: Icons.logout_outlined,
                          title: "Logout",
                          onTap: () {
                            SharedPrefHelper.clearAllData();
                          },
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: CustomColors.accentColor,
        size: 24,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
    );
  }
}
