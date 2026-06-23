/// Plain data model for a User / Organizer.
class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    this.bio = '',
    this.followerCount = 0,
    this.followingCount = 0,
    this.eventCount = 0,
    this.isOrganizer = false,
  });

  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final String bio;
  final int followerCount;
  final int followingCount;
  final int eventCount;
  final bool isOrganizer;
}
