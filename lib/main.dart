import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:td2_app/viewmodel/settings_view_model.dart';
import 'UI/mytheme.dart';
import 'UI/home.dart';

 void main() {
  runApp(MyTD2App());
}

class MyTD2App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(    
      create: (_){
        SettingsViewModel settingsViewModel = SettingsViewModel();
        // getSettings() est déjà appelé par le constructeur
        return settingsViewModel;
        },
    // ignore: unused_label
      child : Consumer<SettingsViewModel>(
        builder: (context, SettingsViewModel notifier, child){
          return MaterialApp(theme: notifier.isDark ? MyTheme.dark(): MyTheme.light(),
              title: "TD2",
              home: Home()
          );
        },
      ),
    );
  }
}