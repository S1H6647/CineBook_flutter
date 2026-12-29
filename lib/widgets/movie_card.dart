import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_layout.dart';
import '../models/movie.dart';

class MovieImage extends StatelessWidget {
  const MovieImage(this.path, {super.key});
  final String path;
  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.elevated,
    child: Image.asset(
      path,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => const Center(
        child: Icon(Icons.movie_outlined, color: AppColors.muted),
      ),
    ),
  );
}

class MovieInfo extends StatelessWidget {
  const MovieInfo(this.movie, {super.key});
  final Movie movie;
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 10,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(
        '★ ${movie.rating}',
        style: AppTextStyles.title.copyWith(color: AppColors.accent),
      ),
      Text(
        '${movie.genres.first}  •  ${movie.runtime}',
        style: AppTextStyles.title,
      ),
    ],
  );
}

void showMovie(BuildContext context, Movie movie) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: AppLayout.corners,
                child: MovieImage(movie.backdrop),
              ),
            ),
            AppLayout.gap,
            Text(movie.title, style: AppTextStyles.heading),
            MovieInfo(movie),
            AppLayout.gap,
            Text(movie.description, style: AppTextStyles.body),
            AppLayout.gap,
            Text(movie.genres.join('  /  '), style: AppTextStyles.title),
            Text(
              '${movie.status.label}  •  ${MaterialLocalizations.of(context).formatMediumDate(movie.releaseDate)} ${movie.releaseDate.year}',
              style: AppTextStyles.caption,
            ),
          ],
        ),
      ),
    ),
  );
}

class MovieCard extends StatelessWidget {
  const MovieCard(this.movie, {super.key, this.rank});
  final Movie movie;
  final int? rank;
  static double height(BuildContext context, double width) =>
      width * 1.5 + 16 + MediaQuery.textScalerOf(context).scale(48);
  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: AppLayout.corners,
    onTap: () => showMovie(context, movie),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: AppLayout.corners,
            child: Stack(
              fit: StackFit.expand,
              children: [
                MovieImage(movie.poster),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.bg.withValues(alpha: .92),
                      borderRadius: AppLayout.corners,
                    ),
                    child: Text(
                      rank == null ? '★ ${movie.rating}' : '#$rank',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          movie.title,
          style: AppTextStyles.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '${movie.genres.first} · ${movie.runtime}',
          style: AppTextStyles.caption,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}
