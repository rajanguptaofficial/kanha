import 'dart:convert';
import 'package:kanha_bmc/data/api/api_urls.dart';
import 'package:kanha_bmc/data/network/base_api_services.dart';
import 'package:kanha_bmc/data/network/network_api_services.dart';
import 'package:kanha_bmc/modules/master/model/bmc_model.dart';

class ProfileRepository{
  final BaseApiServices _apiServices = NetworkApiServices();
  //ProfileModel? profileModel;
  Future<dynamic> profileApi(dynamic data, dynamic headers) async{
    try{
      dynamic response = await _apiServices.getPostApiResponse(ApiUrls.getMasterData, data, headers);
      final profileData = json.decode(response.body);
      return profileData;
    }catch(e){
      print("this is error $e");
      rethrow;
    }
  }
}