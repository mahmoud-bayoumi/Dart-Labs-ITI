import '../datasources/dummy_data_source.dart';
import '../models/category_model.dart';
import '../models/event_model.dart';
import '../models/ticket_model.dart';
import '../models/user_model.dart';
import 'event_repository.dart';

/// Concrete implementation backed by [DummyDataSource].
/// Swap constructor injection for a real HTTP client when ready.
class EventRepositoryImpl implements EventRepository {
  const EventRepositoryImpl();

  /// Simulates a brief network delay so loading states can be tested.
  static Future<T> _delay<T>(T value) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return value;
  }

  @override
  Future<List<EventModel>> getEvents() =>
      _delay(DummyDataSource.events);

  @override
  Future<List<EventModel>> getUpcomingEvents() =>
      _delay(DummyDataSource.events.take(4).toList());

  @override
  Future<List<EventModel>> getNearbyEvents() =>
      _delay(DummyDataSource.events.reversed.take(4).toList());

  @override
  Future<List<EventModel>> searchEvents(String query) => _delay(
        DummyDataSource.events
            .where((e) =>
                e.title.toLowerCase().contains(query.toLowerCase()) ||
                e.location.toLowerCase().contains(query.toLowerCase()) ||
                e.category.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );

  @override
  Future<List<EventModel>> getEventsByCategory(String categoryId) =>
      _delay(
        categoryId == 'all'
            ? DummyDataSource.events
            : DummyDataSource.events
                .where((e) => e.category == categoryId)
                .toList(),
      );

  @override
  Future<EventModel?> getEventById(String id) => _delay(
        DummyDataSource.events.cast<EventModel?>().firstWhere(
              (e) => e?.id == id,
              orElse: () => null,
            ),
      );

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
