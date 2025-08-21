import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constant_values/_constant_text_values.dart';
import '../../../core/constant_values/global_values.dart';
import '../../../core/state_management/providers/_settings/appearance_provider.dart';
import '../../../core/utilities/functions/media_query_func.dart';
import '../../../core/utilities/functions/page_routes_func.dart';
import '../../layouts/global_return_widgets/media_widgets_func.dart';
import '../../layouts/global_state_widgets/button/button_progress/animation_progress.dart';
import '../../layouts/global_state_widgets/custom_scaffold/custom_scaffold.dart';
import '../../layouts/global_state_widgets/divider/custom_divider.dart';
import '../../layouts/styleconfig/textstyle.dart';
import '../../layouts/styleconfig/themecolors.dart';
import '../../page_setting/_main_setting_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
        builder: (context, provider1, child) {
          final provider = provider1.read(appearanceSettingProvider.notifier);
          if (provider.isTabletMode.condition) {
            if (getMediaQueryWidth(context) > provider.tabletModePixel.value) return _setTabletLayout(context);
            if (getMediaQueryWidth(context) < provider.tabletModePixel.value) return _setPhoneLayout(context);
          }
          return _setPhoneLayout(context);
        }
    );
  }

  Widget _setPhoneLayout(BuildContext context){
    return CustomScaffold(
        canPop: false,
        useSafeArea: true,
        padding: EdgeInsets.all(paddingMid),
        body: _bodyWidget(context)
    );
  }

  Widget _setTabletLayout(BuildContext context){
    return CustomScaffold(
        canPop: false,
        useSafeArea: true,
        padding: EdgeInsets.all(paddingMid),
        body: _bodyWidget(context)
    );
  }

  Widget _bodyWidget(BuildContext context){
    return ListView(
      children: [
        cText(context, 'Profil', style: TextStyles.giant(context).copyWith(fontWeight: FontWeight.bold)),
        ColumnDivider(space: spaceMid),
        _button(context: context, label: 'Pengaturan', icon: Icon(Icons.settings, size: iconBtnSmall, color: ThemeColors.grey(context)),
            onTap: () async => await startScreenSwipe(context, MainSettingScreen())),
        ColumnDivider(space: spaceNear),
        cText(context, appVersionText, align: TextAlign.center, style: TextStyles.verySmall(context))
      ],
    );
  }

  Widget _button({required BuildContext context, required String label, required Icon icon, required VoidCallback onTap, Function(bool)? onHover}){
    return AnimateProgressButton(
        labelButton: label,
        labelButtonStyle: TextStyles.semiLarge(context).copyWith(color: ThemeColors.surface(context)),
        containerColor: ThemeColors.greyVeryLowContrast(context),
        icon: icon,
        useArrow: true,
        onHover: onHover,
        onTap: onTap
    );
  }
}
