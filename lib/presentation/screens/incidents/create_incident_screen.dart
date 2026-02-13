import 'package:community_safety_app/core/constants/app.colors.dart';
import 'package:community_safety_app/presentation/bloc/incident_bloc.dart';
import 'package:community_safety_app/presentation/bloc/incident_event.dart';
import 'package:community_safety_app/presentation/bloc/incident_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_strings.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class CreateIncidentScreen extends StatefulWidget {
  const CreateIncidentScreen({super.key});

  @override
  State<CreateIncidentScreen> createState() => _CreateIncidentScreenState();
}

class _CreateIncidentScreenState extends State<CreateIncidentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  final _addressController = TextEditingController();

  String _selectedType = 'road_hazard';
  String _selectedPriority = 'medium';

  // Location coordinates
  double? _latitude;
  double? _longitude;

  final List<Map<String, dynamic>> _incidentTypes = [
    {
      'value': 'road_hazard',
      'label': 'Road Hazard',
      'icon': Icons.warning_amber,
    },
    {'value': 'theft', 'label': 'Theft', 'icon': Icons.security},
    {'value': 'flooding', 'label': 'Flooding', 'icon': Icons.water_damage},
    {'value': 'power_outage', 'label': 'Power Outage', 'icon': Icons.power_off},
    {'value': 'fire', 'label': 'Fire', 'icon': Icons.local_fire_department},
    {
      'value': 'medical_emergency',
      'label': 'Medical Emergency',
      'icon': Icons.medical_services,
    },
    {'value': 'other', 'label': 'Other', 'icon': Icons.more_horiz},
  ];

  final List<Map<String, dynamic>> _priorities = [
    {'value': 'low', 'label': 'Low', 'color': AppColors.priorityLow},
    {'value': 'medium', 'label': 'Medium', 'color': AppColors.priorityMedium},
    {'value': 'high', 'label': 'High', 'color': AppColors.priorityHigh},
    {
      'value': 'critical',
      'label': 'Critical',
      'color': AppColors.priorityCritical,
    },
  ];

  @override
  void dispose() {
    _descriptionController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      // Check if coordinates are available
      if (_latitude == null || _longitude == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please provide location coordinates'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      context.read<IncidentBloc>().add(
        IncidentCreateRequested(
          description: _descriptionController.text.trim(),
          incidentType: _selectedType,
          address: _addressController.text.trim(),
          latitude: _latitude!,
          longitude: _longitude!,
          priority: _selectedPriority,
        ),
      );
    }
  }

  Future<void> _getCurrentLocation() async {
    // TODO: Implement using geolocator package
    // For now, using default Lagos coordinates
    // You should replace this with actual geolocation
    setState(() {
      _latitude = 6.5244;
      _longitude = 3.3792;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Location coordinates set'),
        backgroundColor: AppColors.success,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report Incident')),
      body: BlocConsumer<IncidentBloc, IncidentState>(
        listener: (context, state) {
          if (state is IncidentCreateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.of(context).pop(true);
          } else if (state is IncidentError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is IncidentLoading;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Description
                  CustomTextField(
                    controller: _descriptionController,
                    labelText: AppStrings.description,
                    hintText: 'Provide detailed description of the incident',
                    prefixIcon: Icons.description,
                    enabled: !isLoading,
                    maxLines: 5,
                    maxLength: 1000,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.fieldRequired;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Incident Type
                  const Text(
                    'Incident Type',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonFormField<String>(
                      value: _selectedType,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      ),
                      items: _incidentTypes.map((type) {
                        return DropdownMenuItem<String>(
                          value: type['value'] as String,
                          child: Row(
                            children: [
                              Icon(
                                type['icon'] as IconData,
                                size: 20,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 12),
                              Text(type['label'] as String),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: isLoading
                          ? null
                          : (value) {
                              setState(() {
                                _selectedType = value!;
                              });
                            },
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Location Address
                  CustomTextField(
                    controller: _addressController,
                    labelText: AppStrings.location,
                    hintText: 'Enter location/address',
                    prefixIcon: Icons.location_on,
                    enabled: !isLoading,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.fieldRequired;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),

                  // Get Location Button
                  OutlinedButton.icon(
                    onPressed: isLoading ? null : _getCurrentLocation,
                    icon: Icon(
                      _latitude != null
                          ? Icons.check_circle
                          : Icons.my_location,
                      color: _latitude != null ? AppColors.success : null,
                    ),
                    label: Text(
                      _latitude != null
                          ? 'Location Set (${_latitude!.toStringAsFixed(4)}, ${_longitude!.toStringAsFixed(4)})'
                          : 'Get Current Location',
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(
                        color: _latitude != null
                            ? AppColors.success
                            : AppColors.border,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Priority
                  const Text(
                    'Priority Level',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _priorities.map((priority) {
                      final isSelected = _selectedPriority == priority['value'];
                      return ChoiceChip(
                        label: Text(priority['label']),
                        selected: isSelected,
                        onSelected: isLoading
                            ? null
                            : (selected) {
                                setState(() {
                                  _selectedPriority = priority['value'];
                                });
                              },
                        backgroundColor: AppColors.gray100,
                        selectedColor: priority['color'],
                        labelStyle: TextStyle(
                          color: isSelected
                              ? AppColors.white
                              : AppColors.textPrimary,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),

                  // Submit Button
                  CustomButton(
                    text: AppStrings.submit,
                    onPressed: isLoading ? null : _handleSubmit,
                    isLoading: isLoading,
                    icon: Icons.send,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
