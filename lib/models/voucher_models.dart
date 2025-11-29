class Voucher {
  final int mavoucher;
  final String tenvoucher;
  final String? mota;
  final double giatrigiam;
  final double? dieukienMin; // tối thiểu
  final DateTime? ngayHetHan;

  Voucher({
    required this.mavoucher,
    required this.tenvoucher,
    this.mota,
    required this.giatrigiam,
    this.dieukienMin,
    this.ngayHetHan,
  });

  factory Voucher.fromJson(Map<String, dynamic> json) {
    return Voucher(
      mavoucher: json['mavoucher'] as int,
      tenvoucher: json['tenvoucher'] as String,
      mota: json['mota'] as String?,
      giatrigiam: (json['giatrigiam'] as num).toDouble(),
      dieukienMin: json['dieukienMin'] != null
          ? (json['dieukienMin'] as num).toDouble()
          : null,
      ngayHetHan: json['ngayHetHan'] != null
          ? DateTime.parse(json['ngayHetHan'] as String)
          : null,
    );
  }
}
