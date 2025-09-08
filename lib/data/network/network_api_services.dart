import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:kanha_bmc/data/network/base_api_services.dart';
import 'package:kanha_bmc/data/response/app_exceptions.dart';

class NetworkApiServices extends BaseApiServices{
  ///common function for get, post, patch, delete and multipart api calls
  @override
  ///get
  Future getGetApiResponse(String url, data, [dynamic headers]) async{
    dynamic responseJason;
    
    try{
      final response  = await http.get(
          Uri.parse(url),
          headers: headers
      );
      
      
      responseJason = returnResponse(response);
    }on SocketException{
      throw NoInternetException("No Internet Connection");
    }catch(e){
      throwError("$e");
    }
    return responseJason;
  }

  @override
  ///post
  Future getPostApiResponse(String url, data, [dynamic headers])async {
    dynamic responseJason;
    try{
      Response response  = await post(
          Uri.parse(url),
          body: data,
          headers: headers
      );
      responseJason = returnResponse(response);
    }on SocketException{
      throw NoInternetException("No Internet Connection");
    }catch (e){
      throwError("$e");
    }
    return responseJason;
  }

  @override
  ///patch
  Future getPatchApiResponse(String url, data, [dynamic headers])async {
    dynamic responseJason;
    try{
      Response response  = await patch(
          Uri.parse(url),
          body: data,
          headers: headers
      );
      responseJason = returnResponse(response);
      
      

      if (kDebugMode) {
        
        
      }
    }on SocketException{
      throw NoInternetException("No Internet Connection");
    }catch (e){
      throw FetchDataException("Error");
    }
    return responseJason;
  }

  @override
  ///delete
  Future getDeleteApiResponse(String url, data, [headers]) async{
    dynamic responseJason;
    try{
      Response response  = await delete(
          Uri.parse(url),
          body: data,
          headers: headers
      );
      responseJason = returnResponse(response);
      if (kDebugMode) {
      }
    }on SocketException{
      throw NoInternetException("No Internet Connection");
    }catch (e){
      throw FetchDataException("Error");
    }
    return responseJason;
  }

  @override
  ///multipart
  Future getPostMultipartResponse(String url, data, imageDataKey, image, [dynamic headers])async {
    dynamic responseJason;
    try{
      var uri = Uri.parse(url);
      var request = http.MultipartRequest('POST', uri);
      if (image != null){
        // File file = File(image!.path);
        // var stream = http.ByteStream(file.openRead());
        // stream.cast();
        // var length = await file.length();
        // var multipart = http.MultipartFile(
        //     imageDataKey,
        //     stream,
        //     length,
        //     filename: file.path.split('/').last
        // );

        request.files.add(await http.MultipartFile.fromPath('file', '${image.path}'));
      }
        request.headers.addAll(headers);
        //request.fields.addAll(data);
      Response response  = await http.Response.fromStream(await request.send());
      responseJason = returnResponse(response);
    }on SocketException{
      throw NoInternetException("No Internet Connection");
    }catch(e){
      throw FetchDataException("Error");
    }
    return responseJason;
  }


  ///error handling based on api status code
  dynamic returnResponse (http.Response response){
    switch(response.statusCode){
      case 200:
        dynamic responseJason = response;
        return responseJason;
      case 201:
        dynamic responseJason = response;
        return responseJason;
      case 400:
        throw BadRequestException("400");
      case 404:
        throw UnauthorisedException("404");
      case 401:
        throw UnauthorisedException("401");
      case 500:
        throw InternalServerException("500");
      case 501:
        throw InternalServerException("501");
      case 502:
        throw InternalServerException("502");
      case 504:
        throw InternalServerException("504");
      default:
        throw FetchDataException("Error");
    }
  }

  dynamic throwError (String? error){
    switch(error){
      case "400":
        throw BadRequestException("400");
      case "404":
        throw UnauthorisedException("404");
      case "401":
        throw UnauthorisedException("401");
      case "500":
        throw InternalServerException("500");
      case "501":
        throw InternalServerException("501");
      case "502":
        throw InternalServerException("502");
      case "504":
        throw InternalServerException("504");
      default:
        throw FetchDataException("Error");
    }
  }
}