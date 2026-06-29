import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  StorageService._();
  static final StorageService instance = StorageService._();

  SharedPreferences? _prefs;
  final _secure = const FlutterSecureStorage();

  Future<SharedPreferences> get prefs async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  // ── Onboarding ────────────────────────────────────────────────────
  Future<bool> isOnboardingDone() async {
    final p = await prefs;
    return p.getBool('onboarding_done') ?? false;
  }

  Future<void> setOnboardingDone() async {
    final p = await prefs;
    await p.setBool('onboarding_done', true);
  }

  // ── Auth (SharedPreferences) ────────────────────────────────────────
  Future<bool> isSignedUp() async {
    final p = await prefs;
    return p.containsKey('user_email');
  }

  Future<Map<String, String>?> getSignedUpUser() async {
    final p = await prefs;
    final email = p.getString('user_email');
    final password = p.getString('user_password');
    final name = p.getString('user_name');
    if (email == null || password == null) return null;
    return {'name': name ?? '', 'email': email, 'password': password};
  }

  Future<void> saveSignedUpUser(String name, String email, String password) async {
    final p = await prefs;
    await p.setString('user_name', name);
    await p.setString('user_email', email);
    await p.setString('user_password', password);
  }

  Future<bool> isLoggedIn() async {
    final p = await prefs;
    return p.getBool('logged_in') ?? false;
  }

  Future<void> setLoggedIn(bool value) async {
    final p = await prefs;
    await p.setBool('logged_in', value);
  }

  // ── Remember Me (SecureStorage) ────────────────────────────────────
  Future<bool> hasRememberedCredentials() async {
    final email = await _secure.read(key: 'remembered_email');
    final password = await _secure.read(key: 'remembered_password');
    return email != null && password != null;
  }

  Future<Map<String, String>?> getRememberedCredentials() async {
    final email = await _secure.read(key: 'remembered_email');
    final password = await _secure.read(key: 'remembered_password');
    if (email == null || password == null) return null;
    return {'email': email, 'password': password};
  }

  Future<void> saveRememberedCredentials(String email, String password) async {
    await _secure.write(key: 'remembered_email', value: email);
    await _secure.write(key: 'remembered_password', value: password);
  }

  Future<void> clearRememberedCredentials() async {
    await _secure.delete(key: 'remembered_email');
    await _secure.delete(key: 'remembered_password');
  }

  // ── Favorites ──────────────────────────────────────────────────────
  Future<Set<String>> getFavoriteIds() async {
    final p = await prefs;
    final raw = p.getString('favorite_event_ids') ?? '[]';
    final list = jsonDecode(raw) as List;
    return list.cast<String>().toSet();
  }

  Future<void> toggleFavorite(String eventId) async {
    final ids = await getFavoriteIds();
    if (ids.contains(eventId)) {
      ids.remove(eventId);
    } else {
      ids.add(eventId);
    }
    final p = await prefs;
    await p.setString('favorite_event_ids', jsonEncode(ids.toList()));
  }

  Future<void> addFavorite(String eventId) async {
    final ids = await getFavoriteIds();
    ids.add(eventId);
    final p = await prefs;
    await p.setString('favorite_event_ids', jsonEncode(ids.toList()));
  }

  Future<void> removeFavorite(String eventId) async {
    final ids = await getFavoriteIds();
    ids.remove(eventId);
    final p = await prefs;
    await p.setString('favorite_event_ids', jsonEncode(ids.toList()));
  }

  // ── Event JSON cache (for API events saved as favourites) ──────────
  static const String _eventJsonPrefix = 'event_json_';

  /// Persist the full JSON of an event so it can be reconstructed later.
  Future<void> saveEventJson(String eventId, Map<String, dynamic> json) async {
    final p = await prefs;
    await p.setString('$_eventJsonPrefix$eventId', jsonEncode(json));
  }

  /// Retrieve the cached JSON for a single event, or null if not cached.
  Future<Map<String, dynamic>?> getEventJson(String eventId) async {
    final p = await prefs;
    final raw = p.getString('$_eventJsonPrefix$eventId');
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  /// Return cached JSONs for all currently-favourited event IDs.
  Future<List<Map<String, dynamic>>> getAllSavedEventJsons() async {
    final ids = await getFavoriteIds();
    final result = <Map<String, dynamic>>[];
    for (final id in ids) {
      final json = await getEventJson(id);
      if (json != null) result.add(json);
    }
    return result;
  }

  /// Remove the cached JSON for an event (called when un-favouriting).
  Future<void> removeEventJson(String eventId) async {
    final p = await prefs;
    await p.remove('$_eventJsonPrefix$eventId');
  }
}
