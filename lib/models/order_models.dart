class OrderSummary {
  final int madh;
  final DateTime ngaydat;
  final String trangthai;
  final double tongtien;
  final int? maVoucher;

  OrderSummary({
    required this.madh,
    required this.ngaydat,
    required this.trangthai,
    required this.tongtien,
    this.maVoucher,
  });

  factory OrderSummary.fromJson(Map<String, dynamic> json) {
    return OrderSummary(
      madh: json['madh'] as int,
      ngaydat: DateTime.parse(json['ngaydat'] as String),
      trangthai: json['trangthai'] as String,
      tongtien: (json['tongtien'] as num).toDouble(),
      maVoucher: json['maVoucher'] as int?,
    );
  }
}

class OrderItem {
  final int malo;
  final int mathuoc;
  final String tenthuoc;
  final int soLuong;
  final double donGia;
  final double thanhTien;

  OrderItem({
    required this.malo,
    required this.mathuoc,
    required this.tenthuoc,
    required this.soLuong,
    required this.donGia,
    required this.thanhTien,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      malo: json['malo'] as int,
      mathuoc: json['mathuoc'] as int,
      tenthuoc: json['tenthuoc'] as String,
      soLuong: json['soLuong'] as int,
      donGia: (json['donGia'] as num).toDouble(),
      thanhTien: (json['thanhTien'] as num).toDouble(),
    );
  }
}

class OrderDetail extends OrderSummary {
  final List<OrderItem> items;
  final String? diaChiGiaoHang;
  final String? sdtNhanHang;
  final int? maDonthuoc;

  OrderDetail({
    required int madh,
    required DateTime ngaydat,
    required String trangthai,
    required double tongtien,
    int? maVoucher,
    required this.items,
    this.diaChiGiaoHang,
    this.sdtNhanHang,
    this.maDonthuoc,
  }) : super(
    madh: madh,
    ngaydat: ngaydat,
    trangthai: trangthai,
    tongtien: tongtien,
    maVoucher: maVoucher,
  );

  factory OrderDetail.fromJson(Map<String, dynamic> json) {
    return OrderDetail(
      madh: json['madh'] as int,
      ngaydat: DateTime.parse(json['ngaydat'] as String),
      trangthai: json['trangthai'] as String,
      tongtien: (json['tongtien'] as num).toDouble(),
      maVoucher: json['maVoucher'] as int?,
      diaChiGiaoHang: json['diaChiGiaoHang'] as String?,
      sdtNhanHang: json['sdtNhanHang'] as String?,
      maDonthuoc: json['maDonthuoc'] as int?,
      items: (json['items'] as List)
          .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
