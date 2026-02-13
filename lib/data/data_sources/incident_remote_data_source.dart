import 'package:dio/dio.dart';
import '../../core/network/api_client.dart';
import '../../core/constants/api_constants.dart';
import '../models/incident_model.dart';

class IncidentRemoteDataSource {
  final ApiClient _apiClient;

  IncidentRemoteDataSource(this._apiClient);

  // Get All Incidents
  Future<List<IncidentModel>> getAllIncidents({
    String? status,
    String? incidentType,
    String? priority,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final queryParams = <String, dynamic>{'page': page, 'limit': limit};

      if (status != null) queryParams['status'] = status;
      // Backend expects 'type' as the query key
      if (incidentType != null) queryParams['type'] = incidentType;
      // 'priority' is currently not used on the backend, but we keep it for future extension
      if (priority != null) queryParams['priority'] = priority;

      // For the main incidents list in the app, we use the public
      // verified-incidents endpoint so regular users can access it.
      final response = await _apiClient.get(
        ApiConstants.verifiedIncidents,
        queryParameters: queryParams,
      );

      // Backend returns: { data: { incidents: [...], pagination: {...} } }
      final data = response.data['data']['incidents'] as List;
      return data.map((json) => IncidentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Get Single Incident
  Future<IncidentModel> getIncidentById(String id) async {
    try {
      final response = await _apiClient.get(ApiConstants.incidentById(id));
      return IncidentModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Get My Incidents
  Future<List<IncidentModel>> getMyIncidents() async {
    try {
      final response = await _apiClient.get(ApiConstants.myIncidents);
      // Backend returns: { data: { incidents: [...], pagination: {...} } }
      final data = response.data['data']['incidents'] as List;
      return data.map((json) => IncidentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Get Verified Incidents
  Future<List<IncidentModel>> getVerifiedIncidents() async {
    try {
      final response = await _apiClient.get(ApiConstants.verifiedIncidents);
      // Backend returns: { data: { incidents: [...], pagination: {...} } }
      final data = response.data['data']['incidents'] as List;
      return data.map((json) => IncidentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Create Incident
  Future<IncidentModel> createIncident({
    required String description,
    required String incidentType,
    required String address,
    required double latitude,
    required double longitude,
    List<String>? images,
  }) async {
    try {
      final requestData = {
        'type': incidentType,
        'description': description,
        'location': [longitude, latitude], // Send as simple array
        'address': address, // Send address separately at root level
        if (images != null && images.isNotEmpty) 'images': images,
      };

      print('Creating incident with data: $requestData'); // Debug log

      final response = await _apiClient.post(
        ApiConstants.incidents,
        data: requestData,
      );

      // Backend returns: { data: { incident: {...} } }
      final data = response.data['data']['incident'] as Map<String, dynamic>;
      return IncidentModel.fromJson(data);
    } on DioException catch (e) {
      print('Error creating incident: ${e.response?.data}'); // Debug log
      throw _handleError(e);
    }
  }

  // Update Incident
  Future<IncidentModel> updateIncident({
    required String id,
    String? description,
    String? incidentType,
    String? address,
    double? latitude,
    double? longitude,
    List<String>? images,
  }) async {
    try {
      final data = <String, dynamic>{};

      if (description != null) data['description'] = description;
      if (incidentType != null) data['type'] = incidentType;
      if (images != null) data['images'] = images;
      if (address != null) data['address'] = address;
      if (latitude != null && longitude != null) {
        data['location'] = [longitude, latitude];
      }

      final response = await _apiClient.put(
        ApiConstants.incidentById(id),
        data: data,
      );

      final updated = response.data['data']['incident'] as Map<String, dynamic>;
      return IncidentModel.fromJson(updated);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Delete Incident
  Future<void> deleteIncident(String id) async {
    try {
      await _apiClient.delete(ApiConstants.incidentById(id));
    } on DioException catch (e) {
      throw _handleError(e);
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
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        'search': query,
      };

      if (status != null) queryParams['status'] = status;
      if (incidentType != null) queryParams['type'] = incidentType;

      final response = await _apiClient.get(
        ApiConstants.searchIncidents,
        queryParameters: queryParams,
      );

      // Backend returns: { data: { incidents: [...], pagination: {...} } }
      final data = response.data['data']['incidents'] as List;
      return data.map((json) => IncidentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Error Handler
  String _handleError(DioException error) {
    if (error.response != null) {
      final data = error.response?.data;
      if (data is Map && data.containsKey('message')) {
        return data['message'];
      }
      return 'Server error: ${error.response?.statusCode}';
    } else if (error.type == DioExceptionType.connectionTimeout) {
      return 'Connection timeout';
    } else if (error.type == DioExceptionType.receiveTimeout) {
      return 'Receive timeout';
    } else if (error.type == DioExceptionType.connectionError) {
      return 'No internet connection. Make sure your backend is running.';
    } else {
      return 'Something went wrong';
    }
  }
}
