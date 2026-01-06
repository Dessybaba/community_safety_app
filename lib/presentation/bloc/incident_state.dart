import 'package:equatable/equatable.dart';
import '../../../data/models/incident_model.dart';

abstract class IncidentState extends Equatable {
  const IncidentState();

  @override
  List<Object?> get props => [];
}

// Initial state
class IncidentInitial extends IncidentState {}

// Loading state
class IncidentLoading extends IncidentState {}

// Loaded state (list of incidents)
class IncidentLoaded extends IncidentState {
  final List<IncidentModel> incidents;
  final bool hasMore;
  final int currentPage;

  const IncidentLoaded({
    required this.incidents,
    this.hasMore = true,
    this.currentPage = 1,
  });

  @override
  List<Object?> get props => [incidents, hasMore, currentPage];

  IncidentLoaded copyWith({
    List<IncidentModel>? incidents,
    bool? hasMore,
    int? currentPage,
  }) {
    return IncidentLoaded(
      incidents: incidents ?? this.incidents,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

// Single incident loaded
class IncidentDetailLoaded extends IncidentState {
  final IncidentModel incident;

  const IncidentDetailLoaded(this.incident);

  @override
  List<Object?> get props => [incident];
}

// Incident created successfully
class IncidentCreateSuccess extends IncidentState {
  final IncidentModel incident;
  final String message;

  const IncidentCreateSuccess({
    required this.incident,
    this.message = 'Incident reported successfully',
  });

  @override
  List<Object?> get props => [incident, message];
}

// Incident updated successfully
class IncidentUpdateSuccess extends IncidentState {
  final IncidentModel incident;
  final String message;

  const IncidentUpdateSuccess({
    required this.incident,
    this.message = 'Incident updated successfully',
  });

  @override
  List<Object?> get props => [incident, message];
}

// Incident deleted successfully
class IncidentDeleteSuccess extends IncidentState {
  final String message;

  const IncidentDeleteSuccess({
    this.message = 'Incident deleted successfully',
  });

  @override
  List<Object?> get props => [message];
}

// Error state
class IncidentError extends IncidentState {
  final String message;

  const IncidentError(this.message);

  @override
  List<Object?> get props => [message];
}

// Empty state (no incidents found)
class IncidentEmpty extends IncidentState {
  final String message;

  const IncidentEmpty({
    this.message = 'No incidents found',
  });

  @override
  List<Object?> get props => [message];
}