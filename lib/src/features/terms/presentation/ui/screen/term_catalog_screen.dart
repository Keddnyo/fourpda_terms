import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/l10n/get_localizations.dart';
import '../../../../../shared/presentation/ui/snackbar.dart';
import '../../../../../shared/presentation/ui/widget/selectable_list_tile.dart';
import '../../../../../shared/presentation/ui/widget/sticky_header_sliver.dart';
import '../../../../../shared/presentation/ui/widget/thin_divider.dart';
import '../../controller/term_controller.dart';
import '../../model/term_view_model.dart';
import '../../provider/term_provider.dart';

class TermCatalogScreen extends StatelessWidget {
  const TermCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Init the TermController
    final controller = TermController(viewModel: TermViewModel());

    // Show a snackbar when terms are copied
    void onTermsCopied() => context.showSnackbar(context.localizations.copied);

    return Builder(
      builder: (context) {
        // Display an "About" snackbar when the app launches
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => context.showSnackbar(context.localizations.about),
        );

        return ListenableBuilder(
          listenable: controller.viewModel,
          builder: (context, child) => PopScope(
            canPop: controller.canPop,
            onPopInvokedWithResult: (didPop, _) =>
                didPop ? Navigator.pop(context) : controller.onClearButtonTap(),
            child: Scaffold(
              appBar: AppBar(
                leading: controller.isSelectionMode
                    ? IconButton(
                        onPressed: controller.onClearButtonTap,
                        icon: const Icon(Icons.close),
                      )
                    : null,
                title: Text(
                  controller.isSelectionMode
                      ? controller.termSelectedCount.toString()
                      : context.localizations.appName,
                ),
                actions: [
                  if (controller.isSelectionMode)
                    IconButton(
                      onPressed: () =>
                          controller.onCopyButtonTap(onCopied: onTermsCopied),
                      icon: const Icon(Icons.copy),
                    ),
                ],
                centerTitle: !controller.isSelectionMode,
              ),
              body: FutureBuilder(
                future: TermProvider.terms,
                builder: (context, snapshot) {
                  // Fetched categories
                  final categories = snapshot.data;

                  // Loading indicator
                  if (categories == null) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return CustomScrollView(
                    slivers: snapshot.data!
                        .map(
                          (category) => SliverMainAxisGroup(
                            slivers: [
                              // Sticky header for category title
                              StickyHeaderSliver(title: category.title),

                              // List of terms for the corresponding category
                              SliverList.separated(
                                itemBuilder: (_, index) {
                                  // Current term
                                  final term = category.terms[index];

                                  // List item that displays a term
                                  return SelectableListTile(
                                    title: term,
                                    isSelected: controller.isTermSelected(term),
                                    onTap: () => controller.onTermTap(
                                      term,
                                      onCopied: onTermsCopied,
                                    ),
                                    onLongPress: () =>
                                        controller.onTermLongPress(term),
                                  );
                                },
                                separatorBuilder: (_, _) => const ThinDivider(),
                                itemCount: category.terms.length,
                              ),
                            ],
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
