import 'package:apps/models/my_donasi_models.dart';
import 'package:apps/module/admin/admin_page.dart';
import 'package:apps/module/admin/admin_withdraw_page.dart';
import 'package:apps/module/history/riwayat_page.dart';
import 'package:apps/module/home/home_notifier.dart';
import 'package:apps/module/donasi/create_donasi_page.dart';
import 'package:apps/module/menu/menu_page.dart';
import 'package:apps/utils/colors.dart';
import 'package:apps/utils/images_path.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String rupiah(int v) => "Rp $v";

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeNotifier(context: context),
      child: Consumer<HomeNotifier>(
        builder: (context, v, child) => Scaffold(
          backgroundColor: Colors.grey[300],

          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          floatingActionButton: v.users?.role == "ADMIN"
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    FloatingActionButton.extended(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminWithdrawPage(),
                          ),
                        );
                      },
                      backgroundColor: colorPrimary,
                      icon: const Icon(
                        Icons.dashboard_customize_outlined,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Withdraw Request",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    const SizedBox(height: 8),
                    FloatingActionButton.extended(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AdminPage()),
                        );
                      },
                      backgroundColor: colorPrimary,
                      icon: const Icon(
                        Icons.dashboard_customize_outlined,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Dashboard",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ],
                )
              : const SizedBox(),

          body: SafeArea(
            child: Center(
              child: Container(
                color: Colors.white,
                width: MediaQuery.of(context).size.width > 600
                    ? 400
                    : MediaQuery.of(context).size.width,
                child: RefreshIndicator(
                  onRefresh: () => v.refreshAll(),
                  child: ListView(
                    children: [
                      Stack(
                        children: [
                          ClipPath(
                            clipper: DiagonalPathClipperOne(),
                            child: Container(
                              height: 200,
                              width: double.infinity,
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.vertical(
                                  bottom: Radius.circular(10),
                                ),
                                image: DecorationImage(
                                  image: AssetImage(ImageAssets.bgPatern),
                                  fit: BoxFit.cover,
                                  alignment: Alignment.topCenter,
                                ),
                              ),
                              child: Opacity(
                                opacity: 0.8,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.5),
                                    borderRadius: const BorderRadius.vertical(
                                      bottom: Radius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Column(
                            children: [
                              // ===== TOP GREETING =====
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 15,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          ImageAssets.logo,
                                          height: 25,
                                        ),
                                        const SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              "Peduli.in",
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Text(
                                              "Hallo ${v.users?.name ?? '-'}",
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white70,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // ===== BANNER CARD =====
                              Container(
                                height: 120,
                                width: 400,
                                margin: const EdgeInsets.only(
                                  left: 20,
                                  right: 20,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: const DecorationImage(
                                    image: AssetImage(ImageAssets.imgBg),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      height: 90,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                          255,
                                          21,
                                          121,
                                          215,
                                        ).withOpacity(0.3),
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          SizedBox(
                                            height: 90,
                                            child: CarouselSlider(
                                              items: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Container(
                                                        margin:
                                                            const EdgeInsets.all(
                                                              8.0,
                                                            ),
                                                        decoration:
                                                            const BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius.all(
                                                                    Radius.circular(
                                                                      10,
                                                                    ),
                                                                  ),
                                                            ),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              "Jumlah Donasi",
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                            SizedBox(height: 5),
                                                            Text(
                                                              "${v.donasiActive.length}",
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    const VerticalDivider(
                                                      color: Colors.grey,
                                                      thickness: 1,
                                                    ),
                                                    Expanded(
                                                      child: Container(
                                                        margin:
                                                            const EdgeInsets.all(
                                                              8.0,
                                                            ),
                                                        decoration:
                                                            const BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius.all(
                                                                    Radius.circular(
                                                                      10,
                                                                    ),
                                                                  ),
                                                            ),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              "Donasi Terkumpul",
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                            SizedBox(height: 5),
                                                            Text(
                                                              "${v.riwayat.length}",
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                              options: CarouselOptions(
                                                aspectRatio: 2.0,
                                                enlargeCenterPage: true,
                                                enableInfiniteScroll: false,
                                                initialPage: 0,
                                                viewportFraction: 1.0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // =========================
                              // SECTION: Donasi Horizontal (REAL DATA)
                              // =========================
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Donasi",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                MenuPage(initialPage: 2),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        "Lihat semua",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: colorPrimary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),

                              SizedBox(
                                height: 230,
                                child: v.isLoadingDonasi
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : v.donasiActive.isEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        child: Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(14),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                            border: Border.all(
                                              color: Colors.black12,
                                            ),
                                          ),
                                          child: const Text(
                                            "Belum ada campaign aktif.",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),
                                      )
                                    : ListView.separated(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        scrollDirection: Axis.horizontal,
                                        itemCount: v.donasiActive.length,
                                        separatorBuilder: (_, __) =>
                                            const SizedBox(width: 12),
                                        itemBuilder: (context, index) {
                                          final item = v.donasiActive[index];
                                          final percent = item.progressPercent
                                              .clamp(0, 100);
                                          final progress = percent / 100.0;

                                          return InkWell(
                                            onTap: () {
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                builder: (_) =>
                                                    CreateDonasiPage(
                                                      campaignId: item.id,
                                                    ),
                                              );
                                            },
                                            child: Container(
                                              width: 230,
                                              padding: const EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                  color: Colors.black12,
                                                ),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    blurRadius: 10,
                                                    offset: Offset(0, 4),
                                                    color: Color(0x14000000),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    child:
                                                        item
                                                            .coverImageUrl
                                                            .isEmpty
                                                        ? Container(
                                                            height: 95,
                                                            width:
                                                                double.infinity,
                                                            color: Colors
                                                                .grey[200],
                                                            child: const Icon(
                                                              Icons.image,
                                                              color: Colors
                                                                  .black38,
                                                            ),
                                                          )
                                                        : Image.network(
                                                            item.coverImageUrl,
                                                            height: 95,
                                                            width:
                                                                double.infinity,
                                                            fit: BoxFit.cover,
                                                            errorBuilder:
                                                                (
                                                                  _,
                                                                  __,
                                                                  ___,
                                                                ) => Container(
                                                                  height: 95,
                                                                  width: double
                                                                      .infinity,
                                                                  color: Colors
                                                                      .grey[200],
                                                                  child: const Icon(
                                                                    Icons.image,
                                                                    color: Colors
                                                                        .black38,
                                                                  ),
                                                                ),
                                                          ),
                                                  ),
                                                  const SizedBox(height: 10),

                                                  Text(
                                                    item.title,
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 6),

                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                999,
                                                              ),
                                                          child: LinearProgressIndicator(
                                                            value: progress,
                                                            minHeight: 8,
                                                            backgroundColor:
                                                                Colors
                                                                    .grey
                                                                    .shade200,
                                                            color: colorPrimary,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 10),
                                                      Text(
                                                        "$percent%",
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  const SizedBox(height: 8),
                                                  Text(
                                                    "Target: ${rupiah(item.targetIdr)}",
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 11.5,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    "Terkumpul: ${rupiah(item.collectedIdr)}",
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 11.5,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                              ),

                              const SizedBox(height: 16),

                              // =========================
                              // SECTION: Riwayat Donasi (REAL DATA)
                              // =========================
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Riwayat Donasi",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                MenuPage(initialPage: 3),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        "Lihat semua",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: colorPrimary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: v.isLoadingRiwayat
                                    ? Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          border: Border.all(
                                            color: Colors.black12,
                                          ),
                                        ),
                                        child: const Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      )
                                    : v.riwayat.isEmpty
                                    ? Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(14),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          border: Border.all(
                                            color: Colors.black12,
                                          ),
                                        ),
                                        child: const Text(
                                          "Belum ada riwayat donasi.",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      )
                                    : _RiwayatPreviewList(list: v.riwayat),
                              ),

                              const SizedBox(height: 24),
                            ],
                          ),
                        ],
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

class _RiwayatPreviewList extends StatelessWidget {
  final List<MyDonasiModels> list;
  const _RiwayatPreviewList({required this.list});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black12),
        boxShadow: const [
          BoxShadow(
            blurRadius: 10,
            offset: Offset(0, 4),
            color: Color(0x14000000),
          ),
        ],
      ),
      child: Column(
        children: list.map((d) {
          return Column(
            children: [
              ListTile(
                dense: true,
                title: Text(
                  d.campaign.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                subtitle: Text(
                  "Order: ${d.orderId} • ${d.donationStatus}",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MenuPage(initialPage: 3)),
                  );
                },
              ),
              const Divider(height: 1, thickness: 1),
            ],
          );
        }).toList(),
      ),
    );
  }
}
