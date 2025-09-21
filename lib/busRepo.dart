import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:retrofitdemo/api_client.dart';
import 'package:retrofitdemo/busModel.dart';

class BusRepo {
  final ApiClient _apiClient;

  BusRepo() : _apiClient = ApiClient(Dio());

  Future<dynamic> fetchUsers() async {
    try {
      var data = await _apiClient.busGet();
      print("YER: $data");
      // data = json.decode(data.toString());
      print("Y: ${data["recordList"]}");
      return json.decode(data["recordList"]);
    } catch (e) {
      debugPrint("Exception: $e");
    }
  }


  Future deleteBus({required int id}) async {
    try {
      await _apiClient.busDelete({"id": id});
    } catch (e) {
      debugPrint("Exception: $e");
    }
  }
}
