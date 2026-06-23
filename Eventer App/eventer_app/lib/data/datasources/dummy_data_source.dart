import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/event_model.dart';
import '../models/notification_model.dart';
import '../models/ticket_model.dart';
import '../models/user_model.dart';

/// Central store of all mock/dummy data.
/// Swap this out for real API calls later without touching any screen.
abstract final class DummyDataSource {
  // ── Users ──────────────────────────────────────────────────────────────────
  static const List<UserModel> users = [
    UserModel(
      id: 'u1',
      name: 'Ashfak Sayem',
      email: 'ashfak@eventhub.io',
      avatarUrl: 'https://i.pravatar.cc/150?img=3',
      bio: 'Professional event organizer with 10+ years of experience creating unforgettable experiences.',
      followerCount: 12500,
      followingCount: 834,
      eventCount: 47,
      isOrganizer: true,
    ),
    UserModel(
      id: 'u2',
      name: 'Maria Garcia',
      email: 'maria@eventhub.io',
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
      bio: 'Music lover and community builder.',
      followerCount: 3200,
      followingCount: 210,
      eventCount: 12,
      isOrganizer: true,
    ),
    UserModel(
      id: 'u3',
      name: 'James Wilson',
      email: 'james@eventhub.io',
      avatarUrl: 'https://i.pravatar.cc/150?img=8',
      followerCount: 890,
      followingCount: 145,
      eventCount: 5,
    ),
    UserModel(
      id: 'current',
      name: 'Alex Johnson',
      email: 'alex@example.com',
      avatarUrl: 'https://i.pravatar.cc/150?img=12',
      bio: 'Event enthusiast. Always looking for the next great experience.',
      followerCount: 241,
      followingCount: 532,
      eventCount: 3,
    ),
  ];

  static UserModel get currentUser => users.last;

  // ── Categories ─────────────────────────────────────────────────────────────
  static List<CategoryModel> get categories => [
        const CategoryModel(
          id: 'all',
          name: 'All',
          iconData: Icons.apps_rounded,
          color: Color(0xFF5669FF),
          isSelected: true,
        ),
        const CategoryModel(
          id: 'sport',
          name: 'Sport',
          iconData: Icons.sports_soccer_rounded,
          color: Color(0xFFFFCC6C),
        ),
        const CategoryModel(
          id: 'music',
          name: 'Music',
          iconData: Icons.music_note_rounded,
          color: Color(0xFFFF7E5F),
        ),
        const CategoryModel(
          id: 'food',
          name: 'Food',
          iconData: Icons.restaurant_rounded,
          color: Color(0xFF43A047),
        ),
        const CategoryModel(
          id: 'art',
          name: 'Art & Culture',
          iconData: Icons.palette_rounded,
          color: Color(0xFFE040FB),
        ),
        const CategoryModel(
          id: 'workshop',
          name: 'Workshop',
          iconData: Icons.handyman_rounded,
          color: Color(0xFF29B6F6),
        ),
        const CategoryModel(
          id: 'conference',
          name: 'Conference',
          iconData: Icons.business_center_rounded,
          color: Color(0xFFFF8A65),
        ),
        const CategoryModel(
          id: 'networking',
          name: 'Networking',
          iconData: Icons.people_alt_rounded,
          color: Color(0xFF26C6DA),
        ),
      ];

  // ── Events ─────────────────────────────────────────────────────────────────
  static const List<EventModel> events = [
    EventModel(
      id: 'e1',
      title: "International Band Music Concert",
      imageUrl: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=600',
      date: '14 December, 2021',
      time: 'Tuesday, 4:00PM - 9:00PM',
      venue: 'Gala Convention Center',
      location: '36 Guild Street London, UK',
      price: 120,
      category: 'music',
      organizerId: 'u1',
      attendeeCount: 320,
      rating: 4.8,
      isLive: true,
      about:
          'Enjoy your favorite dishes and a lovely time with your friends and family and have a great time. Food from local food trucks will be available throughout the evening. This is a once-in-a-lifetime concert featuring the best bands from around the world.',
    ),
    EventModel(
      id: 'e2',
      title: "Women's Leadership Conference 2022",
      imageUrl: 'https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?w=600',
      date: '1st May, 2022',
      time: 'Saturday, 2:00PM - 7:00PM',
      venue: 'Radius Gallery',
      location: 'Santa Cruz, CA',
      price: 75,
      category: 'conference',
      organizerId: 'u2',
      attendeeCount: 185,
      rating: 4.6,
      about:
          'An empowering conference bringing together women leaders from across industries to share insights, strategies, and inspire the next generation.',
    ),
    EventModel(
      id: 'e3',
      title: 'Jo Malone London\u2019s Mother\u2019s Day Presents',
      imageUrl: 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=600',
      date: '10 March, 2022',
      time: 'Thursday, 11:00AM - 3:00PM',
      venue: 'The Covent Garden',
      location: 'London, UK',
      price: 50,
      category: 'workshop',
      organizerId: 'u1',
      attendeeCount: 90,
      rating: 4.9,
      isFavourite: true,
      about:
          'A beautifully curated Mother\u2019s Day experience featuring fragrance workshops, gift wrapping, and complimentary tea.',
    ),
    EventModel(
      id: 'e4',
      title: 'Afro Nation — Music Festival 2022',
      imageUrl: 'https://images.unsplash.com/photo-1429962714451-bb934ecdc4ec?w=600',
      date: '20 June, 2022',
      time: 'Monday, 5:00PM - 11:00PM',
      venue: 'Praia da Rocha',
      location: 'Portim\u00e3o, Portugal',
      price: 210,
      category: 'music',
      organizerId: 'u2',
      attendeeCount: 5000,
      rating: 4.7,
      about:
          'The largest Afrobeats festival in the world, bringing together the biggest names in Afrobeats, amapiano, and Afro-house.',
    ),
    EventModel(
      id: 'e5',
      title: 'Tech Summit — Future of AI 2022',
      imageUrl: 'https://images.unsplash.com/photo-1472653431158-6364773b2a56?w=600',
      date: '5 August, 2022',
      time: 'Friday, 9:00AM - 6:00PM',
      venue: 'ExCeL London',
      location: 'Royal Docks, London',
      price: 299,
      category: 'conference',
      organizerId: 'u1',
      attendeeCount: 2100,
      rating: 4.5,
      about:
          'A full-day summit exploring the cutting edge of artificial intelligence, machine learning, and the ethical implications of tomorrow\u2019s technology.',
    ),
    EventModel(
      id: 'e6',
      title: 'Street Food & Culture Fest',
      imageUrl: 'https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=600',
      date: '18 September, 2022',
      time: 'Sunday, 12:00PM - 8:00PM',
      venue: 'Borough Market',
      location: 'Southwark, London',
      price: 0,
      category: 'food',
      organizerId: 'u2',
      attendeeCount: 740,
      rating: 4.3,
      about:
          'A celebration of global street food culture — over 50 vendors, live cooking demos, and cultural performances throughout the day.',
    ),
  ];

  // ── Tickets ────────────────────────────────────────────────────────────────
  static const List<TicketModel> tickets = [
    TicketModel(
      id: 't1',
      eventId: 'e1',
      ticketType: 'VIP',
      price: 240,
      quantity: 2,
      qrCodeData: 'EVENTHUB-T1-VIP-2021',
      holderName: 'Alex Johnson',
    ),
    TicketModel(
      id: 't2',
      eventId: 'e3',
      ticketType: 'Regular',
      price: 50,
      quantity: 1,
      qrCodeData: 'EVENTHUB-T2-REG-2022',
      holderName: 'Alex Johnson',
      isUsed: true,
    ),
  ];

  // ── Notifications ──────────────────────────────────────────────────────────
  static const List<NotificationModel> notifications = [
    NotificationModel(
      id: 'n1',
      senderName: 'David Silbia',
      avatarUrl: 'https://i.pravatar.cc/150?img=7',
      message: 'Invite Jo Malone London\'s Mother\'s',
      timeAgo: 'Just now',
      type: NotificationType.invite,
    ),
    NotificationModel(
      id: 'n2',
      senderName: 'Adnan Safi',
      avatarUrl: 'https://i.pravatar.cc/150?img=11',
      message: 'Started following you',
      timeAgo: '5 min ago',
      type: NotificationType.follow,
    ),
    NotificationModel(
      id: 'n3',
      senderName: 'Joan Baker',
      avatarUrl: 'https://i.pravatar.cc/150?img=9',
      message: 'Invite A virtual Evening of Smooth Jazz',
      timeAgo: '20 min ago',
      type: NotificationType.invite,
    ),
    NotificationModel(
      id: 'n4',
      senderName: 'Ronald C. Kinch',
      avatarUrl: 'https://i.pravatar.cc/150?img=13',
      message: 'Like you events',
      timeAgo: '1 hr ago',
      type: NotificationType.event,
    ),
    NotificationModel(
      id: 'n5',
      senderName: 'Clara Tolson',
      avatarUrl: 'https://i.pravatar.cc/150?img=16',
      message: 'Join your Event Gala Music Festival',
      timeAgo: '9 hr ago',
      type: NotificationType.event,
    ),
    NotificationModel(
      id: 'n6',
      senderName: 'Jennifer Fritz',
      avatarUrl: 'https://i.pravatar.cc/150?img=19',
      message: 'Invite you International Kids Safe',
      timeAgo: 'Tue, 5:10 pm',
      type: NotificationType.invite,
    ),
    NotificationModel(
      id: 'n7',
      senderName: 'Eric G. Prickett',
      avatarUrl: 'https://i.pravatar.cc/150?img=22',
      message: 'Started following you',
      timeAgo: 'Wed, 3:30 pm',
      type: NotificationType.follow,
    ),
  ];
}
