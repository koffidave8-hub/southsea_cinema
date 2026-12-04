
class Movies {
  final String id;
  final String name;
  final String description;
  final String dateTime;
  final double ticketPrice;
  final String imagePath;

  const Movies ({
    required this.id,
    required this.name,
    required this.description,
    required this.dateTime,
    required this.ticketPrice,
    required this.imagePath,
    });

  factory Movies.fromJson(Map<String, dynamic> json) {
    return Movies(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      dateTime: json['dateTime'] as String,
      ticketPrice: (json['ticketPrice'] as num).toDouble(),
      imagePath: json['imagePath'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'dateTime': dateTime,
      'ticketPrice': ticketPrice,
      'imagePath': imagePath,
    };
  }

  String get formattedPrice {
    return '£${ticketPrice.toStringAsFixed(2)}';
  }
}
