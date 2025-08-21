import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constant_values/_setting_value/preferences_values.dart';
import '../../core/constant_values/global_values.dart';
import '../../core/state_management/providers/_settings/appearance_provider.dart';
import '../../core/state_management/providers/_settings/preference_provider.dart';
import '../../core/utilities/functions/media_query_func.dart';
import '../layouts/global_state_widgets/button/button_settings/regular_button.dart';
import '../layouts/global_state_widgets/custom_scaffold/custom_appbar.dart';
import '../layouts/global_state_widgets/custom_scaffold/custom_scaffold.dart';
import '../layouts/global_state_widgets/divider/custom_divider.dart';
import '../layouts/styleconfig/textstyle.dart';
import '../layouts/styleconfig/themecolors.dart';

class PreferenceSettingScreen extends StatelessWidget {
  const PreferenceSettingScreen({super.key});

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
        appBar: appBarWidget(context: context, title: 'Preferensi', showBackButton: true),
        body: _bodyWidget(context)
    );
  }

  Widget _setTabletLayout(BuildContext context){
    return CustomScaffold(
        useSafeArea: true,
        appBar: appBarWidget(context: context, title: 'Preferensi', showBackButton: true),
        body: _bodyWidget(context)
    );
  }

  Widget _bodyWidget(BuildContext context){
    return Consumer(
      builder: (context, provider1, child) {
        final providerRead = provider1.read(preferenceSettingProvider.notifier);
        final providerWatch = provider1.watch(preferenceSettingProvider.notifier);
      return ListView(
          shrinkWrap: true,
          children: [
            cText(context, 'Bahasa', style: TextStyles.semiGiant(context).copyWith(fontWeight: FontWeight.w300)),
            SettingMenuDropdown(
              labelButton: 'Bahasa Sistem',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              value: providerWatch.language.text,
              items: ListLanguage.values.map((e) => e.text).toList(),
              onChanged: (String? newValue) => newValue != null ? providerRead.setLanguage(newValue) : {},
            ),
            ColumnDivider(space: spaceFar),
            cText(context, 'Waktu dan Tanggal', style: TextStyles.semiGiant(context).copyWith(fontWeight: FontWeight.w300)),
            SettingMenuDropdown(
              labelButton: 'Zona Waktu',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              value: providerWatch.timeZone.text,
              items: ListTimeZone.values.map((e) => e.text).toList(),
              onChanged: (String? newValue) => newValue != null ? providerRead.setTimeZone(newValue) : {},
            ),
            ColumnDivider(),
            SettingMenuDropdown(
              labelButton: 'Format Tanggal',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              value: providerWatch.dateFormat.text,
              items: ListDateFormat.values.map((e) => e.text).toList(),
              onChanged: (String? newValue) => newValue != null ? providerRead.setDateFormat(newValue) : {},
            ),
            ColumnDivider(),
            SettingMenuDropdown(
              labelButton: 'Format Waktu',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              value: providerWatch.timeFormat.text,
              items: ListTimeFormat.values.map((e) => e.text).toList(),
              onChanged: (String? newValue) => newValue != null ? providerRead.setTimeFormat(newValue) : {},
            ),
            ColumnDivider(space: spaceFar),
            cText(context, 'Animasi', style: TextStyles.semiGiant(context).copyWith(fontWeight: FontWeight.w300)),
            SettingMenuDropdown(
              labelButton: 'Aktifkan Animasi',
              containerColor: ThemeColors.greyVeryLowContrast(context),
              useSwitch: true,
              valueSwitch: providerWatch.useAnimation.condition,
              onChangedSwitch: (bool? newValue) => newValue != null ? providerRead.setUseAnimation(newValue) : {},
            ),
            ColumnDivider(),
            Opacity(
              opacity: providerRead.useAnimation.condition ? 1.0 : .3,
              child: SettingMenuDropdown(
                labelButton: 'Transisi Halaman',
                containerColor: ThemeColors.greyVeryLowContrast(context),
                useSwitch: true,
                valueSwitch: providerWatch.pageTransition.condition,
                onChangedSwitch: (bool? newValue) => providerRead.useAnimation.condition
                  ? newValue != null ? providerRead.setPageTransition(newValue) : {} : null,
              ),
            ),
            ColumnDivider(),
            Opacity(
              opacity: providerRead.useAnimation.condition ? 1.0 : .3,
              child: SettingMenuDropdown(
                labelButton: 'Animasi Halaman',
                containerColor: ThemeColors.greyVeryLowContrast(context),
                useSwitch: true,
                valueSwitch: providerWatch.pageAnimation.condition,
                onChangedSwitch: (bool? newValue) => providerRead.useAnimation.condition
                    ? newValue != null ? providerRead.setPageAnimation(newValue) : {} : null,
              ),
            ),
            ColumnDivider(),
          ],
        );
      },
    );
  }
}
