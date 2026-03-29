
import 'package:dio/dio.dart';
import 'package:first_flutter_project/core/network/dio_client.dart';

class DashboardService {

  final DioClient _dioClient = DioClient();

  Future<List<dynamic>> getSummaryTransactions() async {
    try {
      Response response = await _dioClient.get("products");
      return response.data['products'];
    }
    catch ( e ) {
      return [];
    }
  }
}