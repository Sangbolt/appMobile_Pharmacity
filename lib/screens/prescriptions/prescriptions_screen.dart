import 'package:flutter/material.dart';
import '../../models/prescription_models.dart';
import '../../services/prescription_service.dart';
import '../../utils/image_utils.dart';
import 'prescription_detail_screen.dart';
import 'prescription_upload_screen.dart';

class PrescriptionsScreen extends StatefulWidget {
  const PrescriptionsScreen({super.key});

  @override
  State<PrescriptionsScreen> createState() => _PrescriptionsScreenState();
}

class _PrescriptionsScreenState extends State<PrescriptionsScreen> {
  final _service = PrescriptionService();
  bool _isLoading = true;
  List<PrescriptionSummary> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _isLoading = true);
    try {
      final list = await _service.getMyPrescriptions();
      if (!mounted) return;
      setState(() => _items = list);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi tải đơn thuốc: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đơn thuốc')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _items.isEmpty
          ? const Center(child: Text('Chưa có đơn thuốc nào'))
          : RefreshIndicator(
        onRefresh: _load,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(
              horizontal: 12, vertical: 8),
          itemCount: _items.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final p = _items[index];
            final imgUrl =
            buildPrescriptionImageUrl(p.hinhanhdonthuoc);

            return ListTile(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => PrescriptionDetailScreen(
                      madonthuoc: p.madonthuoc,
                    ),
                  ),
                );
              },
              leading: imgUrl != null
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.network(
                  imgUrl,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.broken_image, size: 24),
                ),
              )
                  : const Icon(Icons.image_outlined),
              title: Text(p.tenbacsi ?? 'Bác sĩ không rõ'),
              subtitle: Text(
                '${p.benhvien ?? ''} • '
                    '${p.ngaykethuoc?.toLocal().toString().substring(0, 10) ?? ''}',
              ),
              trailing: const Icon(Icons.chevron_right),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context)
              .push(
            MaterialPageRoute(
                builder: (_) => const PrescriptionUploadScreen()),
          )
              .then((_) => _load());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
