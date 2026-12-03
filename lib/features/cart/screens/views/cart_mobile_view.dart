import 'package:app_bep_xinh/core/widgets/app_sliver_app_bar.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:app_bep_xinh/core/colors/app_colors.dart';
import 'package:app_bep_xinh/core/utils/app_layout.dart';
import 'package:app_bep_xinh/core/widgets/app_adaptive_columns.dart';
import 'package:app_bep_xinh/core/dimensions/app_size.dart';
import 'package:app_bep_xinh/core/text_styles/app_text_styles.dart';
import 'package:app_bep_xinh/core/widgets/app_feature_header.dart';
import 'package:app_bep_xinh/core/widgets/app_tap.dart';
import 'package:material_ui/material_ui.dart';

class _CartItem {
  final String name;
  final String amount;
  bool isChecked;

  _CartItem({required this.name, required this.amount, this.isChecked = false});
}

/// Giao diện Giỏ đi chợ & Mua nguyên liệu (Mobile View)
class CartMobileView extends StatefulWidget {
  const CartMobileView({super.key});

  @override
  State<CartMobileView> createState() => _CartMobileViewState();
}

class _CartMobileViewState extends State<CartMobileView> {
  final List<_CartItem> _itemsM1 = [
    _CartItem(name: 'Sườn non heo sạch', amount: '500g', isChecked: true),
    _CartItem(name: 'Bắp ngọt Mỹ', amount: '2 bắp', isChecked: false),
    _CartItem(name: 'Cà rốt Đà Lạt', amount: '2 củ', isChecked: true),
    _CartItem(name: 'Khoai tây', amount: '3 củ', isChecked: false),
  ];

  final List<_CartItem> _itemsM2 = [
    _CartItem(name: 'Thịt thăn bò Úc', amount: '300g', isChecked: false),
    _CartItem(name: 'Trứng gà ta', amount: '4 quả', isChecked: true),
    _CartItem(name: 'Bơ nhạt Anchor', amount: '1 vỉ', isChecked: false),
    _CartItem(name: 'Bánh mì giòn', amount: '2 ổ', isChecked: false),
  ];

  @override
  Widget build(BuildContext context) {
    final checkedCount =
        _itemsM1.where((i) => i.isChecked).length +
        _itemsM2.where((i) => i.isChecked).length;
    final totalCount = _itemsM1.length + _itemsM2.length;

    return Scaffold(
      backgroundColor: context.colors.background,
      body: CustomScrollView(
        key: const PageStorageKey('cart_scroll'),
        slivers: [
          AppSliverAppBar.tab(title: 'Giỏ đi chợ & Nguyên liệu'),
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w(context),
              vertical: 16.h(context),
            ),
            sliver: SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: AppLayout.pageWidth(context),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppFeatureHeader(
                        eyebrow: 'DANH SÁCH MẪU',
                        title: 'Chuẩn bị cho bữa ăn',
                        description: 'Thử đánh dấu nguyên liệu đã chuẩn bị. Danh sách mẫu chỉ được giữ trong phiên hiện tại.',
                      ),
                      const SizedBox(height: 16),
                      // Thẻ tiến độ mua sắm
                      Container(
                        padding: EdgeInsets.all(16.w(context)),
                        decoration: BoxDecoration(
                          color: context.colors.surface,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 50.w(context),
                              height: 50.w(context),
                              decoration: BoxDecoration(
                                color: context.colors.primary50,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  '$checkedCount/$totalCount',
                                  style: AppTextStyles.labelMedium.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 14.w(context)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Đã chuẩn bị $checkedCount trên $totalCount món',
                                    style: AppTextStyles.titleSmall.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: context.colors.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 4.h(context)),
                                  LinearProgressIndicator(
                                    value: totalCount > 0
                                        ? checkedCount / totalCount
                                        : 0,
                                    backgroundColor: context.colors.surfaceVariant,
                                    valueColor: const AlwaysStoppedAnimation(
                                      AppColors.primary,
                                    ),
                                    minHeight: 6,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h(context)),

                      // Nhóm 1: Canh sườn hầm rau củ
                      AppAdaptiveColumns(
                        breakpoint: 760,
                        spacing: 18,
                        primary: _buildRecipeGroup(
                          title: 'Canh sườn hầm rau củ',
                          items: _itemsM1,
                        ),

                        // Nhóm 2: Bò né sốt tiêu đen
                        secondary: _buildRecipeGroup(
                          title: 'Bò né sốt tiêu đen bánh mì',
                          items: _itemsM2,
                        ),
                      ),
                      SizedBox(height: 24.h(context)),

                      if (checkedCount == totalCount)
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            'Bạn đã đánh dấu đủ nguyên liệu trong danh sách mẫu.',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: context.colors.secondary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeGroup({
    required String title,
    required List<_CartItem> items,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(14.w(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                PhosphorIconsRegular.cookingPot,
                color: AppColors.primary,
                size: 18,
              ),
              SizedBox(width: 8.w(context)),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          ...items.map((item) {
            return Semantics(
              button: true,
              checked: item.isChecked,
              child: AppTap(
                actionName: 'cart_toggle_${item.name}',
                onTap: () {
                  setState(() {
                    item.isChecked = !item.isChecked;
                  });
                },
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h(context)),
                    child: Row(
                      children: [
                        Icon(
                          item.isChecked
                              ? PhosphorIconsRegular.checkCircle
                              : PhosphorIconsRegular.circle,
                          color: item.isChecked
                              ? AppColors.primary
                              : context.colors.textTertiary,
                          size: 20,
                        ),
                        SizedBox(width: 10.w(context)),
                        Expanded(
                          child: Text(
                            item.name,
                            style: AppTextStyles.bodyMedium.copyWith(
                              decoration: item.isChecked
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: item.isChecked
                                  ? context.colors.textMuted
                                  : context.colors.textPrimary,
                            ),
                          ),
                        ),
                        Text(
                          item.amount,
                          style: AppTextStyles.labelMedium.copyWith(
                            color: context.colors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
