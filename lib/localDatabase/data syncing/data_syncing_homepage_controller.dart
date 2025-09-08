import 'package:get/get.dart';
import 'package:kanha_bmc/modules/master/controllers/bmc_master_controller.dart';
import 'package:kanha_bmc/modules/master/controllers/member_master_controller.dart';
import 'package:kanha_bmc/modules/master/controllers/mpp_master_controller.dart';
import 'package:kanha_bmc/modules/master/controllers/rate_check_controller.dart';
import 'package:kanha_bmc/modules/homeDashboard/view/dashboard.dart';
import 'package:kanha_bmc/modules/master/controllers/rate_master_controller.dart';
import 'package:kanha_bmc/modules/master/controllers/route_master_controller.dart';

class DataSyncingHomepageScreenController extends GetxController {
  RxBool isLoading = true.obs;
  final BmcMasterController bmcMasterController =
      Get.put(BmcMasterController());
  final MemberMasterController memberMasterController =
      Get.put(MemberMasterController());
  final MppMasterController mppMasterController =
      Get.put(MppMasterController());
  final RateCheckMasterController rateCheckMasterController =
      Get.put(RateCheckMasterController());
  final RateMasterController rateMasterController =
      Get.put(RateMasterController());
  final RouteMasterController ruteController = Get.put(RouteMasterController());

  Future<void> afterSyncing() async {
    await Future.delayed(const Duration(seconds: 15));
    isLoading.value = false;
    Get.off(DashboardScreen());
  }

  @override
  void onInit() {
    super.onInit();
    Future.wait([
      bmcMasterController.fetchData(),
      mppMasterController.fetchData(),
      ruteController.fetchData()
    ]).then((_) {
      afterSyncing();
    });
  }
}
