class Lamaran {
  final int id;
  final String posisi;
  final String perusahaan;

  Lamaran({
    required this.id,
    required this.posisi,
    required this.perusahaan,
  });

  factory Lamaran.fromJson(Map<String, dynamic> json) {
    return Lamaran(
      id: json['id'],
      posisi: json['title'],
      perusahaan: 'Perusahaan Dummy',
    );
  }
}
