import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kanha_bmc/modules/master/controllers/route_master_controller.dart';
import 'package:kanha_bmc/res/colors.dart';

class RouteMasterScreen extends StatelessWidget {
  final RouteMasterController controller = Get.put(RouteMasterController());
  RouteMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = Get.width;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: CustomColors.appColor,
          title: const Text(
            "Route Master",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
        body: OrientationBuilder(
          builder: (context, orientation) {
            return Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.ruteData.isEmpty) {
                return const Center(child: Text("No Data Found"));
              }

              return Padding(
                padding: EdgeInsets.symmetric(vertical: 1),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SingleChildScrollView(
                      scrollDirection: Axis.vertical, child: buildDataTable()),
                ),
              );
            });
          },
        ),
      ),
    );
  }

  Widget buildDataTable() {
    return DataTable(
      headingRowColor: WidgetStateProperty.all(CustomColors.appColor),
      headingTextStyle:
          const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      columns: const [
        DataColumn(label: Text('S. No')),
        DataColumn(label: Text('Route Name')),
        DataColumn(label: Text('Route Code')),
        DataColumn(label: Text('BMC Code')),
      ],
      rows: List.generate(controller.ruteData.length, (index) {
        final data = controller.ruteData[index];
        final isGrey = index % 2 == 0;
        return DataRow(
          color:
              WidgetStateProperty.all(isGrey ? Colors.white : Colors.grey[200]),
          cells: [
            DataCell(Center(child: Text("${index + 1}."))),
            DataCell(Center(child: Text("${data['rtName']}"))),
            DataCell(Center(child: Text("${data['rtCode']}"))),
            DataCell(Center(child: Text("${data['cntCode']}"))),
          ],
        );
      }),
    );
  }
}
