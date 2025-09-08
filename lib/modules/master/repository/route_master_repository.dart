import 'dart:convert';
import 'package:kanha_bmc/data/api/api_urls.dart';
import 'package:kanha_bmc/data/network/base_api_services.dart';
import 'package:kanha_bmc/data/network/network_api_services.dart';
import 'package:kanha_bmc/modules/master/model/bmc_model.dart';

class RouteMasterRepository{
  final BaseApiServices _apiServices = NetworkApiServices();
  //RouteMasterModel? routeMasterModel;
  Future<dynamic> routeMasterApi(dynamic data, dynamic headers) async{
    try{
      dynamic response = await _apiServices.getPostApiResponse(ApiUrls.getMasterData, data, headers);
      final routeMasterData = json.decode(response.body);
      return routeMasterData;
    }catch(e){
      print("this is error $e");
      rethrow;
    }
  }
}