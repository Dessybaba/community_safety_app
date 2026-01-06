import '../data_sources/incident_remote_data_source.dart';
import '../models/incident_model.dart';

class IncidentRepository {
  final IncidentRemoteDataSource _remoteDataSource;

  IncidentRepository(this._remoteDataSource);

  // Get All Incidents
  Future<List<IncidentModel>> getAllIncidents({
    String? status,
    String? incidentType,
    String? priority,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      return await _remoteDataSource.getAllIncidents(
        status: status,
        incidentType: incidentType,
        priority: priority,
        page: page,
        limit: limit,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Get Single Incident
  Future<IncidentModel> getIncidentById(String id) async {
    try {
      return await _remoteDataSource.getIncidentById(id);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Get My Incidents
  Future<List<IncidentModel>> getMyIncidents() async {
    try {
      return await _remoteDataSource.getMyIncidents();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Get Verified Incidents
  Future<List<IncidentModel>> getVerifiedIncidents() async {
    try {
      return await _remoteDataSource.getVerifiedIncidents();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Create Incident
  Future<IncidentModel> createIncident({
    required String title,
    required String description,
    required String incidentType,
    required String address,
    double? latitude,
    double? longitude,
    String priority = 'medium',
    List<String>? images,
  }) async {
    try {
      return await _remoteDataSource.createIncident(
        description: description,
        incidentType: incidentType,
        address: address,
        latitude: latitude,
        longitude: longitude,
        images: images,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Update Incident
  Future<IncidentModel> updateIncident({
    required String id,
    String? title,
    String? description,
    String? incidentType,
    String? address,
    double? latitude,
    double? longitude,
    String? priority,
    List<String>? images,
  }) async {
    try {
      return await _remoteDataSource.updateIncident(
        id: id,
        description: description,
        incidentType: incidentType,
        address: address,
        latitude: latitude,
        longitude: longitude,
        images: images,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Delete Incident
  Future<void> deleteIncident(String id) async {
    try {
      await _remoteDataSource.deleteIncident(id);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Search Incidents
  Future<List<IncidentModel>> searchIncidents({
    required String query,
    String? status,
    String? incidentType,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      return await _remoteDataSource.searchIncidents(
        query: query,
        status: status,
        incidentType: incidentType,
        page: page,
        limit: limit,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
