import 'package:community_safety_app/core/constants/app.colors.dart';
import 'package:community_safety_app/presentation/bloc/incident_bloc.dart';
import 'package:community_safety_app/presentation/bloc/incident_event.dart';
import 'package:community_safety_app/presentation/bloc/incident_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/incident_model.dart';
import '../../widgets/loading_indicator.dart';

class IncidentDetailScreen extends StatefulWidget {
  final String incidentId;
  final bool canEdit;

  const IncidentDetailScreen({
    super.key,
    required this.incidentId,
    this.canEdit = false,
  });

  @override
  State<IncidentDetailScreen> createState() => _IncidentDetailScreenState();
}

class _IncidentDetailScreenState extends State<IncidentDetailScreen> {
  @override
  void initState() {
    super.initState();
    _loadIncident();
  }

  void _loadIncident() {
    context.read<IncidentBloc>().add(
          IncidentLoadByIdRequested(widget.incidentId),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Incident Details'),
      ),
      body: BlocConsumer<IncidentBloc, IncidentState>(
        listener: (context, state) {
          if (state is IncidentError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is IncidentLoading) {
            return const LoadingIndicator();
          }

          if (state is IncidentDetailLoaded) {
            return _buildIncidentDetail(state.incident);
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
                  'Failed to load incident details',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _loadIncident,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildIncidentDetail(IncidentModel incident) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Badge
          _buildStatusBadge(incident.status),
          const SizedBox(height: 16),

          // Title
          Text(
            incident.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),

          // Type and Priority
          Row(
            children: [
              Chip(
                label: Text(AppStrings.getIncidentType(incident.incidentType)),
                backgroundColor: AppColors.primary.withOpacity(0.1),
                labelStyle: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Chip(
                label: Text(AppStrings.getPriority(incident.priority)),
                backgroundColor: AppColors.getPriorityColor(incident.priority)
                    .withOpacity(0.1),
                labelStyle: TextStyle(
                  color: AppColors.getPriorityColor(incident.priority),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Description
          _buildSection(
            'Description',
            incident.description,
            Icons.description,
          ),
          const SizedBox(height: 16),

          // Location
          _buildSection(
            'Location',
            incident.location.address,
            Icons.location_on,
          ),
          const SizedBox(height: 16),

          // Reported By
          if (incident.reportedByUser != null)
            _buildSection(
              'Reported By',
              incident.reportedByUser!.name,
              Icons.person,
            ),
          const SizedBox(height: 8),

          // Reported At
          _buildSection(
            'Reported At',
            DateFormat('MMM dd, yyyy - hh:mm a').format(incident.createdAt),
            Icons.access_time,
          ),
          const SizedBox(height: 16),

          // Verification Info (if verified/rejected)
          if (incident.status == 'verified' || incident.status == 'rejected') ...[
            const Divider(height: 32),
            if (incident.verifiedByUser != null)
              _buildSection(
                incident.status == 'verified' ? 'Verified By' : 'Reviewed By',
                incident.verifiedByUser!.name,
                Icons.verified_user,
              ),
            if (incident.verificationNote != null) ...[
              const SizedBox(height: 16),
              _buildSection(
                'Note',
                incident.verificationNote!,
                Icons.note,
              ),
            ],
          ],

          // Resolved Info
          if (incident.status == 'resolved' && incident.resolvedAt != null) ...[
            const SizedBox(height: 16),
            _buildSection(
              'Resolved At',
              DateFormat('MMM dd, yyyy - hh:mm a').format(incident.resolvedAt!),
              Icons.check_circle,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.getStatusColor(status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.getStatusColor(status),
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getStatusIcon(status),
            size: 18,
            color: AppColors.getStatusColor(status),
          ),
          const SizedBox(width: 8),
          Text(
            AppStrings.getStatus(status),
            style: TextStyle(
              color: AppColors.getStatusColor(status),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'reported':
        return Icons.report_problem;
      case 'verified':
        return Icons.verified;
      case 'resolved':
        return Icons.check_circle;
      case 'rejected':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }

  Widget _buildSection(String title, String content, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}