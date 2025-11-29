// image_utils.dart

/// Ảnh SẢN PHẨM: backend trả full URL (https://...) nên chủ yếu dùng thẳng
String? buildProductImageUrl(String? path) {
  if (path == null || path.isEmpty) return null;

  // Nếu backend trả full URL (như JSON mẫu) thì dùng luôn
  if (path.startsWith('http')) return path;

  // Nếu sau này bạn đổi sang lưu relative path thì vẫn dùng được
  final normalized = path.startsWith('/') ? path.substring(1) : path;
  return 'http://10.0.2.2:5223/$normalized';
}

/// Ảnh ĐƠN THUỐC: backend trả relative path kiểu "Uploads/DonThuoc/abc.jpg"
String? buildPrescriptionImageUrl(String? path) {
  if (path == null || path.isEmpty) return null;

  // Phòng trường hợp sau này bạn cho trả full URL
  if (path.startsWith('http')) return path;

  final normalized = path.startsWith('/') ? path.substring(1) : path;
  return 'http://10.0.2.2:5223/$normalized';
}
