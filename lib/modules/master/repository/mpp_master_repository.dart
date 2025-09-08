import 'dart:convert';
import 'package:kanha_bmc/data/api/api_urls.dart';
import 'package:kanha_bmc/data/network/base_api_services.dart';
import 'package:kanha_bmc/data/network/network_api_services.dart';
import 'package:kanha_bmc/modules/master/model/bmc_model.dart';

class MPPMasterRepository{
  final BaseApiServices _apiServices = NetworkApiServices();
  //MPPMasterModel? mppMasterModel;
  Future<dynamic> mppMasterApi(dynamic data, dynamic headers) async{
    try{
      print(
        "$data"
            "$headers"
            "${ApiUrls.getMasterData}"
      );
      dynamic response = await _apiServices.getPostApiResponse(ApiUrls.getMasterData, data, headers);
      final mppMasterData = json.decode(response.body);
      return mppMasterData;
    }catch(e){
      print("this is error $e");
      rethrow;
    }
  }
}