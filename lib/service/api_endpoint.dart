class ApiEndpoint {
  static const String baseUrl =
      'https://vardhanamtech.com/kdata/app/fitness_api?';
  static const String focusAreas = 'endpoint=focus_areas';
  static const String programsLevel = 'endpoint=programs&level=';
  static const String focusAreasProgram = 'endpoint=programs&area=';
  static const String programRoutines = 'endpoint=program_routines&id=';
  static const String routineDetails = 'endpoint=routine_details&id=';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
