import 'package:chat_bot/app/routes/app_routes.dart';
import 'package:chat_bot/app/chat/views/chat_view.dart';
import 'package:chat_bot/app/chat/views/home_view.dart';
import 'package:get/get.dart';

class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.HOME, page: () => HomeView()),
    GetPage(name: AppRoutes.CHATMEASSAGE, page: () => ChatView()),
  ];
}
