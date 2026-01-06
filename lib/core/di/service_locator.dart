import 'package:community_safety_app/presentation/bloc/incident_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/network/api_client.dart';
import '../../data/data_sources/auth_remote_data_source.dart';
import '../../data/data_sources/incident_remote_data_source.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/incident_repository.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';

class ServiceLocator {
  static late SharedPreferences _prefs;
  static late ApiClient _apiClient;
  
  // Data Sources
  static late AuthRemoteDataSource _authRemoteDataSource;
  static late IncidentRemoteDataSource _incidentRemoteDataSource;
  
  // Repositories
  static late AuthRepository _authRepository;
  static late IncidentRepository _incidentRepository;

  // Initialize all dependencies
  static Future<void> init() async {
    // Initialize SharedPreferences
    _prefs = await SharedPreferences.getInstance();
    
    // Initialize API Client
    _apiClient = ApiClient(_prefs);
    
    // Initialize Data Sources
    _authRemoteDataSource = AuthRemoteDataSource(_apiClient);
    _incidentRemoteDataSource = IncidentRemoteDataSource(_apiClient);
    
    // Initialize Repositories
    _authRepository = AuthRepository(_authRemoteDataSource, _prefs);
    _incidentRepository = IncidentRepository(_incidentRemoteDataSource);
  }

  // Getters for Blocs
  static AuthBloc get authBloc => AuthBloc(_authRepository);
  static IncidentBloc get incidentBloc => IncidentBloc(_incidentRepository);
  
  // Getters for Repositories (if needed elsewhere)
  static AuthRepository get authRepository => _authRepository;
  static IncidentRepository get incidentRepository => _incidentRepository;
}