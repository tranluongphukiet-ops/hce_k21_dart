import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/bai_viet.dart';
import '../models/nguoi_dung.dart';

Future<List<NguoiDung>> taiDanhSachNguoiDung() async {
  final response = await http
      .get(Uri.parse('https://jsonplaceholder.typicode.com/users'))
      .timeout(const Duration(seconds: 5)); // Áp dụng bài tập 3

  if (response.statusCode != 200) {
    throw Exception('Lỗi tải dữ liệu: Mã HTTP ${response.statusCode}');
  }

  final List<dynamic> duLieuJson = jsonDecode(response.body);
  return duLieuJson.map((item) => NguoiDung.fromJson(item)).toList();
}
Future<List<BaiViet>> taiDanhSachBaiViet() async {
  final response = await http
      .get(Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=15'))
      .timeout(const Duration(seconds: 5)); // Bài tập 3: Thêm timeout 5 giây

  if (response.statusCode != 200) {
    throw Exception('Lỗi tải dữ liệu: Mã HTTP ${response.statusCode}');
  }

  final List<dynamic> duLieuJson = jsonDecode(response.body);
  return duLieuJson.map((item) => BaiViet.fromJson(item)).toList();
}