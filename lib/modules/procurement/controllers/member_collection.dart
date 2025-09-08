import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:kanha_bmc/localDatabase/kanha_db.dart';

import '../../master/controllers/rate_check_controller.dart';

class MemberCollectionController extends GetxController {
  final controller2 = Get.put(RateCheckMasterController());
  final KanhaDBHelper _kanhaDBHelper = KanhaDBHelper.instance;

  var isLoading = true.obs;
  var memberCollData = <Map<String, dynamic>>[].obs;

  var currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;
  var currentTime = DateFormat('HH:mm').format(DateTime.now()).obs;
  var timeShift = ''.obs;
  var membercode = ''.obs;
  var memberName = ''.obs;

  var memberSocCode = ''.obs;
  var mppCode = ''.obs;

  var milkType = ''.obs;
  var qty = ''.obs;
  var fat = ''.obs;
  var snf = ''.obs;
  var rate = ''.obs;
  var amountValue = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    Future.wait([_initializeDateAndTimeShift()]).then((_) {
      initializeMemberCollData();
    });
  }

  Future<void> initializeMemberCollData() async {
    try {
      final timeShiftFilter = timeShift.value == "Morning" ? "M" : "E";

      final data = await fetchLocalData(
        date: currentDate.value.toString(),
        shift: timeShiftFilter,
      );

      memberCollData.assignAll(data);
    } catch (e) {
      print("Error while initializing member collection data: $e");
    } finally {}
  }

  Future<List<Map<String, dynamic>>> fetchLocalData({
    required String date,
    required String shift,
  }) async {
    final db = await _kanhaDBHelper.database;

    final filteredData = await db.query(
      'memberCollection', // Table name
      where: 'collection_date = ? AND shift_code = ?', // Filter condition
      whereArgs: [date, shift], // Filter values
    );
    qty.value = "";

    print(filteredData);
    return filteredData;
  }

  void calculateAmountValue() {
    double rateValue = double.tryParse(rate.value) ?? 0.0;
    double qtyValue = double.tryParse(qty.value) ?? 0.0;

    amountValue.value = rateValue * qtyValue;
  }

  Future _initializeDateAndTimeShift() async {
    DateTime now = await DateTime.now();

    int currentHour = now.hour;
    timeShift.value = currentHour < 12 ? 'Morning' : 'Evening';
  }

  void refreshDateAndTimeShift() {
    _initializeDateAndTimeShift();
  }

  void fetchMemberNameDetails(String otherCode) async {
    try {
      final db = await KanhaDBHelper.instance.database;

      final result = await db.query(
        'memberMaster',
        where: 'otherCode = ?',
        whereArgs: [otherCode],
      );

      if (result.isNotEmpty) {
        memberName.value = result.first['firstName'] as String;
        memberSocCode.value = result.first['socCode'].toString();

        final getMppCode = await db.query(
          'mppMaster',
          columns: ['code'],
          where: 'socCode = ?',
          whereArgs: [memberSocCode.value.toString()],
        );
        mppCode.value = getMppCode.first['code'] as String;
      } else {
        memberName.value = '';
      }
    } catch (e) {
      memberName.value = 'Error fetching member details';
      print('Error fetching member details: $e');
    }
  }

  Future<void> fetchOtherCodeByFirstName(String memberName) async {
    try {
      final db = await KanhaDBHelper.instance.database;

      final result = await db.query(
        'memberMaster',
        // columns: ['otherCode'],
        where: 'firstName = ?',
        whereArgs: [memberName],
      );

      if (result.isNotEmpty) {
        membercode.value = result.first['otherCode'] as String;

        print('Other Code: $membercode.value');

        memberSocCode.value = result.first['socCode'].toString();

        final getMppCode = await db.query(
          'mppMaster',
          columns: ['code'], // Assuming 'code' is the mpp name column
          where: 'socCode = ?',
          whereArgs: [memberSocCode.value.toString()],
        );
        mppCode.value = getMppCode.first['code'] as String;
      } else {
        print('No record found for firstName: ${membercode.value}');
        membercode.value = '';
      }
    } catch (e) {
      // Handle any database or query errors
      membercode.value = 'Error fetching code details';
      print('Error fetching member details: $e');
    }
  }

  void clearCollections() {
    membercode.value = '';
    memberName.value = '';
    qty.value = '';
    rate.value = '0.0';
    amountValue.value = 0.0;
    fat.value = '';
    snf.value = '';
    rate.value = '';
  }

  Future<void> saveEntry() async {
    milkType.value = await controller2.updateSelectedMilkType(milkType.value);

    final entry = {
      'farmer_collection_main_id': "",
      'collection_date': currentDate.value.toString(),

      /// current Date
      'mpp_code': mppCode.value.toString(),

      /// mpp table  "othercode"
      'shift_code': timeShift.value == "Morning" ? "M" : "E",

      ///ask
      'member_code': membercode.value.toString(),
      'member_name': memberName.value.toString(),
      'milk_type_code': milkType.value.toString(),
      'milk_quality_type_code': "",
      'sample_no': "",

      /// sift by incremental
      'fat': fat.value.toString(),
      'snf': snf.value.toString(),
      'clr': "",
      'rate': rate.value.toString(),
      'amount': amountValue.value.toString(),
      'qty': qty.value.toString(),
      'is_qty_auto': "true",

      ///  true
      'is_quality_auto': "true",

      /// true
      'quality_sample_time': currentTime.value.toString(),

      ///  /// current time
      'is_sync': "false", // false
      'collectionType': "Farmer",

      /// Farmer
      'can': "" // 0
    };

    // Insert the entry into the database
    await insertData([entry]);
  }

  Future<void> insertData(List<Map<String, dynamic>> entries) async {
    final db = await _kanhaDBHelper.database;

    try {
      int? sampleNo;
      final result = await db.rawQuery('''
      SELECT sample_no
      FROM memberCollection
      WHERE collection_date = ? AND shift_code = ?
      ORDER BY sample_no DESC
      LIMIT 1
    ''', [currentDate.value, timeShift.value == "Morning" ? "M" : "E"]);

      if (result.isNotEmpty) {
        sampleNo = (result.first['sample_no'] as int?) ?? 0;
        sampleNo++;
      } else {
        sampleNo = 1;
      }

      await db.transaction((txn) async {
        for (var entry in entries) {
          entry['sample_no'] = sampleNo.toString();
          await txn.insert('memberCollection', entry);
        }
      });
      // Show success message
      Get.snackbar(
        'Success',
        'Data saved successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      print("Data successfully inserted.");
    } catch (e) {
      print('Error inserting data: $e');
      rethrow;
    }

    controller2.fat.value = "";
    controller2.snf.value = "";
    controller2.rtpl.value = "";
    clearCollections();

    await initializeMemberCollData();
  }
}
