import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:bnk_dash/screens/chat_screen.dart';
import 'package:bnk_dash/screens/credit_screen.dart';
import 'package:bnk_dash/screens/dashboard_screen.dart';
import 'package:bnk_dash/screens/notification_screen.dart';
import 'package:bnk_dash/screens/profile_screen.dart';
import 'package:bnk_dash/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      bottomNavigationBar: getTabs(),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: () {
          setState(() {
            pageIndex = 4;
          });
        },
        backgroundColor: primary,
        child: Icon(AntDesign.creditcard, size: 25, color: white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: getBody(),
    );
  }

  Widget getBody() {
    return IndexedStack(
      index: pageIndex,
      children: [
        DashboardScreen(),
        ChatScreen(),
        NotificationScreen(),

        ProfileScreen(),
        CreditScreen(),
      ],
    );
  }

  Widget getTabs() {
    List<IconData> iconsItems = [
      MaterialCommunityIcons.view_grid,
      MaterialCommunityIcons.comment,
      MaterialCommunityIcons.bell,
      MaterialCommunityIcons.account_circle,
    ];

    return AnimatedBottomNavigationBar(
      icons: iconsItems,
      activeColor: primary,
      splashColor: secondary,
      inactiveColor: black.withOpacity(0.5),
      gapLocation: GapLocation.center,
      notchSmoothness: NotchSmoothness.sharpEdge,
      leftCornerRadius: 10,
      rightCornerRadius: 10,
      activeIndex: pageIndex,
      onTap: (index) {
        setState(() {
          pageIndex = index;
        });
      },
    );
  }
}
