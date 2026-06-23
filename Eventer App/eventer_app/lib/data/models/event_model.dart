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
}
