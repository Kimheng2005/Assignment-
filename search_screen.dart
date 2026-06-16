import 'package:ecommerce_app/state_module/detail_screen.dart';
import 'package:ecommerce_app/state_module/product_model.dart';
import 'package:ecommerce_app/state_module/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:cached_network_image/cached_network_image.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  List<Product> _results = [];
  bool _hasSearched = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    final provider = context.read<ProductProvider>();
    setState(() {
      _hasSearched = query.isNotEmpty;
      _results = provider.searchProducts(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Search',
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800)),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SearchBar(
              controller: _controller,
              hintText: 'Search products, categories...',
              leading: const Icon(Icons.search_rounded),
              trailing: [
                if (_controller.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () {
                      _controller.clear();
                      _onSearch('');
                    },
                  )
              ],
              onChanged: _onSearch,
              elevation: const MaterialStatePropertyAll(0),
              backgroundColor: MaterialStatePropertyAll(
                  colorScheme.surfaceVariant.withOpacity(0.5)),
              shape: MaterialStatePropertyAll(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
          Expanded(
            child: !_hasSearched
                ? _EmptySearch()
                : _results.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_off_rounded,
                                size: 64,
                                color: colorScheme.onSurface.withOpacity(0.25)),
                            const SizedBox(height: 16),
                            Text('No results for "${_controller.text}"',
                                style: theme.textTheme.titleMedium?.copyWith(
                                    color: colorScheme.onSurface
                                        .withOpacity(0.5))),
                          ],
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _results.length,
                        separatorBuilder: (_, __) =>
                            Divider(color: colorScheme.outlineVariant, height: 1),
                        itemBuilder: (context, index) {
                          final p = _results[index];
                          return ListTile(
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 8),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: 56,
                                height: 56,
                                color: colorScheme.surfaceVariant
                                    .withOpacity(0.4),
                                padding: const EdgeInsets.all(4),
                                child: CachedNetworkImage(
                                  imageUrl: p.image,
                                  fit: BoxFit.contain,
                                  placeholder: (_, __) => const Center(
                                      child: CircularProgressIndicator(
                                          strokeWidth: 1.5)),
                                  errorWidget: (_, __, ___) =>
                                      const Icon(Icons.broken_image, size: 24),
                                ),
                              ),
                            ),
                            title: Text(
                              p.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 2),
                                Text(
                                  p.category[0].toUpperCase() +
                                      p.category.substring(1),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                      color: colorScheme.primary,
                                      fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  '\$${p.price.toStringAsFixed(2)}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                            trailing: Icon(Icons.chevron_right_rounded,
                                color:
                                    colorScheme.onSurface.withOpacity(0.3)),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => DetailScreen(product: p)),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

class _EmptySearch extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final suggestions = [
      'electronics',
      'jewelery',
      "men's clothing",
      "women's clothing"
    ];
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Popular Categories',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: suggestions.map((s) {
              return Consumer<ProductProvider>(
                builder: (context, provider, _) => ActionChip(
                  label: Text(
                      s[0].toUpperCase() + s.substring(1),
                      style: const TextStyle(fontSize: 13)),
                  avatar: const Icon(Icons.tag_rounded, size: 14),
                  onPressed: () {
                    // navigate to home filtered
                  },
                  backgroundColor:
                      colorScheme.secondaryContainer.withOpacity(0.5),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}