import 'package:dio/dio.dart';
import 'package:eventer_app/core/config/api_config.dart';
import 'package:eventer_app/data/models/event_model.dart';

class TicketmasterApiClient {
  TicketmasterApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        queryParameters: {
          'apikey': ApiConfig.ticketmasterApiKey,
        },
      ),
    );
  }

  late final Dio _dio;

  /// Fetch events from `/events.json`
  Future<List<EventModel>> getEvents({
    String? keyword,
    String? classificationName,
    String? city,
    String? sort,
    int size = 20,
    String? locale,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'size': size,
      };
      
      if (keyword != null && keyword.isNotEmpty) queryParams['keyword'] = keyword;
      if (classificationName != null && classificationName.isNotEmpty && classificationName != 'all') {
        queryParams['classificationName'] = classificationName;
      }
      if (city != null && city.isNotEmpty) queryParams['city'] = city;
      if (sort != null && sort.isNotEmpty) queryParams['sort'] = sort;
      if (locale != null && locale.isNotEmpty) queryParams['locale'] = locale;

      final response = await _dio.get('/events.json', queryParameters: queryParams);
      
      return _parseEvents(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Fetch a single event by ID
  Future<EventModel?> getEventById(String id, {String? locale}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (locale != null && locale.isNotEmpty) queryParams['locale'] = locale;
      
      final response = await _dio.get('/events/$id.json', queryParameters: queryParams);
      
      if (response.data != null) {
        return EventModel.fromJson(response.data as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  List<EventModel> _parseEvents(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      final embedded = responseData['_embedded'];
      if (embedded is Map<String, dynamic>) {
        final eventsList = embedded['events'];
        if (eventsList is List) {
          return eventsList
              .map((e) => EventModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }
    }
    return [];
  }
}
