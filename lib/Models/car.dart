class Car {
  final String id;
  final String brand;
  final String model;
  final int year;
  final double price;
  final bool automatic;
  final DateTime dataCreated;

  Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    required this.automatic,
    required this.dataCreated,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'year': year,
      'price': price,
      'automatic': automatic,
      'dataCreated': dataCreated.toIso8601String(),
    };
  }

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      id: map['id']?.toString() ?? '',
      brand: map['brand']?.toString() ?? '',
      model: map['model']?.toString() ?? '',
      year: map['year'] is int ? map['year'] : int.tryParse(map['year'].toString()) ?? 0,
      price: map['price'] is double 
          ? map['price'] 
          : double.tryParse(map['price'].toString()) ?? 0.0,
      automatic: map['automatic'] is bool ? map['automatic'] : false,
      dataCreated: map['dataCreated'] != null
          ? DateTime.tryParse(map['dataCreated'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}