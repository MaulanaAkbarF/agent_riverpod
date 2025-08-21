import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constant_values/_setting_value/appearance_values.dart';
import '../../core/constant_values/assets_values.dart';
import '../../core/constant_values/global_values.dart';
import '../../core/state_management/providers/_settings/appearance_provider.dart';
import '../../core/utilities/functions/media_query_func.dart';
import '../layouts/global_return_widgets/media_widgets_func.dart';
import '../layouts/global_state_widgets/button/button_settings/regular_button.dart';
import '../layouts/global_state_widgets/custom_scaffold/custom_appbar.dart';
import '../layouts/global_state_widgets/custom_scaffold/custom_scaffold.dart';
import '../layouts/global_state_widgets/divider/custom_divider.dart';
import '../layouts/styleconfig/textstyle.dart';
import '../layouts/styleconfig/themecolors.dart';

class AppearanceSettingScreen extends StatelessWidget {
  const AppearanceSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, provider1, child) {
        final provider = provider1.read(appearanceSettingProvider.notifier);
        if (provider.isTabletMode.condition){
          if (getMediaQueryWidth(context) > provider.tabletModePixel.value) return _setTabletLayout(context);
          if (getMediaQueryWidth(context) < provider.tabletModePixel.value) return _setPhoneLayout(context);
        }
        return _setPhoneLayout(context);
      }
    );
  }

  Widget _setPhoneLayout(BuildContext context){
    return CustomScaffold(
      useSafeArea: true,
      appBar: appBarWidget(context: context, title: 'Tampilan', showBackButton: true),
      body: _bodyWidget(context)
    );
  }

  Widget _setTabletLayout(BuildContext context){
    return CustomScaffold(
      useSafeArea: true,
      appBar: appBarWidget(context: context, title: 'Tampilan', showBackButton: true),
      body: _bodyWidget(context)
    );
  }

  Widget _bodyWidget(BuildContext context){
    return Consumer(
      builder: (context, provider1, child) {
      final providerRead = provider1.read(appearanceSettingProvider.notifier);
      final providerWatch = provider1.watch(appearanceSettingProvider.notifier);
      return ListView(
          shrinkWrap: true,
          children: [
            cText(context, 'Font', style: TextStyles.semiGiant(context).copyWith(fontWeight: FontWeight.w300)),
            SettingMenuDropdown(
              labelButton: 'Jenis Font',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              value: providerWatch.fontType,
              items: ListFontType.values.map((e) => e.text).toList(),
              onChanged: (String? newValue) => newValue != null ? providerRead.setFontType(newValue, notify: true) : {},
            ),
            ColumnDivider(),
            SettingMenuDropdown(
              labelButton: 'Ukuran Font',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              value: providerWatch.fontSizeString.text,
              items: ListFontSize.values.map((e) => e.text).toList(),
              onChanged: (String? newValue) => newValue != null ? providerRead.setFontSize(newValue, notify: true) : {},
            ),
            ColumnDivider(space: spaceFar),
            cText(context, 'Tema Aplikasi', style: TextStyles.semiGiant(context).copyWith(fontWeight: FontWeight.w300)),
            _themeButton(context: context, providerRead: providerRead, label: ListThemeApp.light.text, desc: ListThemeApp.light.desc,
                imagePath: imgLightMode, onTap: () => providerRead.setThemeType(ListThemeApp.light.text, notify: true)),
            _themeButton(context: context, providerRead: providerRead, label: ListThemeApp.dark.text, desc: ListThemeApp.dark.desc,
                imagePath: imgDarkMode, onTap: () => providerRead.setThemeType(ListThemeApp.dark.text, notify: true)),
            _themeButton(context: context, providerRead: providerRead, label: ListThemeApp.system.text, desc: ListThemeApp.system.desc,
                imagePath: imgDarkMode, onTap: () => providerRead.setThemeType(ListThemeApp.system.text, notify: true)),
            _themeButton(context: context, providerRead: providerRead, label: ListThemeApp.black.text, desc: ListThemeApp.black.desc,
                imagePath: imgBlackMode, onTap: () => providerRead.setThemeType(ListThemeApp.black.text, notify: true)),
            ColumnDivider(space: spaceFar),
            cText(context, 'Tampilan Sisi dan Luas', style: TextStyles.semiGiant(context).copyWith(fontWeight: FontWeight.w300)),
            SettingMenuDropdown(
              labelButton: 'Orientasi Vertikal',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              useSwitch: true,
              valueSwitch: providerWatch.preferredOrientation.condition,
              onChangedSwitch: (bool? newValue) => newValue != null ? providerRead.setPreferredOrientation(newValue, notify: true) : {},
            ),
            ColumnDivider(),
            SettingMenuDropdown(
              labelButton: 'Aktifkan Notch',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              useSwitch: true,
              valueSwitch: providerWatch.isSafeArea.condition,
              onChangedSwitch: (bool? newValue) => newValue != null ? providerRead.setIsSafeArea(newValue, notify: true) : {},
            ),
            ColumnDivider(),
            SettingMenuDropdown(
              labelButton: 'Aktifkan Mode Tablet',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              useSwitch: true,
              valueSwitch: providerWatch.isTabletMode.condition,
              onChangedSwitch: (bool? newValue) => newValue != null ? providerRead.setIsTabletMode(newValue, notify: true) : {},
            ),
            ColumnDivider(),
            SettingMenuDropdown(
              labelButton: 'Berubah ke Mode Tablet',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              value: providerWatch.tabletModePixel.text,
              items: ListChangeToTabletMode.values.map((e) => e.text).toList(),
              onChanged: (String? newValue) => newValue != null ? providerRead.setTabletModePixel(newValue, notify: true) : {},
            ),
            ColumnDivider(),
          ],
        );
      },
    );
  }

  Widget _themeButton({required BuildContext context, required AppearanceSettingProvider providerRead, required String label, required String desc, required String imagePath, required VoidCallback onTap}){
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: paddingNear),
      child: GestureDetector(
        onTap: () => onTap(),
        child: SizedBox(
          height: providerRead.fontSizeString.value * 6,
          child: Stack(
            children: [
              ClipRRect(borderRadius: BorderRadius.circular(radiusSquare),
                child: Opacity(opacity: .9, child: loadImageAssetPNG(path: imagePath, width: getMediaQueryWidth(context),
                  height: providerRead.fontSizeString.value * 6))),
              Padding(
                padding: const EdgeInsets.all(paddingMid),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        cText(context, label, maxLines: 1, style: TextStyles.semiGiant(context).copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                        RowDivider(),
                        if (providerRead.themeType.text == label) Icon(Icons.star, size: iconBtnSmall, color: ThemeColors.yellow(context))
                      ],
                    ),
                    cText(context, desc, maxLines: 2, style: TextStyles.medium(context).copyWith(color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
