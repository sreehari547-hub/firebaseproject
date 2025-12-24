class Pet {
  final String id;
  final String name;
  final int age;
  final String breed;
  final String location;
  final String imageUrl;
  final String ownerId;

  Pet({
    required this.id,
    required this.name,
    required this.age,
    required this.breed,
    required this.location,
    required this.imageUrl,
    required this.ownerId,
  });

  factory Pet.fromFirestore(Map<String, dynamic> data, String id) {
    return Pet(
      id: id,
      name: data['name'] ?? '',
      age: data['age'] ?? 0,
      breed: data['breed'] ?? '',
      location: data['location'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      ownerId: data['ownerId'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'age': age,
      'breed': breed,
      'location': location,
      'imageUrl': imageUrl,
      'ownerId': ownerId,
    };
  }
}

