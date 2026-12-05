import 'package:flutter/material.dart';
import 'models/bai_viet.dart';
import 'services/api_service.dart';
import 'trang_nguoi_dung.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 9 API',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TrangBaiViet(),
    );
  }
}

class TrangBaiViet extends StatefulWidget {
  const TrangBaiViet({super.key});
  @override
  State<TrangBaiViet> createState() => _TrangBaiVietState();
}

class _TrangBaiVietState extends State<TrangBaiViet> {
  late Future<List<BaiViet>> _future;

  @override
  void initState() {
    super.initState();
    _future = taiDanhSachBaiViet();
  }

  // Hàm tải lại danh sách
  void _taiLai() {
    setState(() {
      _future = taiDanhSachBaiViet();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách bài viết'),
        actions: [
          // Bài tập 1: Nút Tải lại trên AppBar
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _taiLai,
            tooltip: 'Tải lại',
          ),
        ],
      ),
      body: FutureBuilder<List<BaiViet>>(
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
              final baiViet = ds[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${baiViet.id}')),
                title: Text(baiViet.tieuDe),
                subtitle: Text(
                  baiViet.noiDung,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                // Bài tập 2: Bấm vào để xem chi tiết
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChiTietBaiViet(baiViet: baiViet),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TrangNguoiDung()),
          );
        },
        tooltip: 'Xem Người Dùng',
        child: const Icon(Icons.people),
      ),
    );
  }
}

// Màn hình Chi tiết (Bài tập 2)
class ChiTietBaiViet extends StatelessWidget {
  final BaiViet baiViet;
  const ChiTietBaiViet({super.key, required this.baiViet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chi tiết bài viết')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              baiViet.tieuDe,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(baiViet.noiDung, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
