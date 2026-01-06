import 'package:equatable/equatable.dart';

abstract class IncidentEvent extends Equatable {
  const IncidentEvent();

  @override
  List<Object?> get props => [];
}

// Load all incidents
class IncidentLoadRequested extends IncidentEvent {
  final String? status;
  final String? incidentType;
  final String? priority;
  final int page;
  final int limit;

  const IncidentLoadRequested({
    this.status,
    this.incidentType,
    this.priority,
    this.page = 1,
    this.limit = 10,
  });

  @override
  List<Object?> get props => [status, incidentType, priority, page, limit];
}

// Load verified incidents
class IncidentLoadVerifiedRequested extends IncidentEvent {}

// Load my incidents
class IncidentLoadMyIncidentsRequested extends IncidentEvent {}

// Load single incident
class IncidentLoadByIdRequested extends IncidentEvent {
  final String id;

  const IncidentLoadByIdRequested(this.id);

  @override
  List<Object?> get props => [id];
}

// Create incident
class IncidentCreateRequested extends IncidentEvent {
  final String title;
  final String description;
  final String incidentType;
  final String address;
  final double? latitude;
  final double? longitude;
  final String priority;
  final List<String>? images;

  const IncidentCreateRequested({
    required this.title,
    required this.description,
    required this.incidentType,
    required this.address,
    this.latitude,
    this.longitude,
    this.priority = 'medium',
    this.images,
  });

  @override
  List<Object?> get props => [
        title,
        description,
        incidentType,
        address,
        latitude,
        longitude,
        priority,
        images,
      ];
}

// Update incident
class IncidentUpdateRequested extends IncidentEvent {
  final String id;
  final String? title;
  final String? description;
  final String? incidentType;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String? priority;
  final List<String>? images;

  const IncidentUpdateRequested({
    required this.id,
    this.title,
    this.description,
    this.incidentType,
    this.address,
    this.latitude,
    this.longitude,
    this.priority,
    this.images,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        incidentType,
        address,
        latitude,
        longitude,
        priority,
        images,
      ];
}

// Delete incident
class IncidentDeleteRequested extends IncidentEvent {
  final String id;

  const IncidentDeleteRequested(this.id);

  @override
  List<Object?> get props => [id];
}

// Search incidents
class IncidentSearchRequested extends IncidentEvent {
  final String query;
  final String? status;
  final String? incidentType;
  final int page;
  final int limit;

  const IncidentSearchRequested({
    required this.query,
    this.status,
    this.incidentType,
    this.page = 1,
    this.limit = 10,
  });

  @override
  List<Object?> get props => [query, status, incidentType, page, limit];
}

// Refresh incidents
class IncidentRefreshRequested extends IncidentEvent {}