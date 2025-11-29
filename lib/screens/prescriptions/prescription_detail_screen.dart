import 'package:flutter/material.dart';
import '../../models/prescription_models.dart';
import '../../services/prescription_service.dart';

class PrescriptionDetailScreen extends StatefulWidget {
  final int madonthuoc;

  const PrescriptionDetailScreen({super.key, required this.madonthuoc});

  @override
  State<PrescriptionDetailScreen> createState() =>
      _PrescriptionDetailScreenState();
}

class _PrescriptionDetailScreenState extends State<PrescriptionDetailScreen> {
  final _service = PrescriptionService();
  bool _isLoading = true;
  PrescriptionDetail? _detail;


  String buildImageUrl(String path) {
    // Nếu API sau này trả full URL thì vẫn xài được
    if (path.startsWith('http')) return path;

    // Bỏ bớt dấu / ở đầu nếu có
    final normalized = path.startsWith('/') ? path.substring(1) : path;

    // baseUrl trùng với baseUrl của Dio (10.0.2.2:5223)
    return 'http://10.0.2.2:5223/$normalized';
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _isLoading = true);
    try {
      final detail = await _service.getDetail(widget.madonthuoc);
      setState(() => _detail = detail);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi tải chi tiết đơn thuốc: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = _detail;

    return Scaffold(
      appBar: AppBar(title: Text('Đơn thuốc #${widget.madonthuoc}')),
      body: _isLoading || d == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👇 CHỈ HIỂN ẢNH KHI CÓ GIÁ TRỊ
            if (d.hinhanhdonthuoc != null &&
                d.hinhanhdonthuoc!.isNotEmpty)
              Image.network(
                buildImageUrl(d.hinhanhdonthuoc!),
                height:40,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                const Icon(Icons.broken_image, size: 24),
              ),

            ListTile(
              title: Text(d.tenbacsi ?? 'Bác sĩ không rõ'),
              subtitle: Text(
                '${d.benhvien ?? ''}\nChẩn đoán: ${d.chuandoan ?? ''}',
              ),
            ),
            const Divider(),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: d.items.length,
              itemBuilder: (context, index) {
                final item = d.items[index];
                return ListTile(
                  title: Text(item.tenthuoc),
                  subtitle: Text(
                    'SL: ${item.soLuong}\nLiều dùng: ${item.lieuDung ?? ''}',
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

