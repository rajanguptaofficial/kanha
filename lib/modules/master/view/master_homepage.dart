import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kanha_bmc/core/globalWidgets/custom_app_bar.dart';
import 'package:kanha_bmc/modules/master/view/bmc_master.dart';
import 'package:kanha_bmc/modules/master/view/member_master.dart';
import 'package:kanha_bmc/modules/master/view/mpp_master.dart';
import 'package:kanha_bmc/modules/master/view/rate_check.dart';
import 'package:kanha_bmc/modules/master/view/rate_master.dart';
import 'package:kanha_bmc/modules/master/view/route_master.dart';

class MasterHomepageScreen extends StatefulWidget {
  const MasterHomepageScreen({super.key});

  @override
  State<MasterHomepageScreen> createState() => _MasterHomepageScreenState();
}

class _MasterHomepageScreenState extends State<MasterHomepageScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: const CustomAppBar(
          title: 'Masters',
        ),
        body: OrientationBuilder(
          builder: (context, orientation) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // First row
                    Row(
                      children: [
                        Expanded(
                          child: _buildCard(
                            title: 'BMC Master',
                            imagePath: "assets/icons/bmc_collection.png",
                            onTap: () {
                              Get.to(() => BmcMasterScreen());
                            },
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _buildCard(
                            title: 'MPP Master',
                            imagePath: "assets/icons/tank.png",
                            onTap: () {
                              Get.to(() => MppMasterScreen());
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // Second row
                    Row(
                      children: [
                        Expanded(
                          child: _buildCard(
                            title: 'Route\nMaster',
                            imagePath: "assets/icons/truck.png",
                            onTap: () {
                              Get.to(() => RouteMasterScreen());
                            },
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _buildCard(
                            title: 'Member\nMaster',
                            imagePath: "assets/icons/member.png",
                            onTap: () {
                              Get.to(() => MemberMasterScreen());
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // Third row
                    Row(
                      children: [
                        Expanded(
                          child: _buildCard(
                            title: 'Rate Master',
                            imagePath: "assets/icons/rate_rs.png",
                            onTap: () {
                              Get.to(() => RateMasterScreen());
                            },
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _buildCard(
                            title: 'Rate Check',
                            imagePath: "assets/icons/rate_check.png",
                            onTap: () {
                              Get.to(() => RateCheckScreen());
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 85,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(width: 8),
            Container(
              width: 48,
              height: 48,
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
