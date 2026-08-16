class DoctorModel {
  final int id;
  final String name;
  final String specialization;
  final String? image;
  final double rating;
  final int reviewsCount;
  final int experienceYears;
  final String? focusDescription;
  final String? availableDays;
  final String? availableTime;
  final String? profileDescription;
  final String? careerPath;
  final String? highlights;
  final String? hospital;
  final String? fee;
  bool isFavorite;

  DoctorModel({
    required this.id,
    required this.name,
    required this.specialization,
    this.image,
    this.rating = 0,
    this.reviewsCount = 0,
    this.experienceYears = 0,
    this.focusDescription,
    this.availableDays,
    this.availableTime,
    this.profileDescription,
    this.careerPath,
    this.highlights,
    this.hospital,
    this.fee,
    this.isFavorite = false,
  });

  factory DoctorModel.fromJson(Map json) {
    return DoctorModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name']?.toString() ?? '',
      specialization: json['specialization']?.toString() ?? '',
      image: json['image']?.toString(),
      rating: double.tryParse(json['rating']?.toString() ?? '') ?? 0,
      reviewsCount: int.tryParse(json['reviews_count']?.toString() ?? '') ?? 0,
      experienceYears:
          int.tryParse(json['experience_years']?.toString() ?? '') ?? 0,
      focusDescription: json['focus_description']?.toString(),
      availableDays: json['available_days']?.toString(),
      availableTime: json['available_time']?.toString(),
      profileDescription: json['profile_description']?.toString(),
      careerPath: json['career_path']?.toString(),
      highlights: json['highlights']?.toString(),
      hospital: json['hospital']?.toString(),
      fee: json['fee']?.toString(),
      isFavorite:
          json['is_favorite'] == true ||
          json['is_favorite'] == 1 ||
          json['is_favorite'].toString() == '1',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialization': specialization,
      'image': image,
      'rating': rating,
      'reviews_count': reviewsCount,
      'experience_years': experienceYears,
      'focus_description': focusDescription,
      'available_days': availableDays,
      'available_time': availableTime,
      'profile_description': profileDescription,
      'career_path': careerPath,
      'highlights': highlights,
      'hospital': hospital,
      'fee': fee,
      'is_favorite': isFavorite,
    };
  }
}
