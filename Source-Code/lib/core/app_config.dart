abstract final class AppConfig {
  static const weatherApiBaseUrl =
      String.fromEnvironment('MONSOON_WEATHER_API_BASE_URL');
  static const weatherApiKey =
      String.fromEnvironment('MONSOON_WEATHER_API_KEY');
  static const alertsApiBaseUrl =
      String.fromEnvironment('MONSOON_ALERTS_API_BASE_URL');

  static bool get hasLiveWeatherApi =>
      weatherApiBaseUrl.isNotEmpty && weatherApiKey.isNotEmpty;

  static bool get hasLiveAlertsApi => alertsApiBaseUrl.isNotEmpty;

  static String get liveDataStatus {
    if (hasLiveWeatherApi && hasLiveAlertsApi) {
      return 'Live weather and official alerts are configured.';
    }
    if (hasLiveWeatherApi) {
      return 'Live weather is configured; official alerts are unavailable.';
    }
    if (hasLiveAlertsApi) {
      return 'Official alerts are configured; live weather is unavailable.';
    }
    return 'Live weather and alert data are unavailable.';
  }
}
