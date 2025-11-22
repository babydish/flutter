import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
import 'views/event_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  // Hàm static để các widget con có thể gọi để đổi ngôn ngữ
  static void setLocale(BuildContext context, Locale newLocale) {
    _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Mặc định là tiếng Việt, hoặc null để theo ngôn ngữ máy
  Locale _locale = const Locale('vi');

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Event Manager',
      debugShowCheckedModeBanner: false, // Tắt chữ DEBUG góc phải cho đẹp
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Cấu hình đa ngôn ngữ
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,

      // Dòng quan trọng nhất: Sử dụng biến _locale thay vì fix cứng
      locale: _locale,

      home: const EventView(),
    );
  }
}
