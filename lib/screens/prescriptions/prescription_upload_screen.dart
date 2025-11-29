import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../services/prescription_service.dart';

class PrescriptionUploadScreen extends StatefulWidget {
  const PrescriptionUploadScreen({super.key});

  @override
  State<PrescriptionUploadScreen> createState() =>
      _PrescriptionUploadScreenState();
}

class _PrescriptionUploadScreenState extends State<PrescriptionUploadScreen> {
  final _service = PrescriptionService();
  final _doctorController = TextEditingController();
  final _hospitalController = TextEditingController();
  final _diagnosisController = TextEditingController();
  DateTime? _date;
  File? _image;
  bool _isLoading = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  Future<void> _submit() async {
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng chọn ảnh đơn thuốc')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      await _service.uploadPrescription(
        imageFile: _image!,
        tenbacsi: _doctorController.text.trim(),
        benhvien: _hospitalController.text.trim(),
        chuandoan: _diagnosisController.text.trim(),
        ngaykethuoc: _date,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gửi đơn thuốc thành công')),
      );
      Navigator.of(context).pop();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gửi đơn thất bại: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateText = _date != null
        ? _date!.toLocal().toString().substring(0, 10)
        : 'Chọn ngày kê đơn';

    return Scaffold(
      appBar: AppBar(title: const Text('Gửi đơn thuốc')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade400),
                  color: Colors.white,
                ),
                child: _image == null
                    ? const Center(child: Text('Chạm để chọn ảnh đơn thuốc'))
                    : Image.file(_image!, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _doctorController,
              decoration: const InputDecoration(labelText: 'Tên bác sĩ'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _hospitalController,
              decoration: const InputDecoration(labelText: 'Bệnh viện'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _diagnosisController,
              decoration: const InputDecoration(labelText: 'Chẩn đoán'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () async {
                    final now = DateTime.now();
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: now,
                      firstDate: DateTime(now.year - 5),
                      lastDate: DateTime(now.year + 5),
                    );
                    if (picked != null) {
                      setState(() => _date = picked);
                    }
                  },
                  icon: const Icon(Icons.date_range),
                  label: Text(dateText),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child: _isLoading
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Text('Gửi đơn'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
