import 'dart:convert';
import 'package:kanha_bmc/data/api/api_urls.dart';
import 'package:kanha_bmc/data/network/base_api_services.dart';
import 'package:kanha_bmc/data/network/network_api_services.dart';
import 'package:kanha_bmc/modules/master/model/bmc_model.dart';

class BmcMasterRepository{
  final BaseApiServices _apiServices = NetworkApiServices();
  //BmcMasterModel? bmcMasterModel;
  Future<dynamic> bmcMasterApi(dynamic data, dynamic headers) async{
    try{
      dynamic response = await _apiServices.getPostApiResponse(ApiUrls.getMasterData, data, headers);
      final bmcMasterData = json.decode(response.body);
      return bmcMasterData;
    }catch(e){
      print("this is error $e");
      rethrow;
    }
  }
}