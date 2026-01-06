import 'package:equatable/equatable.dart';
import 'user_model.dart';

class IncidentModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final String incidentType;
  final LocationModel location;
  final List<String> images;
  final String status;
  final String priority;
  final String reportedBy;
  final UserModel? reportedByUser;
  final String? verifiedBy;
  final UserModel? verifiedByUser;
  final String? verificationNote;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? resolvedAt;

  const IncidentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.incidentType,
    required this.location,
    required this.images,
    required this.status,
    required this.priority,
    required this.reportedBy,
    this.reportedByUser,
    this.verifiedBy,
    this.verifiedByUser,
    this.verificationNote,
    required this.createdAt,
    required this.updatedAt,
    this.resolvedAt,
  });

  factory IncidentModel.fromJson(Map<String, dynamic> json) {
    return IncidentModel(
      id: json['_id'] ?? '',
      // Backend uses `type` instead of `title`; we fall back to that if title is missing
      title: json['title'] ?? json['type'] ?? '',
      description: json['description'] ?? '',
      incidentType: json['incidentType'] ?? json['type'] ?? '',
      location: LocationModel.fromJson(json['location'] ?? {}),
      images: json['images'] != null ? List<String>.from(json['images']) : [],
      status: json['status'] ?? 'reported',
      priority: json['priority'] ?? 'medium',
      reportedBy: json['reportedBy'] is String
          ? json['reportedBy']
          : json['reportedBy']?['_id'] ?? '',
      reportedByUser: json['reportedBy'] is Map
          ? UserModel.fromJson(json['reportedBy'])
          : null,
      verifiedBy: json['verifiedBy'] is String
          ? json['verifiedBy']
          : json['verifiedBy']?['_id'],
      verifiedByUser: json['verifiedBy'] is Map && json['verifiedBy'] != null
          ? UserModel.fromJson(json['verifiedBy'])
          : null,
      verificationNote: json['verificationNote'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
      resolvedAt: json['resolvedAt'] != null
          ? DateTime.parse(json['resolvedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'incidentType': incidentType,
      'location': location.toJson(),
      'images': images,
      'status': status,
      'priority': priority,
      'reportedBy': reportedBy,
      'verifiedBy': verifiedBy,
      'verificationNote': verificationNote,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'resolvedAt': resolvedAt?.toIso8601String(),
    };
  }

  IncidentModel copyWith({
    String? id,
    String? title,
    String? description,
    String? incidentType,
    LocationModel? location,
    List<String>? images,
    String? status,
    String? priority,
    String? reportedBy,
    UserModel? reportedByUser,
    String? verifiedBy,
    UserModel? verifiedByUser,
    String? verificationNote,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
  }) {
    return IncidentModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      incidentType: incidentType ?? this.incidentType,
      location: location ?? this.location,
      images: images ?? this.images,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      reportedBy: reportedBy ?? this.reportedBy,
      reportedByUser: reportedByUser ?? this.reportedByUser,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      verifiedByUser: verifiedByUser ?? this.verifiedByUser,
      verificationNote: verificationNote ?? this.verificationNote,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    incidentType,
    location,
    images,
    status,
    priority,
    reportedBy,
    reportedByUser,
    verifiedBy,
    verifiedByUser,
    verificationNote,
    createdAt,
    updatedAt,
    resolvedAt,
  ];
}

class LocationModel extends Equatable {
  final String address;
  final double? latitude;
  final double? longitude;

  const LocationModel({required this.address, this.latitude, this.longitude});

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    // Backend stores location as { type: 'Point', coordinates: [lng, lat], address }
    double? lat;
    double? lng;

    if (json['coordinates'] is List && json['coordinates'].length == 2) {
      final coords = json['coordinates'];
      lng = (coords[0] as num).toDouble();
      lat = (coords[1] as num).toDouble();
    }

    return LocationModel(
      address: json['address'] ?? '',
      latitude: (json['latitude'] ?? lat)?.toDouble(),
      longitude: (json['longitude'] ?? lng)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'address': address, 'latitude': latitude, 'longitude': longitude};
  }

  @override
  List<Object?> get props => [address, latitude, longitude];
}
