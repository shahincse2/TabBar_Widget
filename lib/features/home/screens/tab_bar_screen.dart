import 'package:flutter/material.dart';
import 'package:tab_bar_widget/core/constant/app_icons.dart';
import 'package:tab_bar_widget/core/constant/app_strings.dart';
import 'package:tab_bar_widget/features/home/models/tab_item.dart';
import 'package:tab_bar_widget/features/home/widgets/build_tab_bar.dart';

class TabBarScreen extends StatelessWidget {
  const TabBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<TabItem> tabs = [
      TabItem(icon: AppIcons.home, label: AppStrings.home),
      TabItem(icon: AppIcons.dashboard, label: AppStrings.dashboard),
      TabItem(icon: AppIcons.profile, label: AppStrings.profile),
      TabItem(icon: AppIcons.settings, label: AppStrings.settings),
      TabItem(icon: AppIcons.reminder, label: AppStrings.reminder),
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.appTitle),
          centerTitle: true,

          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: BuildTabBar(tabs: tabs),
          ),
        ),

        body: TabBarView(
          children: tabs.map((tab) {
            return Container(
              height: double.infinity,
              width: double.infinity,
              color: Colors.deepPurple,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(tab.icon, size: 100, color: Colors.white,),
                    Text("${tab.label} Screen", style: TextStyle(color: Colors.white),),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}