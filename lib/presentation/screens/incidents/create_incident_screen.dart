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
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _addressController = TextEditingController();

  String _selectedType = 'road_hazard';
  String _selectedPriority = 'medium';

  final List<Map<String, dynamic>> _incidentTypes = [
    {'value': 'road_hazard', 'label': 'Road Hazard', 'icon': Icons.warning_amber},
    {'value': 'theft', 'label': 'Theft', 'icon': Icons.security},
    {'value': 'flooding', 'label': 'Flooding', 'icon': Icons.water_damage},
    {'value': 'power_outage', 'label': 'Power Outage', 'icon': Icons.power_off},
    {'value': 'fire_outbreak', 'label': 'Fire Outbreak', 'icon': Icons.local_fire_department},
    {'value': 'medical_emergency', 'label': 'Medical Emergency', 'icon': Icons.medical_services},
    {'value': 'violence', 'label': 'Violence', 'icon': Icons.dangerous},
    {'value': 'vandalism', 'label': 'Vandalism', 'icon': Icons.broken_image},
    {'value': 'other', 'label': 'Other', 'icon': Icons.more_horiz},
  ];

  final List<Map<String, dynamic>> _priorities = [
    {'value': 'low', 'label': 'Low', 'color': AppColors.priorityLow},
    {'value': 'medium', 'label': 'Medium', 'color': AppColors.priorityMedium},
    {'value': 'high', 'label': 'High', 'color': AppColors.priorityHigh},
    {'value': 'critical', 'label': 'Critical', 'color': AppColors.priorityCritical},
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      context.read<IncidentBloc>().add(
            IncidentCreateRequested(
              title: _titleController.text.trim(),
              description: _descriptionController.text.trim(),
              incidentType: _selectedType,
              address: _addressController.text.trim(),
              priority: _selectedPriority,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Incident'),
      ),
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
                  // Title
                  CustomTextField(
                    controller: _titleController,
                    labelText: AppStrings.incidentTitle,
                    hintText: 'Brief title of the incident',
                    prefixIcon: Icons.title,
                    enabled: !isLoading,
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.fieldRequired;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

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
                              Icon(type['icon'] as IconData, size: 20, color: AppColors.primary),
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

                  // Location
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
                          color: isSelected ? AppColors.white : AppColors.textPrimary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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