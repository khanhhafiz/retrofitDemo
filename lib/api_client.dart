import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'busModel.dart'; // Import your data model

part 'api_client.g.dart'; // This file will be generated

@RestApi(baseUrl: "<YOUR_IP>") // Replace with your base URL
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST("buses/busGet")
  Future<dynamic> busGet();


  @POST("buses/busDelete")
  Future<dynamic> busDelete(@Body() Map<String, dynamic> body);

}