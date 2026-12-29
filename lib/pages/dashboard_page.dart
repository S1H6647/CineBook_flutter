import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_layout.dart';
import '../models/movie.dart';

import '../widgets/movie_card.dart';
import '../widgets/wordmark.dart';
import '../data/movies.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({
    super.key,
    required this.search,
    required this.city,
    required this.chooseCity,
  });
  final VoidCallback search, chooseCity;
  final String city;
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  MovieStatus status = MovieStatus.showing;
  int slide = 0;
  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 28),
      children: [
        Padding(
          padding: AppLayout.inset,
          child: Row(
            children: [
              const Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Wordmark(),
                ),
              ),
              Flexible(
                flex: 2,
                child: TextButton.icon(
                  onPressed: widget.chooseCity,
                  icon: const Icon(Icons.location_on_outlined, size: 18),
                  label: Text(
                    '${widget.city} ▾',
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Notifications',
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Notifications'),
                    content: const Text('You’re all caught up.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ),
                icon: const Icon(Icons.notifications_none_rounded),
              ),
            ],
          ),
        ),
        Padding(
          padding: AppLayout.inset,
          child: ListTile(
            shape: const RoundedRectangleBorder(
              borderRadius: AppLayout.corners,
            ),
            tileColor: AppColors.card,
            leading: const Icon(Icons.search),
            title: const Text('Search movies', style: AppTextStyles.fieldHint),
            onTap: widget.search,
          ),
        ),
        AppLayout.gap,
        SizedBox(
          height: 170 + scale * 178,
          child: PageView.builder(
            itemCount: featuredMovies.length,
            onPageChanged: (i) => setState(() => slide = i),
            itemBuilder: (_, i) => _Feature(featuredMovies[i]),
          ),
        ),
        AppLayout.gap,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < featuredMovies.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                height: 5,
                width: i == slide ? 24 : 6,
                decoration: BoxDecoration(
                  borderRadius: AppLayout.corners,
                  color: i == slide ? AppColors.accent : AppColors.line,
                ),
              ),
          ],
        ),
        AppLayout.gap,
        Padding(
          padding: AppLayout.inset,
          child: Wrap(
            spacing: 12,
            children: [
              for (final option in MovieStatus.values)
                ChoiceChip(
                  showCheckmark: false,
                  label: Text(option.label),
                  selected: status == option,
                  onSelected: (_) => setState(() => status = option),
                ),
            ],
          ),
        ),
        AppLayout.gap,
        _Shelf(
          key: ValueKey(status),
          items: movies.where((m) => m.status == status).toList(),
        ),
        AppLayout.sectionGap,
        const Padding(
          padding: AppLayout.inset,
          child: Text('Popular movies', style: AppTextStyles.section),
        ),
        AppLayout.gap,
        _Shelf(items: popularMovies, ranked: true),
      ],
    );
  }
}

class _Shelf extends StatelessWidget {
  const _Shelf({super.key, required this.items, this.ranked = false});
  final List<Movie> items;
  final bool ranked;
  @override
  Widget build(BuildContext context) {
    final width = (MediaQuery.sizeOf(context).width * .39).clamp(136.0, 186.0);
    return SizedBox(
      height: MovieCard.height(context, width),
      child: ListView.separated(
        primary: false,
        padding: AppLayout.inset,
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (_, i) => SizedBox(
          width: width,
          child: MovieCard(items[i], rank: ranked ? i + 1 : null),
        ),
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature(this.movie);
  final Movie movie;
  @override
  Widget build(BuildContext context) => Padding(
    padding: AppLayout.inset,
    child: ClipRRect(
      borderRadius: AppLayout.featureCorners,
      child: Stack(
        fit: StackFit.expand,
        children: [
          MovieImage(movie.backdrop),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xB3090B18), AppColors.card],
                stops: [.23, .61, 1],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FEATURED',
                  style: AppTextStyles.wordmark.copyWith(
                    color: AppColors.accent,
                  ),
                ),
                Text(
                  movie.title,
                  style: AppTextStyles.heading,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                MovieInfo(movie),
                AppLayout.gap,
                FilledButton(
                  onPressed: () => showMovie(context, movie),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 48),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: const Text(
                    'View Movie Details',
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
