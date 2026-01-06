import 'package:community_safety_app/core/constants/app.colors.dart';
import 'package:community_safety_app/presentation/bloc/incident_bloc.dart';
import 'package:community_safety_app/presentation/bloc/incident_event.dart';
import 'package:community_safety_app/presentation/bloc/incident_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../widgets/incident_card.dart';
import '../../widgets/loading_indicator.dart';
import 'incident_detail_screen.dart';

class MyIncidentsScreen extends StatefulWidget {
  const MyIncidentsScreen({super.key});

  @override
  State<MyIncidentsScreen> createState() => _MyIncidentsScreenState();
}

class _MyIncidentsScreenState extends State<MyIncidentsScreen> {
  @override
  void initState() {
    super.initState();
    _loadMyIncidents();
  }

  void _loadMyIncidents() {
    context.read<IncidentBloc>().add(IncidentLoadMyIncidentsRequested());
  }

  Future<void> _refreshIncidents() async {
    context.read<IncidentBloc>().add(IncidentLoadMyIncidentsRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<IncidentBloc, IncidentState>(
      listener: (context, state) {
        if (state is IncidentError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        } else if (state is IncidentDeleteSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.success,
            ),
          );
          _loadMyIncidents();
        }
      },
      builder: (context, state) {
        if (state is IncidentLoading) {
          return const LoadingIndicator();
        }

        if (state is IncidentEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.assignment_late_outlined,
                  size: 80,
                  color: AppColors.gray300,
                ),
                const SizedBox(height: 16),
                Text(
                  state.message,
                  style: const TextStyle(
                    fontSize: 18,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    'Start by reporting an incident in your community',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          );
        }

        if (state is IncidentLoaded) {
          return RefreshIndicator(
            onRefresh: _refreshIncidents,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.incidents.length,
              itemBuilder: (context, index) {
                final incident = state.incidents[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: IncidentCard(
                    incident: incident,
                    showActions: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => IncidentDetailScreen(
                            incidentId: incident.id,
                            canEdit: incident.status == 'reported',
                          ),
                        ),
                      ).then((_) => _loadMyIncidents());
                    },
                    onDelete: incident.status == 'reported'
                        ? () {
                            _showDeleteConfirmation(incident.id);
                          }
                        : null,
                  ),
                );
              },
            ),
          );
        }

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 80,
                color: AppColors.error,
              ),
              const SizedBox(height: 16),
              const Text(
                'Failed to load incidents',
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _loadMyIncidents,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(String incidentId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Incident'),
        content: const Text(
          'Are you sure you want to delete this incident? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<IncidentBloc>().add(
                    IncidentDeleteRequested(incidentId),
                  );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}