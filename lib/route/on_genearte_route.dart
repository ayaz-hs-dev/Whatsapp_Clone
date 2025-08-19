import 'package:flutter/material.dart';
import 'package:wapp/features/app/const/page_const.dart';
import 'package:wapp/features/app/home/contacts_page.dart';
import 'package:wapp/features/app/settings/settings_page.dart';
import 'package:wapp/features/call/domain/entities/call_entity.dart';
import 'package:wapp/features/call/presentation/pages/call_contacts_page.dart';
import 'package:wapp/features/call/presentation/pages/call_page.dart';
import 'package:wapp/features/chat/domain/entities/message_entity.dart';
import 'package:wapp/features/chat/presentation/pages/single_chat_page.dart';
import 'package:wapp/features/status/domain/entities/status_entity.dart';
import 'package:wapp/features/status/presentation/pages/my_status_page.dart';
import 'package:wapp/features/user/domain/entities/user_entity.dart';
import 'package:wapp/features/user/preasentation/pages/edit_profile_image.dart';

class OnGenerateRoute {
  static Route<dynamic>? route(RouteSettings settings) {
    final args = settings.arguments;
    final name = settings.name;

    switch (name) {
      case PageConst.contactUsersPage:
        {
          if (args is String) {
            return materialPageBuilder(ContactsPage(uid: args));
          } else {
            return materialPageBuilder(const ErrorPage());
          }
        }
      case PageConst.settingsPage:
        {
          if (args is String) {
            return materialPageBuilder(SettingsPage(uid: args));
          } else {
            return materialPageBuilder(const ErrorPage());
          }
        }
      case PageConst.editProfilePage:
        {
          if (args is UserEntity) {
            return materialPageBuilder(EditProfilePage(currentUser: args));
          } else {
            return materialPageBuilder(const ErrorPage());
          }
        }
      case PageConst.callContactsPage:
        {
          return materialPageBuilder(const CallContactsPage());
        }
      case PageConst.myStatusPage:
        {
          if (args is StatusEntity) {
            return materialPageBuilder(MyStatusPage(status: args));
          } else {
            return materialPageBuilder(const ErrorPage());
          }
        }
      case PageConst.callPage:
        {
          if (args is CallEntity) {
            return materialPageBuilder(CallPage(callEntity: args));
          } else {
            return materialPageBuilder(const ErrorPage());
          }
        }
      case PageConst.singleChatPage:
        {
          if (args is MessageEntity) {
            return materialPageBuilder(SingleChatPage(message: args));
          } else {
            return materialPageBuilder(const ErrorPage());
          }
        }
    }
    return null;
  }
}

dynamic materialPageBuilder(Widget child) {
  return MaterialPageRoute(builder: (context) => child);
}

class ErrorPage extends StatelessWidget {
  const ErrorPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Error")),
      body: const Center(child: Text("Error")),
    );
  }
}
