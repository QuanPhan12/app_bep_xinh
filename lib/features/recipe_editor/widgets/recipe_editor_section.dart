import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:app_bep_xinh/core/colors/app_colors.dart';
import 'package:app_bep_xinh/core/widgets/app_section_header.dart';
import 'package:app_bep_xinh/core/widgets/app_card.dart';
import 'package:app_bep_xinh/core/widgets/app_tap.dart';
import 'package:material_ui/material_ui.dart';

class RecipeEditorSection extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? action;
  final bool framed;
  const RecipeEditorSection({
    super.key,
    required this.title,
    required this.child,
    this.action,
    this.framed = true,
  });

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(title: title, action: action),
        const SizedBox(height: 16),
        child,
      ],
    );
    return framed
        ? AppCard(padding: const EdgeInsets.all(16), child: content)
        : content;
  }
}

class RecipeEditorRemoveAction extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  const RecipeEditorRemoveAction({super.key, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) => Tooltip(
    message: label,
    child: Semantics(
      button: true,
      label: label,
      child: AppTap(
        actionName: 'recipe_editor_remove',
        onTap: onTap,
        child: SizedBox(
          width: 32,
          height: 44,
          child: Icon(
            PhosphorIconsRegular.x,
            size: 15,
            color: context.colors.textTertiary,
          ),
        ),
      ),
    ),
  );
}
