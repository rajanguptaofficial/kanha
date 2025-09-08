import 'dart:convert';
import 'package:kanha_bmc/data/api/api_urls.dart';
import 'package:kanha_bmc/data/network/base_api_services.dart';
import 'package:kanha_bmc/data/network/network_api_services.dart';
import 'package:kanha_bmc/modules/master/model/bmc_model.dart';

class LoginRepository{
  final BaseApiServices _apiServices = NetworkApiServices();
  //LoginModel? loginModel;
  Future<dynamic> loginApi(dynamic data, dynamic headers) async{
    try{
      dynamic response = await _apiServices.getPostApiResponse(ApiUrls.login, data, headers);
      final loginData = json.decode(response.body);
      return loginData;
    }catch(e){
      print("this is error $e");
      rethrow;
    }
  }
}