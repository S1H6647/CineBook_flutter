import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_layout.dart';

import '../data/movies.dart';
import '../widgets/movie_card.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key, required this.focus});
  final FocusNode focus;
  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String query = '', genre = 'All';
  @override
  Widget build(BuildContext context) {
    final results = movies
        .where(
          (m) =>
              m.title.toLowerCase().contains(query) &&
              (genre == 'All' || m.genres.contains(genre)),
        )
        .toList();
    return LayoutBuilder(
      builder: (context, bounds) {
        final columns = (bounds.maxWidth / 172).floor().clamp(2, 6);
        final width = (bounds.maxWidth - 40 - 14 * (columns - 1)) / columns;
        return CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(AppLayout.gutter),
              sliver: SliverList.list(
                children: [
                  const Text('Explore', style: AppTextStyles.heading),
                  AppLayout.gap,
                  TextField(
                    focusNode: widget.focus,
                    onChanged: (value) =>
                        setState(() => query = value.trim().toLowerCase()),
                    textInputAction: TextInputAction.search,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: AppColors.card,
                      hintText: 'Search movies',
                      border: OutlineInputBorder(
                        borderRadius: AppLayout.corners,
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  AppLayout.gap,
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 8,
                      children: [
                        for (final item in ['All', ...genres])
                          ChoiceChip(
                            label: Text(item),
                            selected: item == genre,
                            onSelected: (_) => setState(() => genre = item),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (results.isEmpty)
              const SliverToBoxAdapter(
                child: Center(
                  child: Text(
                    'No movies match your search.',
                    style: AppTextStyles.body,
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                sliver: SliverGrid.builder(
                  itemCount: results.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    mainAxisExtent: MovieCard.height(context, width),
                  ),
                  itemBuilder: (_, i) => MovieCard(results[i]),
                ),
              ),
          ],
        );
      },
    );
  }
}
