class Takjil {
  String? id;
  String? name;
  String? image;
  int? price;

  Takjil({this.id, this.name, this.image, this.price});

  // Fungsi untuk mengubah data dari Internet (JSON) menjadi objek Flutter
  Takjil.fromJson(Map<String, dynamic> json) {
    id = json['idMeal'];
    name = json['strMeal'];
    image = json['strMealThumb'];
    // Kita buat harga simulasi berdasarkan angka di ID-nya supaya unik
    price = (json['idMeal'].hashCode % 15 + 5) * 1000; 
  }
}