import '../models/category_model.dart';
import '../models/event_model.dart';
import '../models/ticket_model.dart';
import '../models/user_model.dart';

/// Abstract contract for event data operations.
/// Implement this with a real API client when ready.
abstract class EventRepository {
  Future<List<EventModel>> getEvents();
  Future<List<EventModel>> getUpcomingEvents();
  Future<List<EventModel>> getNearbyEvents();
  Future<List<EventModel>> searchEvents(String query);
  Future<List<EventModel>> getEventsByCategory(String categoryId);
  Future<EventModel?> getEventById(String id);
  Future<List<CategoryModel>> getCategories();
  Future<UserModel?> getCurrentUser();
  Future<UserModel?> getUserById(String id);
  Future<List<TicketModel>> getUserTickets();
}
