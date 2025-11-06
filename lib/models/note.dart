class Note {
  final int? id;
  String titulo;
  String contenido;
  String estado;

  Note({
    this.id,
    required this.titulo,
    required this.contenido,
    required this.estado,
  });

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'],
      titulo: json['titulo'] ?? '',
      contenido: json['contenido'] ?? '',
      estado: json['estado'] ?? 'Pendiente',
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'titulo': titulo,
      'contenido': contenido,
      'estado': estado,
    };
    if (id != null) {
      data['id'] = id;
    }
    return data;
  }

  Note copyWith({
    int? id,
    String? titulo,
    String? contenido,
    String? estado,
  }) {
    return Note(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      contenido: contenido ?? this.contenido,
      estado: estado ?? this.estado,
    );
  }
}
