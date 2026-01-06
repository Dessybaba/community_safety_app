class AppStrings {
  // App Info
  static const String appName = 'Community Safety';
  static const String appTagline = 'Report. Track. Resolve.';

  // Auth
  static const String login = 'Login';
  static const String register = 'Register';
  static const String logout = 'Logout';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String fullName = 'Full Name';
  static const String phoneNumber = 'Phone Number';
  static const String forgotPassword = 'Forgot Password?';
  static const String dontHaveAccount = "Don't have an account?";
  static const String alreadyHaveAccount = 'Already have an account?';
  static const String signUp = 'Sign Up';
  static const String signIn = 'Sign In';

  // Home
  static const String home = 'Home';
  static const String incidents = 'Incidents';
  static const String myIncidents = 'My Incidents';
  static const String profile = 'Profile';

  // Incidents
  static const String reportIncident = 'Report Incident';
  static const String incidentDetails = 'Incident Details';
  static const String incidentTitle = 'Incident Title';
  static const String description = 'Description';
  static const String location = 'Location';
  static const String incidentType = 'Incident Type';
  static const String priority = 'Priority';
  static const String status = 'Status';
  static const String reportedBy = 'Reported By';
  static const String reportedAt = 'Reported At';
  static const String verifiedBy = 'Verified By';
  static const String verifiedAt = 'Verified At';

  // Incident Types
  static const String roadHazard = 'Road Hazard';
  static const String theft = 'Theft';
  static const String flooding = 'Flooding';
  static const String powerOutage = 'Power Outage';
  static const String fireOutbreak = 'Fire Outbreak';
  static const String medicalEmergency = 'Medical Emergency';
  static const String violence = 'Violence';
  static const String vandalism = 'Vandalism';
  static const String other = 'Other';

  // Status
  static const String reported = 'Reported';
  static const String verified = 'Verified';
  static const String resolved = 'Resolved';
  static const String rejected = 'Rejected';

  // Priority
  static const String low = 'Low';
  static const String medium = 'Medium';
  static const String high = 'High';
  static const String critical = 'Critical';

  // Actions
  static const String submit = 'Submit';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String search = 'Search';
  static const String filter = 'Filter';
  static const String refresh = 'Refresh';
  static const String viewDetails = 'View Details';
  static const String addPhoto = 'Add Photo';
  static const String takePhoto = 'Take Photo';
  static const String chooseFromGallery = 'Choose from Gallery';

  // Messages
  static const String loading = 'Loading...';
  static const String noData = 'No data available';
  static const String noIncidents = 'No incidents found';
  static const String errorOccurred = 'An error occurred';
  static const String tryAgain = 'Try Again';
  static const String success = 'Success';
  static const String error = 'Error';

  // Validation
  static const String fieldRequired = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String passwordTooShort = 'Password must be at least 6 characters';
  static const String passwordsDoNotMatch = 'Passwords do not match';
  static const String invalidPhoneNumber = 'Please enter a valid phone number';

  // Helper Methods
  static String getIncidentType(String type) {
    switch (type) {
      case 'road_hazard':
        return roadHazard;
      case 'theft':
        return theft;
      case 'flooding':
        return flooding;
      case 'power_outage':
        return powerOutage;
      case 'fire_outbreak':
        return fireOutbreak;
      case 'medical_emergency':
        return medicalEmergency;
      case 'violence':
        return violence;
      case 'vandalism':
        return vandalism;
      case 'other':
        return other;
      default:
        return type;
    }
  }

  static String getStatus(String statusValue) {
    switch (statusValue) {
      case 'reported':
        return reported;
      case 'verified':
        return verified;
      case 'resolved':
        return resolved;
      case 'rejected':
        return rejected;
      default:
        return statusValue;
    }
  }

  static String getPriority(String priorityValue) {
    switch (priorityValue) {
      case 'low':
        return low;
      case 'medium':
        return medium;
      case 'high':
        return high;
      case 'critical':
        return critical;
      default:
        return priorityValue;
    }
  }
}