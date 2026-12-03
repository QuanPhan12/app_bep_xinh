import 'package:material_ui/material_ui.dart';

import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/dimensions/dimensions.dart';
import '../../../../../core/widgets/widgets.dart';
import '../../../widgets/forgot_password_form.dart';
import '../../../widgets/auth_content_width.dart';

class ForgotPasswordMobileView extends StatelessWidget {
  const ForgotPasswordMobileView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = context.appSize;

    return Scaffold(
      backgroundColor: context.colors.background,
      body: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          const AppSliverAppBar(title: 'Quên mật khẩu', pinned: true),
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: size.space16.w(context),
              vertical: size.space16.h(context),
            ),
            sliver: const SliverToBoxAdapter(
              child: AuthContentWidth(child: ForgotPasswordForm()),
            ),
          ),
        ],
      ),
    );
  }
}
