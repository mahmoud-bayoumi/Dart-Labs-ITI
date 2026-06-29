abstract final class ApiConfig {
  /// Ticketmaster Discovery API Key.
  static const String ticketmasterApiKey = String.fromEnvironment(
    'TICKETMASTER_API_KEY',
    defaultValue: 'pf4VL1bBp53cp0fsU4hu1V3THtD72Ctw',
  );

  /// Ticketmaster API Base URL
  static const String baseUrl = 'https://app.ticketmaster.com/discovery/v2';
}
