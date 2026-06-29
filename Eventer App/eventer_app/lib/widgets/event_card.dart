import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_dimens.dart';
import '../core/constants/app_text_styles.dart';
import '../data/models/event_model.dart';
import '../data/repositories/favorites_service.dart';

enum EventCardVariant { horizontal, vertical, featured }

class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.event,
    this.onTap,
    this.variant = EventCardVariant.horizontal,
  });

  final EventModel event;
  final VoidCallback? onTap;
  final EventCardVariant variant;

  @override
  Widget build(BuildContext context) {
    return switch (variant) {
      EventCardVariant.horizontal => _HorizontalCard(event: event, onTap: onTap),
      EventCardVariant.vertical   => _VerticalCard(event: event, onTap: onTap),
      EventCardVariant.featured   => _FeaturedCard(event: event, onTap: onTap),
    };
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Featured card
// ─────────────────────────────────────────────────────────────────────────────
class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({required this.event, this.onTap});
  final EventModel event;
  final VoidCallback? onTap;

  String get _day {
    final parts = event.date.split(' ');
    return parts.isNotEmpty ? parts[0] : '';
  }

  String get _month {
    final parts = event.date.split(' ');
    return parts.length > 1
        ? parts[1].replaceAll(',', '').toUpperCase().substring(0, 3)
        : '';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppDimens.radiusCard),
          boxShadow: const [
            BoxShadow(
              color: Color(0x12505588),
              blurRadius: AppDimens.cardShadowBlur,
              offset: Offset(0, AppDimens.cardShadowOffsetY),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppDimens.radiusCard)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: event.imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, __) =>
                          Container(color: AppColors.backgroundLight),
                      errorWidget: (_, __, ___) =>
                          Container(color: AppColors.backgroundLight),
                    ),
                    // Date badge
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _day,
                              style: AppTextStyles.bodyLarge.copyWith(
                                  color: AppColors.primary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700),
                            ),
                            Text(
                              _month,
                              style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.primary, fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Bookmark button – rebuilds when FavoritesService changes
                    Positioned(
                      top: 10,
                      right: 10,
                      child: ListenableBuilder(
                        listenable: FavoritesService.instance,
                        builder: (_, __) {
                          final isFav =
                              FavoritesService.instance.isFavorite(event.id);
                          return GestureDetector(
                            onTap: () => FavoritesService.instance
                                .toggle(event.id, event: event),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: AppColors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                isFav
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                size: 16,
                                color: isFav
                                    ? AppColors.primary
                                    : AppColors.iconGray,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: AppTextStyles.bodyLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _AvatarStack(),
                      const SizedBox(width: 6),
                      Text(
                        '+${event.attendeeCount > 20 ? '20' : event.attendeeCount} Going',
                        style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 12, color: AppColors.textSecondary),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          '${event.venue}, ${event.location}',
                          style: AppTextStyles.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AvatarStack extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const urls = [
      'https://i.pravatar.cc/150?img=1',
      'https://i.pravatar.cc/150?img=2',
    ];
    return SizedBox(
      width: 36,
      height: 22,
      child: Stack(
        children: [
          for (int i = 0; i < urls.length; i++)
            Positioned(
              left: i * 14.0,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 1.5),
                ),
                child: CircleAvatar(
                  radius: 10,
                  backgroundImage: NetworkImage(urls[i]),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Horizontal card
// ─────────────────────────────────────────────────────────────────────────────
class _HorizontalCard extends StatelessWidget {
  const _HorizontalCard({required this.event, this.onTap});
  final EventModel event;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppDimens.eventCardHeight,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppDimens.radiusCard),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F505588),
              blurRadius: AppDimens.cardShadowBlur,
              offset: Offset(0, AppDimens.cardShadowOffsetY),
            ),
          ],
        ),
        child: Row(
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(AppDimens.radiusCard),
              ),
              child: CachedNetworkImage(
                imageUrl: event.imageUrl,
                width: AppDimens.eventCardImageWidth,
                height: AppDimens.eventCardHeight,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  color: AppColors.backgroundLight,
                ),
                errorWidget: (_, __, ___) => Container(
                  color: AppColors.backgroundLight,
                  child: const Icon(Icons.image_not_supported_outlined,
                      color: AppColors.iconGray),
                ),
              ),
            ),
            // Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      event.date.toUpperCase(),
                      style: AppTextStyles.labelDate,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      event.title,
                      style: AppTextStyles.bodyLarge,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(
                            '${event.venue} • ${event.location}',
                            style: AppTextStyles.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Bookmark – rebuilds reactively
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: ListenableBuilder(
                listenable: FavoritesService.instance,
                builder: (_, __) {
                  final isFav =
                      FavoritesService.instance.isFavorite(event.id);
                  return GestureDetector(
                    onTap: () => FavoritesService.instance
                        .toggle(event.id, event: event),
                    child: Icon(
                      isFav
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: isFav ? AppColors.primary : AppColors.iconGray,
                      size: AppDimens.iconSm,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Vertical card
// ─────────────────────────────────────────────────────────────────────────────
class _VerticalCard extends StatelessWidget {
  const _VerticalCard({required this.event, this.onTap});
  final EventModel event;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppDimens.radiusCard),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F505588),
              blurRadius: AppDimens.cardShadowBlur,
              offset: Offset(0, AppDimens.cardShadowOffsetY),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppDimens.radiusCard),
              ),
              child: CachedNetworkImage(
                imageUrl: event.imageUrl,
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    Container(height: 130, color: AppColors.backgroundLight),
                errorWidget: (_, __, ___) =>
                    Container(height: 130, color: AppColors.backgroundLight),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.date.toUpperCase(),
                    style: AppTextStyles.labelDate,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event.title,
                    style: AppTextStyles.bodyLarge,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 12, color: AppColors.textSecondary),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          event.location,
                          style: AppTextStyles.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
