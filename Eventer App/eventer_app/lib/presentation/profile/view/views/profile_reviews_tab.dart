import 'package:flutter/material.dart';
import 'profile_review_card.dart';

/// Reviews tab content for the Profile screen — list of user reviews.
class ProfileReviewsTab extends StatelessWidget {
  const ProfileReviewsTab({super.key});

  static const _reviews = [
    (
      name: 'Rocks Velkeinjen',
      date: '10 Feb',
      avatarUrl: 'https://i.pravatar.cc/150?img=31',
      rating: 4,
      review:
          'Cinemas is the ultimate experience to see new movies in Gold Class or Vmax. Find a cinema near you.',
    ),
    (
      name: 'Angelina Zolly',
      date: '12 Feb',
      avatarUrl: 'https://i.pravatar.cc/150?img=47',
      rating: 5,
      review:
          'Absolutely amazing event! Everything was well-organized and the venue was perfect. Highly recommend!',
    ),
    (
      name: 'Marcus Fender',
      date: '14 Feb',
      avatarUrl: 'https://i.pravatar.cc/150?img=53',
      rating: 4,
      review:
          'Great experience overall. The lineup was fantastic and the sound quality was top-notch.',
    ),
    (
      name: 'Priya Malhotra',
      date: '18 Feb',
      avatarUrl: 'https://i.pravatar.cc/150?img=44',
      rating: 5,
      review:
          'One of the best events I have attended. Will definitely be coming back next year!',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _reviews
          .map((r) => ProfileReviewCard(
                name: r.name,
                date: r.date,
                avatarUrl: r.avatarUrl,
                rating: r.rating,
                review: r.review,
              ))
          .toList(),
    );
  }
}
