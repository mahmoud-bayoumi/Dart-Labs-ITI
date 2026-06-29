import 'package:intl/intl.dart';

/// Plain data model for an Event.
class EventModel {
  const EventModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.date,
    required this.time,
    required this.venue,
    required this.location,
    required this.price,
    required this.category,
    required this.organizerId,
    this.isFavourite = false,
    this.attendeeCount = 0,
    this.rating = 0.0,
    this.about = '',
    this.isLive = false,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as String? ?? '';
    final title = json['name'] as String? ?? 'Untitled Event';
    
    final images = json['images'] as List?;
    String imageUrl = '';
    if (images != null && images.isNotEmpty) {
      imageUrl = images.first['url'] as String? ?? '';
    }

    String date = '';
    String time = '';
    final dates = json['dates']?['start'];
    if (dates != null) {
      final localDate = dates['localDate'] as String?;
      if (localDate != null) {
        try {
          final parsedDate = DateTime.parse(localDate);
          date = DateFormat('dd MMM, yyyy').format(parsedDate);
        } catch (_) {
          date = localDate;
        }
      }
      final localTime = dates['localTime'] as String?;
      if (localTime != null) {
        try {
          final parts = localTime.split(':');
          if (parts.length >= 2) {
            final hour = int.parse(parts[0]);
            final minute = int.parse(parts[1]);
            final tempDate = DateTime(2020, 1, 1, hour, minute);
            time = DateFormat('hh:mm a').format(tempDate);
          } else {
            time = localTime;
          }
        } catch (_) {
          time = localTime;
        }
      }
    }

    final embedded = json['_embedded'];
    final venues = embedded?['venues'] as List?;
    final venueObj = (venues != null && venues.isNotEmpty) ? venues.first : null;
    final venueName = venueObj?['name'] as String? ?? 'TBA';
    
    final city = venueObj?['city']?['name'] as String? ?? '';
    final state = venueObj?['state']?['stateCode'] as String? ?? venueObj?['state']?['name'] as String? ?? '';
    final location = city.isNotEmpty ? (state.isNotEmpty ? '$city, $state' : city) : 'TBA';

    final priceRanges = json['priceRanges'] as List?;
    double price = 0.0;
    if (priceRanges != null && priceRanges.isNotEmpty) {
      price = (priceRanges.first['min'] as num?)?.toDouble() ?? 0.0;
    }

    final classifications = json['classifications'] as List?;
    String segmentName = 'music';
    if (classifications != null && classifications.isNotEmpty) {
      final firstClass = classifications.first as Map?;
      final segment = firstClass?['segment'] as Map?;
      segmentName = segment?['name'] as String? ?? 'music';
    }
        
    String categoryId = 'music';
    final lowerSegment = segmentName.toLowerCase();
    if (lowerSegment.contains('sport')) {
      categoryId = 'sport';
    } else if (lowerSegment.contains('art') || lowerSegment.contains('theatre')) {
      categoryId = 'art';
    } else if (lowerSegment.contains('film') || lowerSegment.contains('movie')) {
      categoryId = 'movie';
    } else if (lowerSegment.contains('food') || lowerSegment.contains('restaurant')) {
      categoryId = 'food';
    } else if (lowerSegment.contains('workshop') || lowerSegment.contains('tech')) {
      categoryId = 'workshop';
    }

    final about = json['info'] as String? ?? json['description'] as String? ?? 'No description available.';

    final hash = id.hashCode.abs();
    final attendeeCount = (hash % 300) + 50;
    final rating = 4.0 + (hash % 10) / 10.0;

    return EventModel(
      id: id,
      title: title,
      imageUrl: imageUrl,
      date: date,
      time: time,
      venue: venueName,
      location: location,
      price: price,
      category: categoryId,
      organizerId: 'u1',
      about: about,
      attendeeCount: attendeeCount,
      rating: rating,
    );
  }

  final String id;
  final String title;
  final String imageUrl;
  final String date;
  final String time;
  final String venue;
  final String location;
  final double price;
  final String category;
  final String organizerId;
  final bool isFavourite;
  final int attendeeCount;
  final double rating;
  final String about;
  final bool isLive;

  EventModel copyWith({
    String? id,
    String? title,
    String? imageUrl,
    String? date,
    String? time,
    String? venue,
    String? location,
    double? price,
    String? category,
    String? organizerId,
    bool? isFavourite,
    int? attendeeCount,
    double? rating,
    String? about,
    bool? isLive,
  }) =>
      EventModel(
        id: id ?? this.id,
        title: title ?? this.title,
        imageUrl: imageUrl ?? this.imageUrl,
        date: date ?? this.date,
        time: time ?? this.time,
        venue: venue ?? this.venue,
        location: location ?? this.location,
        price: price ?? this.price,
        category: category ?? this.category,
        organizerId: organizerId ?? this.organizerId,
        isFavourite: isFavourite ?? this.isFavourite,
        attendeeCount: attendeeCount ?? this.attendeeCount,
        rating: rating ?? this.rating,
        about: about ?? this.about,
        isLive: isLive ?? this.isLive,
      );

  /// Serialize to a plain Map for local storage (SharedPreferences).
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'imageUrl': imageUrl,
        'date': date,
        'time': time,
        'venue': venue,
        'location': location,
        'price': price,
        'category': category,
        'organizerId': organizerId,
        'isFavourite': isFavourite,
        'attendeeCount': attendeeCount,
        'rating': rating,
        'about': about,
        'isLive': isLive,
      };

  /// Reconstruct from a Map previously written by [toJson].
  factory EventModel.fromStoredJson(Map<String, dynamic> json) => EventModel(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? 'Untitled',
        imageUrl: json['imageUrl'] as String? ?? '',
        date: json['date'] as String? ?? '',
        time: json['time'] as String? ?? '',
        venue: json['venue'] as String? ?? 'TBA',
        location: json['location'] as String? ?? 'TBA',
        price: (json['price'] as num?)?.toDouble() ?? 0.0,
        category: json['category'] as String? ?? 'music',
        organizerId: json['organizerId'] as String? ?? 'u1',
        isFavourite: json['isFavourite'] as bool? ?? false,
        attendeeCount: json['attendeeCount'] as int? ?? 0,
        rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
        about: json['about'] as String? ?? '',
        isLive: json['isLive'] as bool? ?? false,
      );
}
