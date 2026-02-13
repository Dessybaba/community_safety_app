import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/incident_repository.dart';
import 'incident_event.dart';
import 'incident_state.dart';

class IncidentBloc extends Bloc<IncidentEvent, IncidentState> {
  final IncidentRepository _incidentRepository;

  IncidentBloc(this._incidentRepository) : super(IncidentInitial()) {
    on<IncidentLoadRequested>(_onIncidentLoadRequested);
    on<IncidentLoadVerifiedRequested>(_onIncidentLoadVerifiedRequested);
    on<IncidentLoadMyIncidentsRequested>(_onIncidentLoadMyIncidentsRequested);
    on<IncidentLoadByIdRequested>(_onIncidentLoadByIdRequested);
    on<IncidentCreateRequested>(_onIncidentCreateRequested);
    on<IncidentUpdateRequested>(_onIncidentUpdateRequested);
    on<IncidentDeleteRequested>(_onIncidentDeleteRequested);
    on<IncidentSearchRequested>(_onIncidentSearchRequested);
    on<IncidentRefreshRequested>(_onIncidentRefreshRequested);
  }

  // Load all incidents
  Future<void> _onIncidentLoadRequested(
    IncidentLoadRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      emit(IncidentLoading());

      final incidents = await _incidentRepository.getAllIncidents(
        status: event.status,
        incidentType: event.incidentType,
        priority: event.priority,
        page: event.page,
        limit: event.limit,
      );

      if (incidents.isEmpty) {
        emit(const IncidentEmpty());
      } else {
        emit(
          IncidentLoaded(
            incidents: incidents,
            hasMore: incidents.length >= event.limit,
            currentPage: event.page,
          ),
        );
      }
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // Load verified incidents
  Future<void> _onIncidentLoadVerifiedRequested(
    IncidentLoadVerifiedRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      emit(IncidentLoading());

      final incidents = await _incidentRepository.getVerifiedIncidents();

      if (incidents.isEmpty) {
        emit(const IncidentEmpty(message: 'No verified incidents found'));
      } else {
        emit(IncidentLoaded(incidents: incidents, hasMore: false));
      }
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // Load my incidents
  Future<void> _onIncidentLoadMyIncidentsRequested(
    IncidentLoadMyIncidentsRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      emit(IncidentLoading());

      final incidents = await _incidentRepository.getMyIncidents();

      if (incidents.isEmpty) {
        emit(
          const IncidentEmpty(message: 'You have not reported any incidents'),
        );
      } else {
        emit(IncidentLoaded(incidents: incidents, hasMore: false));
      }
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // Load single incident
  Future<void> _onIncidentLoadByIdRequested(
    IncidentLoadByIdRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      emit(IncidentLoading());

      final incident = await _incidentRepository.getIncidentById(event.id);
      emit(IncidentDetailLoaded(incident));
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // Create incident
  Future<void> _onIncidentCreateRequested(
    IncidentCreateRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      emit(IncidentLoading());

      final incident = await _incidentRepository.createIncident(
        description: event.description,
        incidentType: event.incidentType,
        address: event.address,
        latitude: event.latitude,
        longitude: event.longitude,
        priority: event.priority,
        images: event.images,
      );

      emit(IncidentCreateSuccess(incident: incident));
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // Update incident
  Future<void> _onIncidentUpdateRequested(
    IncidentUpdateRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      emit(IncidentLoading());

      final incident = await _incidentRepository.updateIncident(
        id: event.id,
        description: event.description,
        incidentType: event.incidentType,
        address: event.address,
        latitude: event.latitude,
        longitude: event.longitude,
        priority: event.priority,
        images: event.images,
      );

      emit(IncidentUpdateSuccess(incident: incident));
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // Delete incident
  Future<void> _onIncidentDeleteRequested(
    IncidentDeleteRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      emit(IncidentLoading());

      await _incidentRepository.deleteIncident(event.id);
      emit(const IncidentDeleteSuccess());
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // Search incidents
  Future<void> _onIncidentSearchRequested(
    IncidentSearchRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      emit(IncidentLoading());

      final incidents = await _incidentRepository.searchIncidents(
        query: event.query,
        status: event.status,
        incidentType: event.incidentType,
        page: event.page,
        limit: event.limit,
      );

      if (incidents.isEmpty) {
        emit(const IncidentEmpty(message: 'No incidents match your search'));
      } else {
        emit(
          IncidentLoaded(
            incidents: incidents,
            hasMore: incidents.length >= event.limit,
            currentPage: event.page,
          ),
        );
      }
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // Refresh incidents
  Future<void> _onIncidentRefreshRequested(
    IncidentRefreshRequested event,
    Emitter<IncidentState> emit,
  ) async {
    try {
      final incidents = await _incidentRepository.getAllIncidents();

      if (incidents.isEmpty) {
        emit(const IncidentEmpty());
      } else {
        emit(IncidentLoaded(incidents: incidents));
      }
    } catch (e) {
      emit(IncidentError(e.toString().replaceAll('Exception: ', '')));
    }
  }
}
