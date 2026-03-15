import 'package:apps/module/donasi/donasi_page.dart';
import 'package:apps/module/galang_dana/galang_dana_page.dart';
import 'package:apps/module/history/riwayat_page.dart';
import 'package:apps/module/home/home_page.dart';
import 'package:apps/module/menu/menu_notifier.dart';
import 'package:apps/module/profile/profile_page.dart';
import 'package:apps/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MenuPage extends StatelessWidget {
  final int initialPage;
  const MenuPage({super.key, this.initialPage = 0});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MenuNotifier(context: context, initialPage: initialPage),
      child: Consumer<MenuNotifier>(
        builder: (context, value, child) => SafeArea(
          child: Scaffold(
            body: Container(
              color: Colors.grey[200],
              child: Center(
                child: SizedBox(
                  width: value.mobile ? double.infinity : 400,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        bottom: 60,
                        child: value.page == 0
                            ? const HomePage()
                            : value.page == 1
                            ? const GalangDanaPage()
                            : value.page == 2
                            ? const DonasiPage()
                            : value.page == 3
                            ? const RiwayatPage() // ganti kalau ada RiwayatPage
                            : const ProfilePage(),
                      ),

                      // Bottom Nav
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: colorPrimary,
                            border: Border(
                              top: BorderSide(
                                width: 1,
                                color: Colors.grey[300] ?? Colors.transparent,
                              ),
                            ),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: InkWell(
                                  onTap: () => value.setPage(0),
                                  child: _NavItem(
                                    active: value.page == 0,
                                    icon: Icons.home,
                                    label: "Peduli Chain",
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: InkWell(
                                  onTap: () => value.setPage(1),
                                  child: _NavItem(
                                    active: value.page == 1,
                                    icon: Icons.book,
                                    label: "Galang Dana",
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Expanded(
                                flex: 2,
                                child: InkWell(
                                  onTap: () => value.setPage(3),
                                  child: _NavItem(
                                    active: value.page == 3,
                                    icon: Icons.history,
                                    label: "Riwayat",
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: InkWell(
                                  onTap: () => value.setPage(4),
                                  child: _NavItem(
                                    active: value.page == 4,
                                    icon: Icons.person_outline,
                                    label: "Profil",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // FAB Tengah
                      Positioned(
                        bottom: 20,
                        left: 20,
                        right: 20,
                        child: Center(
                          child: InkWell(
                            onTap: () => value.openDonasiTab(),
                            child: Container(
                              height: 56,
                              width: 56,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: value.page == 2
                                      ? colorPrimary
                                      : Colors.black26,
                                  width: 2,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.auto_graph,
                                    size: 24,
                                    color: value.page == 2
                                        ? colorPrimary
                                        : Colors.grey[600],
                                  ),
                                  Text(
                                    "Donasi",
                                    style: TextStyle(
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                      color: value.page == 2
                                          ? colorPrimary
                                          : Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final bool active;
  final IconData icon;
  final String label;
  const _NavItem({
    required this.active,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 24, color: active ? Colors.white : Colors.white70),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: active ? Colors.white : Colors.white70,
          ),
        ),
      ],
    );
  }
}
