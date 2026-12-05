import 'package:flutter/material.dart';
import 'models/nguoi_dung.dart';
import 'services/api_service.dart';

class TrangNguoiDung extends StatefulWidget {
  const TrangNguoiDung({super.key});
  @override
  State<TrangNguoiDung> createState() => _TrangNguoiDungState();
}

class _TrangNguoiDungState extends State<TrangNguoiDung> {
  late Future<List<NguoiDung>> _future;

  @override
  void initState() {
    super.initState();
    _future = taiDanhSachNguoiDung();
  }

  void _taiLai() {
    setState(() {
      _future = taiDanhSachNguoiDung();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách người dùng'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _taiLai,
          ),
        ],
      ),
      body: FutureBuilder<List<NguoiDung>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Đã có lỗi: ${snapshot.error}'));
          }
          final ds = snapshot.data!;
          return ListView.builder(
            itemCount: ds.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(child: Text('${ds[index].id}')),
                title: Text(ds[index].ten),
                subtitle: Text(ds[index].email),
              );
            },
          );
        },
      ),
    );
  }
}