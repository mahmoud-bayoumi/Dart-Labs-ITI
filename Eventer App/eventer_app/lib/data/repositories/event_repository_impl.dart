import 'package:eventer_app/core/locale/app_locale_notifier.dart';
import '../datasources/dummy_data_source.dart';
import '../datasources/ticketmaster_api_client.dart';
import '../models/category_model.dart';
import '../models/event_model.dart';
import '../models/ticket_model.dart';
import '../models/user_model.dart';
import 'event_repository.dart';

/// Concrete implementation backed by Ticketmaster API and DummyDataSource.
class EventRepositoryImpl implements EventRepository {
  EventRepositoryImpl() : _apiClient = TicketmasterApiClient();

  final TicketmasterApiClient _apiClient;

  /// Simulates a brief network delay so loading states can be tested.
  static Future<T> _delay<T>(T value) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return value;
  }

  String get _currentLocale => AppLocaleNotifier.instance.locale.languageCode;

  @override
  Future<List<EventModel>> getEvents() async {
    try {
      final events = await _apiClient.getEvents(locale: _currentLocale);
      if (events.isNotEmpty) return events;
    } catch (_) {}
    return _delay(DummyDataSource.events);
  }

  @override
  Future<List<EventModel>> getUpcomingEvents() async {
    try {
      final events = await _apiClient.getEvents(sort: 'date,asc', size: 4, locale: _currentLocale);
      if (events.isNotEmpty) return events;
    } catch (_) {}
    return _delay(DummyDataSource.events.take(4).toList());
  }

  @override
  Future<List<EventModel>> getNearbyEvents() async {
    try {
      // Searching globally for demo, could be narrowed down by city if desired.
      final events = await _apiClient.getEvents(size: 4, locale: _currentLocale);
      if (events.isNotEmpty) return events;
    } catch (_) {}
    return _delay(DummyDataSource.events.reversed.take(4).toList());
  }

  @override
  Future<List<EventModel>> searchEvents(String query) async {
    try {
      final events = await _apiClient.getEvents(keyword: query, locale: _currentLocale);
      if (events.isNotEmpty) return events;
    } catch (_) {}
    return _delay(
      DummyDataSource.events
          .where((e) =>
              e.title.toLowerCase().contains(query.toLowerCase()) ||
              e.location.toLowerCase().contains(query.toLowerCase()) ||
              e.category.toLowerCase().contains(query.toLowerCase()))
          .toList(),
    );
  }

  @override
  Future<List<EventModel>> getEventsByCategory(String categoryId) async {
    if (categoryId == 'all') {
      return getEvents();
    }
    
    // Map our local category ID back to a Ticketmaster classification
    String classificationName = categoryId;
    if (categoryId == 'sport') classificationName = 'Sports';
    if (categoryId == 'art') classificationName = 'Arts & Theatre';
    if (categoryId == 'movie') classificationName = 'Film';
    
    try {
      final events = await _apiClient.getEvents(classificationName: classificationName, locale: _currentLocale);
      if (events.isNotEmpty) return events;
    } catch (_) {}
    return _delay(
      DummyDataSource.events.where((e) => e.category == categoryId).toList(),
    );
  }

  @override
  Future<EventModel?> getEventById(String id) async {
    try {
      final event = await _apiClient.getEventById(id, locale: _currentLocale);
      if (event != null) return event;
    } catch (_) {}
    return _delay(
      DummyDataSource.events.cast<EventModel?>().firstWhere(
            (e) => e?.id == id,
            orElse: () => null,
          ),
    );
  }

  @override
  Future<List<CategoryModel>> getCategories() =>
      _delay(DummyDataSource.categories);

  @override
  Future<UserModel?> getCurrentUser() =>
      _delay(DummyDataSource.currentUser);

  @override
  Future<UserModel?> getUserById(String id) => _delay(
        DummyDataSource.users.cast<UserModel?>().firstWhere(
              (u) => u?.id == id,
              orElse: () => null,
            ),
      );

  @override
  Future<List<TicketModel>> getUserTickets() =>
      _delay(DummyDataSource.tickets);
}
