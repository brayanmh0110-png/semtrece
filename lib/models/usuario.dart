class Usuario {
  final String id;
  final String email;
  final String nombre;
  //final String avatar;

  Usuario({
    required this.id,
    required this.email,
    required this.nombre,
    //required this.avatar,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      nombre: json['nombre'] ?? '',
      //avatar: json['avatar'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'nombre': nombre,
      //'avatar': avatar,
    };
  }
}
