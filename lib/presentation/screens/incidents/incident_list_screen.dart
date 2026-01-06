import 'package:community_safety_app/core/constants/app.colors.dart';
import 'package:community_safety_app/presentation/bloc/incident_bloc.dart';
import 'package:community_safety_app/presentation/bloc/incident_event.dart';
import 'package:community_safety_app/presentation/bloc/incident_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_strings.dart';
import '../../widgets/incident_card.dart';
import '../../widgets/loading_indicator.dart';
import 'incident_detail_screen.dart';

class IncidentListScreen extends StatefulWidget {
  const IncidentListScreen({super.key});

  @override
  State<IncidentListScreen> createState() => _IncidentListScreenState();
}

class _IncidentListScreenState extends State<IncidentListScreen> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _refreshIncidents() async {
    context.read<IncidentBloc>().add(IncidentRefreshRequested());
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
              action: SnackBarAction(
                label: 'Retry',
                textColor: AppColors.white,
                onPressed: () {
                  context.read<IncidentBloc>().add(
                        const IncidentLoadRequested(),
                      );
                },
              ),
            ),
          );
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
                  Icons.assignment_outlined,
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
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _refreshIncidents,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Refresh'),
                ),
              ],
            ),
          );
        }

        if (state is IncidentLoaded) {
          return RefreshIndicator(
            onRefresh: _refreshIncidents,
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: state.incidents.length,
              itemBuilder: (context, index) {
                final incident = state.incidents[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: IncidentCard(
                    incident: incident,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => IncidentDetailScreen(
                            incidentId: incident.id,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        }

        // Default/Error state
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
                'Something went wrong',
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _refreshIncidents,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ],
          ),
        );
      },
    );
  }
}