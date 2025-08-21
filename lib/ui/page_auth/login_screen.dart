import 'package:agent/core/utilities/functions/page_routes_func.dart';
import 'package:agent/ui/page_main/_bottom_navbar/main_navbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/constant_values/global_values.dart';
import '../../core/models/_global_widget_model/geocoding.dart';
import '../../core/state_management/providers/_settings/appearance_provider.dart';
import '../../core/utilities/functions/media_query_func.dart';
import '../../core/utilities/functions/system_func.dart';
import '../layouts/global_return_widgets/media_widgets_func.dart';
import '../layouts/global_state_widgets/button/button_progress/animation_progress.dart';
import '../layouts/global_state_widgets/custom_scaffold/custom_scaffold.dart';
import '../layouts/global_state_widgets/divider/custom_divider.dart';
import '../layouts/global_state_widgets/textfield/textfield_form/regular_form.dart';
import '../layouts/global_state_widgets/textfield/textfield_hidden/regular_password.dart';
import '../layouts/styleconfig/textstyle.dart';
import '../layouts/styleconfig/themecolors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  XFile? imageFiles;
  final _formLoginScreen = GlobalKey<FormState>();
  final TextEditingController tecUser = TextEditingController(text: '');
  final TextEditingController tecPass = TextEditingController(text: '');
  final TextEditingController tecPinput = TextEditingController(text: '');

  List<GeocodingModel> data = [
    GeocodingModel(latitude: 92301203, longitude: 12312321),
    GeocodingModel(latitude: 5656456, longitude: 36457546),
    GeocodingModel(latitude: 456456, longitude: 75674365),
  ];

  @override
  Widget build(BuildContext context) {
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   /// Letakkan kode ini pada halaman awal yang tampil ketika pertama kali membuka aplikasi
    //   /// Namun jangan letakkan kode ini pada halaman splash screen atau sejenisnya
    //   /// Letakkan pada halaman login [jika tidak ada fitur auto-login] atau halaman beranda [jika terdapat fitur auto-login]
    //   /// Karena kode ini juga mencakup penanganan aksi notifikasi pada saat aplikasi dimatikan [onTerminated]
    //   await fcmNotificationInit(context);
    //   await getFcmNotificationToken();
    // });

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
      canPop: false,
      useSafeArea: true,
      useExtension: true,
      showBackgroundLogo: true,
      padding: EdgeInsets.zero,
      body: _bodyWidget(context)
    );
  }

  Widget _setTabletLayout(BuildContext context){
    return CustomScaffold(
      canPop: false,
      useSafeArea: true,
      useExtension: true,
      showBackgroundLogo: true,
      padding: EdgeInsets.zero,
      body: _bodyWidget(context)
    );
  }

  Widget _bodyWidget(BuildContext context){
    return Form(
      key: _formLoginScreen,
      child: Padding(
        padding: const EdgeInsets.all(paddingFar),
        child: ListView(
          shrinkWrap: true,
          children: [
            ColumnDivider(space: paddingFar * 2),
            Align(alignment: Alignment.centerLeft, child: loadDefaultAppLogoPNG(sizeLogo: 30)),
            Align(alignment: Alignment.centerLeft, child: cText(context, 'Selamat Datang!', style: TextStyles.giant(context).copyWith(fontWeight: FontWeight.bold))),
            Align(alignment: Alignment.centerLeft, child: cText(context, 'Masuk ke dalam aplikasi untuk mengakses beragam fitur yang Anda perlukan!', style: TextStyles.semiLarge(context))),
            ColumnDivider(space: spaceMid),
            RegularTextField(
              labelText: 'Username',
              controller: tecUser,
              minInput: 5,
              shadowColor: ThemeColors.surface(context),
              isRequired: false,
            ),
            ColumnDivider(space: spaceMid),
            RegularPasswordField(
              labelText: 'Password',
              controller: tecPass,
              minInput: 5,
              shadowColor: ThemeColors.surface(context),
              isRequired: false,
            ),
            ColumnDivider(space: spaceFar),
            AnimateProgressButton(
              labelButton: 'Masuk',
              containerColor: ThemeColors.blueHighContrast(context),
              shadowColor: ThemeColors.surface(context),
              onTap: () async {
                if (_formLoginScreen.currentState!.validate()){
                  startScreenSwipe(context, MainNavbar());
                } else {
                  showSnackBar(context, 'Data belum lengkap!');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}