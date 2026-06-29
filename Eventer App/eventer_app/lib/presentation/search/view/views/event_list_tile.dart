import 'package:cached_network_image/cached_network_image.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/data/models/event_model.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:flutter/material.dart';

class EventListTile extends StatelessWidget {
  const EventListTile({super.key, required this.event, this.onTap});

  final EventModel event;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isFav = FavoritesService.instance.isFavorite(event.id);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: event.imageUrl,
                width: 74,
                height: 74,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  width: 74,
                  height: 74,
                  color: AppColors.backgroundLight,
                ),
                errorWidget: (_, __, ___) => Container(
                  width: 74,
                  height: 74,
                  color: AppColors.backgroundLight,
                  child: const Icon(Icons.image_not_supported_outlined,
                      color: AppColors.iconGray),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.date.toUpperCase(),
                    style: AppTextStyles.labelDate.copyWith(fontSize: 11),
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
                          size: 13, color: AppColors.textSecondary),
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
            GestureDetector(
              onTap: () => FavoritesService.instance.toggle(event.id),
              child: Icon(
                isFav
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: isFav
                    ? AppColors.primary
                    : AppColors.iconGray,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
