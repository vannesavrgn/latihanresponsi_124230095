class Amiibo {
  final String amiiboSeries;
  final String character;
  final String gameSeries;
  final String head;
  final String image;
  final String name;
  final String tail;
  final String type;
  final ReleaseDate? release;

  Amiibo({
    required this.amiiboSeries,
    required this.character,
    required this.gameSeries,
    required this.head,
    required this.image,
    required this.name,
    required this.tail,
    required this.type,
    this.release,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      amiiboSeries: json['amiiboSeries'] ?? '',
      character: json['character'] ?? '',
      gameSeries: json['gameSeries'] ?? '',
      head: json['head'] ?? '',
      image: json['image'] ?? '',
      name: json['name'] ?? '',
      tail: json['tail'] ?? '',
      type: json['type'] ?? '',
      release: json['release'] != null
          ? ReleaseDate.fromJson(json['release'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amiiboSeries': amiiboSeries,
      'character': character,
      'gameSeries': gameSeries,
      'head': head,
      'image': image,
      'name': name,
      'tail': tail,
      'type': type,
      'release': release?.toJson(),
    };
  }
}

class ReleaseDate {
  final String? australia;
  final String? europe;
  final String? japan;
  final String? northAmerica;

  ReleaseDate({this.australia, this.europe, this.japan, this.northAmerica});

  factory ReleaseDate.fromJson(Map<String, dynamic> json) {
    return ReleaseDate(
      australia: json['au'],
      europe: json['eu'],
      japan: json['jp'],
      northAmerica: json['na'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'au': australia, 'eu': europe, 'jp': japan, 'na': northAmerica};
  }
}
