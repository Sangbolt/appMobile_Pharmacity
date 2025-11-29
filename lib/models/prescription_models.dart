class PrescriptionSummary {
  final int madonthuoc;
  final DateTime? ngaykethuoc;
  final String? tenbacsi;
  final String? benhvien;
  final String? chuandoan;
  final String? hinhanhdonthuoc;

  PrescriptionSummary({
    required this.madonthuoc,
    this.ngaykethuoc,
    this.tenbacsi,
    this.benhvien,
    this.chuandoan,
    this.hinhanhdonthuoc,
  });

  factory PrescriptionSummary.fromJson(Map<String, dynamic> json) {
    return PrescriptionSummary(
      madonthuoc: json['madonthuoc'] as int,
      ngaykethuoc: json['ngaykethuoc'] != null
          ? DateTime.parse(json['ngaykethuoc'] as String)
          : null,
      tenbacsi: json['tenbacsi'] as String?,
      benhvien: json['benhvien'] as String?,
      chuandoan: json['chuandoan'] as String?,
      hinhanhdonthuoc: json['hinhanhdonthuoc'] as String?,
    );
  }
}

class PrescriptionItem {
  final int mathuoc;
  final String tenthuoc;
  final String? lieuDung;
  final int soLuong;

  PrescriptionItem({
    required this.mathuoc,
    required this.tenthuoc,
    this.lieuDung,
    required this.soLuong,
  });

  factory PrescriptionItem.fromJson(Map<String, dynamic> json) {
    return PrescriptionItem(
      mathuoc: json['mathuoc'] as int,
      tenthuoc: json['tenthuoc'] as String,
      lieuDung: json['lieuDung'] as String?,
      soLuong: json['soLuong'] as int,
    );
  }
}

class PrescriptionDetail extends PrescriptionSummary {
  final List<PrescriptionItem> items;

  PrescriptionDetail({
    required int madonthuoc,
    DateTime? ngaykethuoc,
    String? tenbacsi,
    String? benhvien,
    String? chuandoan,
    String? hinhanhdonthuoc,
    required this.items,
  }) : super(
    madonthuoc: madonthuoc,
    ngaykethuoc: ngaykethuoc,
    tenbacsi: tenbacsi,
    benhvien: benhvien,
    chuandoan: chuandoan,
    hinhanhdonthuoc: hinhanhdonthuoc,
  );

  factory PrescriptionDetail.fromJson(Map<String, dynamic> json) {
    return PrescriptionDetail(
      madonthuoc: json['madonthuoc'] as int,
      ngaykethuoc: json['ngaykethuoc'] != null
          ? DateTime.parse(json['ngaykethuoc'] as String)
          : null,
      tenbacsi: json['tenbacsi'] as String?,
      benhvien: json['benhvien'] as String?,
      chuandoan: json['chuandoan'] as String?,
      hinhanhdonthuoc: json['hinhanhdonthuoc'] as String?,
      items: (json['items'] as List)
          .map((e) => PrescriptionItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
