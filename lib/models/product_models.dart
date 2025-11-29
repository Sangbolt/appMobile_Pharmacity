class Category {
  final int maloai;
  final String tenloai;
  final String? mota;

  Category({
    required this.maloai,
    required this.tenloai,
    this.mota,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      maloai: json['maloai'] as int,
      tenloai: json['tenloai'] as String,
      mota: json['mota'] as String?,
    );
  }
}

class Product {
  final int mathuoc;
  final String? tenthuoc;
  final String? hoatchat;
  final String? sodangky;
  final String? quycachdonggoi;
  final String? donvitinh;
  final double giaban;
  final int? soluongton;
  final String? nhasx;
  final String? loaithuoc;
  final String? chongchidinh;
  final String? lieudung;
  final int? maloai;
  final String? hinhanh;
  final double? giacu;

  Product({
    required this.mathuoc,
    this.tenthuoc,
    this.hoatchat,
    this.sodangky,
    this.quycachdonggoi,
    this.donvitinh,
    required this.giaban,
    this.soluongton,
    this.nhasx,
    this.loaithuoc,
    this.chongchidinh,
    this.lieudung,
    this.maloai,
    this.hinhanh,
    this.giacu,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      mathuoc: json['mathuoc'] as int,
      tenthuoc: json['tenthuoc'] as String?,
      hoatchat: json['hoatchat'] as String?,
      sodangky: json['sodangky'] as String?,
      quycachdonggoi: json['quycachdonggoi'] as String?,
      donvitinh: json['donvitinh'] as String?,
      giaban: (json['giaban'] as num?)?.toDouble() ?? 0,
      soluongton: json['soluongton'] as int?,
      nhasx: json['nhasx'] as String?,
      loaithuoc: json['loaithuoc'] as String?,
      chongchidinh: json['chongchidinh'] as String?,
      lieudung: json['lieudung'] as String?,
      maloai: json['maloai'] as int?,
      hinhanh: json['hinhanh'] as String?,
      giacu: json['giacu'] != null ? (json['giacu'] as num).toDouble() : null,
    );
  }
}
