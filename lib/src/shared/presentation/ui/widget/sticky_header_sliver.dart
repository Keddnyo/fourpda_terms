import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/theme/get_color_scheme.dart';

class StickyHeaderSliver extends StatelessWidget {
  const StickyHeaderSliver({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return PinnedHeaderSliver(
      child: Container(
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          border: Border.symmetric(
            horizontal: BorderSide(color: context.colorScheme.primary),
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Text(title),
          ),
        ),
      ),
    );
  }
}
