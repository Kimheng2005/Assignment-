import 'package:ecommerce_app/state_module/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            automaticallyImplyLeading: false,
            title: Text('About Us',
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800)),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App logo card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          colorScheme.primary,
                          colorScheme.tertiary,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.shopping_bag_rounded,
                              size: 48, color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'FakeStore',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Version 1.0.0',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // About section
                  _SectionTitle('About the App', theme),
                  const SizedBox(height: 8),
                  Text(
                    'FakeStore is a beautifully crafted Flutter application that showcases products from the Fake Store API. Browse hundreds of products across multiple categories, search instantly, and enjoy a seamless shopping experience.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withOpacity(0.7),
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Features
                  _SectionTitle('Features', theme),
                  const SizedBox(height: 12),
                  ...[
                    (Icons.dark_mode_rounded, 'Light & Dark Mode',
                        'Seamlessly switch between light and dark themes'),
                    (Icons.grid_view_rounded, 'Product Catalog',
                        'Browse products organized by category'),
                    (Icons.search_rounded, 'Smart Search',
                        'Instantly search across titles, categories, and descriptions'),
                    (Icons.info_outline_rounded, 'Product Details',
                        'View full product info, ratings, and descriptions'),
                    (Icons.wifi_off_rounded, 'Error Handling',
                        'Graceful handling of network errors with retry'),
                  ].map((item) => _FeatureTile(
                        icon: item.$1,
                        title: item.$2,
                        subtitle: item.$3,
                        theme: theme,
                        colorScheme: colorScheme,
                      )),
                  const SizedBox(height: 24),

                  // Tech stack
                  _SectionTitle('Tech Stack', theme),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      'Flutter',
                      'Dart',
                      'Provider',
                      'HTTP',
                      'Fake Store API',
                      'Cached Network Image',
                      'Shared Preferences',
                    ]
                        .map((tech) => _TechChip(
                            label: tech,
                            colorScheme: colorScheme,
                            theme: theme))
                        .toList(),
                  ),
                  const SizedBox(height: 24),

                  // Dark mode toggle
                  Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceVariant.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Consumer<ThemeProvider>(
                      builder: (_, tp, __) => SwitchListTile(
                        secondary: Icon(
                          tp.isDark
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                          color: colorScheme.primary,
                        ),
                        title: Text(
                          tp.isDark ? 'Dark Mode' : 'Light Mode',
                          style: theme.textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(tp.isDark
                            ? 'Switch to light theme'
                            : 'Switch to dark theme'),
                        value: tp.isDark,
                        onChanged: (_) => tp.toggleTheme(),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // API credit
                  Center(
                    child: Column(
                      children: [
                        Text(
                          'Powered by',
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface.withOpacity(0.4)),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'fakestoreapi.com',
                          style: theme.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Made with ❤️ using Flutter',
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface.withOpacity(0.4)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _SectionTitle(String text, ThemeData theme) => Text(
      text,
      style:
          theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
    );

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final ThemeData theme;
  final ColorScheme colorScheme;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.theme,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: colorScheme.onPrimaryContainer),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                Text(subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withOpacity(0.5))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;
  final ColorScheme colorScheme;
  final ThemeData theme;

  const _TechChip(
      {required this.label,
      required this.colorScheme,
      required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSecondaryContainer,
              fontWeight: FontWeight.w600)),
    );
  }
}