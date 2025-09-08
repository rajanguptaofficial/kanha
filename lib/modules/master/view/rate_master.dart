import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kanha_bmc/res/colors.dart';

class RateMasterScreen extends StatelessWidget {
  RateMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = Get.width;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: CustomColors.appColor,
          title: const Text(
            "Rate Master",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
        body: OrientationBuilder(
          builder: (context, orientation) {
            return Obx(() {
              if (1 == 1) {
                return const Center(child: CircularProgressIndicator());
              }
              if (1 == 2) {
                return const Center(child: Text("No Data Found"));
              }

              return Padding(
                padding: EdgeInsets.all(width * 0.04),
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
      columnSpacing: 12,
      dataRowMinHeight: 20,
      dataRowMaxHeight: 40,
      headingRowHeight: 33,
      columns: const [
        DataColumn(label: Text('Rate Code')),
        DataColumn(label: Text('Rate Desc')),
        DataColumn(label: Text('Effective Date')),
        DataColumn(label: Text('Effective Shift')),
      ],
      rows: List.generate(10, (index) {
        final data = [];
        final isGrey = index % 2 == 0;
        return DataRow(
          color:
              WidgetStateProperty.all(isGrey ? Colors.white : Colors.grey[200]),
          cells: [
            DataCell(Center(child: Text("102"))),
            DataCell(Center(child: Text("description new"))),
            DataCell(Center(child: Text("12/05/23"))),
            DataCell(Center(child: Text("M"))),
          ],
        );
      }),
    );
  }
}
