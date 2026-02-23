import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart'; 
import '../models/takjil_model.dart';

class TakjilProvider {
  final Dio _dio = Dio();

  Future<List<Takjil>> fetchTakjil() async {
    try {
      final response = await _dio.get('https://www.themealdb.com/api/json/v1/1/filter.php?c=Dessert');
      
      if (response.statusCode == 200) {
        List data = response.data['meals'];
        return data.map((item) => Takjil.fromJson(item)).toList();
      } else {
        return [];
      }
    } catch (e) {
      debugPrint("Error saat ambil data: ${e.toString()}");
      return [];
    }
  }
}