import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:kanha_bmc/data/api/api_urls.dart';
import 'package:kanha_bmc/localDatabase/kanha_db.dart';
import 'package:kanha_bmc/modules/master/repository/route_master_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RouteMasterController extends GetxController {
  var isLoading = true.obs;
  var ruteData = <Map<String, dynamic>>[].obs;

  final KanhaDBHelper _kanhaDBHelper = KanhaDBHelper.instance;
  final routeMasterRepository = RouteMasterRepository();

  @override
  void onInit() {
    super.onInit();
    initializeRateData();
  }

  Future<void> initializeRateData() async {
    isLoading.value = true;
    try {
      final data = await fetchLocalData();
      ruteData.assignAll(data);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchData()async{
    isLoading.value = true;

    final pref = await SharedPreferences.getInstance();
    var userCode = pref.getString('userCode');
    var username = pref.getString('username');

    final body = json.encode({
      "deviceid": username ?? '',
      "usrcode": userCode ?? '',
      "requests": "RouteDetails"
    });

    final headers = {"Content-Type": "application/json"};

    routeMasterRepository.routeMasterApi(body, headers).then((value) async {
      isLoading.value = false;
      if(value['responseStatus'] == 200){
        final tableData = List<Map<String, dynamic>>.from(
          value['responseData']['table'],
        );

        print(" Route data hai $tableData");

        await insertData(tableData);

        ruteData.assignAll(await fetchLocalData());

      }else{
        Get.snackbar('Error', 'Failed to fetch data');
      }

    }).onError((error, stackTrace){
      isLoading.value = false;
      Get.snackbar('Error', 'Something went wrong');
    });
  }

  // Future<void> fetchData() async {
  //   final pref = await SharedPreferences.getInstance();
  //   var userCode = pref.getString('userCode');
  //   var username = pref.getString('username');
  //
  //   isLoading.value = true;
  //
  //   final url = Uri.parse(ApiUrls.getMasterData);
  //   final body = {
  //     "deviceid": username ?? '',
  //     "usrcode": userCode ?? '',
  //     "requests": "RouteDetails"
  //   };
  //
  //   try {
  //     final response = await http.post(
  //       url,
  //       headers: {"Content-Type": "application/json"},
  //       body: json.encode(body),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final responseData = json.decode(response.body);
  //       final tableData = List<Map<String, dynamic>>.from(
  //         responseData['responseData']['table'],
  //       );
  //
  //       print(" Route data hai $tableData");
  //
  //       await insertData(tableData);
  //
  //       ruteData.assignAll(await fetchLocalData());
  //     } else {
  //       Get.snackbar('Error', 'Failed to fetch data');
  //     }
  //   } catch (e) {
  //     Get.snackbar('Error', 'Something went wrong');
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> insertData(List<Map<String, dynamic>> ruteMasterData) async {
    final db = await _kanhaDBHelper.database;

    // Clear existing data before inserting new data
    await db.delete('ruteMaster');

    for (var ruteMasters in ruteMasterData) {
      await db.insert('ruteMaster', ruteMasters);
    }
  }

  Future<List<Map<String, dynamic>>> fetchLocalData() async {
    final db = await _kanhaDBHelper.database;
    return await db.query('ruteMaster');
  }
}
