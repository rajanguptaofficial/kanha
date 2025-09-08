import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'data_syncing_homepage_controller.dart';

class DataSyncingHomepageScreen extends StatefulWidget {
  const DataSyncingHomepageScreen({super.key});

  @override
  State<DataSyncingHomepageScreen> createState() =>
      _DataSyncingHomepageScreenState();
}

class _DataSyncingHomepageScreenState extends State<DataSyncingHomepageScreen> {
  final DataSyncingHomepageScreenController controller =
      Get.put(DataSyncingHomepageScreenController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  CupertinoActivityIndicator(),
                  SizedBox(height: 22),
                  Text("Data Syncing...",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            );
          } else {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Data Syncing Completed!",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            );
          }
        }),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(Get.width * 0.02),
          child: const Text(
            '© KMTEPL | App Version-1.0 | 23 Aug 2025',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.black),
          ),
        ),
      ),
    );
  }
}
