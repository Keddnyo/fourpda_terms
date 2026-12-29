import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/theme/get_color_scheme.dart';

class SelectableListTile extends StatelessWidget {
  const SelectableListTile({
    super.key,
    required this.title,
    required this.isSelected,
    this.onTap,
    this.onLongPress,
  });

  final String title;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(isSelected ? Icons.check : Icons.arrow_right),
      title: Text(title),
      onTap: onTap,
      onLongPress: onLongPress,
      selected: isSelected,
      selectedTileColor: context.colorScheme.secondaryContainer,
    );
  }
}
