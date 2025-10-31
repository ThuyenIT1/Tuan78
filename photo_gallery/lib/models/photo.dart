class Photo {
  final String id;
  final String path;
  final DateTime createdAt;
  final int? fileSize;

  Photo({
    required this.id,
    required this.path,
    required this.createdAt,
    this.fileSize,
  });

  // Tạo photo mới với ID tự động
  factory Photo.create({
    required String path,
    int? fileSize,
  }) {
    return Photo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      path: path,
      createdAt: DateTime.now(),
      fileSize: fileSize,
    );
  }

  // JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'path': path,
      'createdAt': createdAt.toIso8601String(),
      'fileSize': fileSize,
    };
  }

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'],
      path: json['path'],
      createdAt: DateTime.parse(json['createdAt']),
      fileSize: json['fileSize'],
    );
  }

  Photo copyWith({
    String? id,
    String? path,
    DateTime? createdAt,
    int? fileSize,
  }) {
    return Photo(
      id: id ?? this.id,
      path: path ?? this.path,
      createdAt: createdAt ?? this.createdAt,
      fileSize: fileSize ?? this.fileSize,
    );
  }
}
