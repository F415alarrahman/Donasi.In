import 'package:apps/module/campign/create_campign_page.dart';
import 'package:apps/module/campign/my_campaign_page.dart';
import 'package:apps/module/creator/creator_request_page.dart';
import 'package:apps/module/galang_dana/galang_dana_notifier.dart';
import 'package:apps/utils/colors.dart';
import 'package:apps/utils/images_path.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class GalangDanaPage extends StatelessWidget {
  const GalangDanaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GalangDanaNotifier(context: context),
      child: Consumer<GalangDanaNotifier>(
        builder: (context, value, child) => Scaffold(
          backgroundColor: Colors.grey[300],
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

          floatingActionButton: value.users?.creatorStatus == "APPROVED"
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    FloatingActionButton.extended(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CreateCampaignPage(),
                          ),
                        );
                      },
                      backgroundColor: colorPrimary,
                      icon: const Icon(Icons.add, color: Colors.white),
                      label: const Text(
                        "Buat Kampanye",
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
              : null,
          body: SafeArea(
            child: Center(
              child: Container(
                color: Colors.white,
                width: MediaQuery.of(context).size.width > 600
                    ? 400
                    : MediaQuery.of(context).size.width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 50,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(ImageAssets.bgPatern),
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 8),
                          Text(
                            "Galang Dana",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    value.users?.creatorStatus == "NONE"
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                children: [
                                  Lottie.asset(LottieAssets.req, width: 200),
                                  Text(
                                    "Anda belum menjadi creator",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "Ajukan permintaan untuk menjadi creator dan mulai galang dana",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const CreatorRequestPage(),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 20,
                                                    vertical: 12,
                                                  ),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(32),
                                                color: colorPrimary,
                                              ),
                                              child: Text(
                                                "Ajukan permintaan",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : value.users?.creatorStatus == "PENDING"
                        ? Expanded(
                            child: ListView(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              value.users!.name,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.orange.withOpacity(
                                                0.15,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                              border: Border.all(
                                                color: Colors.orange
                                                    .withOpacity(0.35),
                                              ),
                                            ),
                                            child: Text(
                                              value.users!.creatorStatus,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.orange,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            width: 110,
                                            child: Text(
                                              "Email",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 2),
                                          Expanded(
                                            child: Text(
                                              value.users!.email,
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            width: 110,
                                            child: Text(
                                              "Tanggal \nPengajuan",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 2),
                                          Expanded(
                                            child: Text(
                                              value.formatTanggalIndo(
                                                value.users!.creatorRequestedAt,
                                              ),
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            width: 110,
                                            child: Text(
                                              "Catatan",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 2),
                                          Expanded(
                                            child: Text(
                                              value.users!.creatorNote,
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 20),
                                      Container(
                                        width: double.infinity,
                                        alignment: Alignment.center,
                                        padding: const EdgeInsets.all(20),
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Center(
                                              child: ConstrainedBox(
                                                constraints:
                                                    const BoxConstraints(
                                                      maxWidth: 640,
                                                    ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .stretch,
                                                  children: [
                                                    Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          width: 44,
                                                          height: 44,
                                                          decoration: BoxDecoration(
                                                            color: Colors.black,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  12,
                                                                ),
                                                          ),
                                                          child: const Icon(
                                                            Icons
                                                                .volunteer_activism,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          width: 12,
                                                        ),
                                                        const Expanded(
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                "FAQ Donasi untuk Creator",
                                                                style: TextStyle(
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w800,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 4,
                                                              ),
                                                              Text(
                                                                "Transparan, amanah, dan jelas untuk donatur.",
                                                                style: TextStyle(
                                                                  fontSize:
                                                                      12.5,
                                                                  color: Colors
                                                                      .black54,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),

                                                    const SizedBox(height: 14),

                                                    // ===== Pernyataan Amanah =====
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                            14,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: const Color(
                                                          0xFFFFF7E6,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              14,
                                                            ),
                                                        border: Border.all(
                                                          color: const Color(
                                                            0x33FF9800,
                                                          ),
                                                        ),
                                                      ),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            width: 22,
                                                            height: 22,
                                                            alignment: Alignment
                                                                .center,
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    6,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: const Icon(
                                                              Icons.check,
                                                              size: 16,
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            width: 10,
                                                          ),
                                                          const Expanded(
                                                            child: Text(
                                                              "Pernyataan Creator: Saya akan amanah, jujur, dan transparan terhadap penggunaan dana donasi. "
                                                              "Saya siap memberikan laporan dan bukti penyaluran bila diminta.\n\n"
                                                              "Tips: Hindari janji berlebihan. Tulis jawaban yang spesifik dan bisa diverifikasi.",
                                                              style: TextStyle(
                                                                fontSize: 12.8,
                                                                height: 1.35,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),

                                                    const SizedBox(height: 14),

                                                    // ===== Judul List =====
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                            14,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              14,
                                                            ),
                                                        border: Border.all(
                                                          color: Colors.black12,
                                                        ),
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .stretch,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              const Expanded(
                                                                child: Text(
                                                                  "Daftar FAQ",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                    fontSize:
                                                                        14,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          6,
                                                                    ),
                                                                decoration: BoxDecoration(
                                                                  color: const Color(
                                                                    0xFFF6F7FB,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        999,
                                                                      ),
                                                                  border: Border.all(
                                                                    color: Colors
                                                                        .black12,
                                                                  ),
                                                                ),
                                                                child: const Text(
                                                                  "8 item",
                                                                  style:
                                                                      TextStyle(
                                                                        fontSize:
                                                                            12,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          const SizedBox(
                                                            height: 10,
                                                          ),

                                                          // ===== FAQ 1 =====
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 10,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  const Color(
                                                                    0xFFF8F8F8,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    14,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                Wrap(
                                                                  spacing: 8,
                                                                  runSpacing: 6,
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "Donasi",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "transparansi",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                const Text(
                                                                  "Donasi saya dipakai untuk apa?",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 6,
                                                                ),
                                                                const Text(
                                                                  "Donasi digunakan untuk kebutuhan utama program (contoh: biaya operasional kegiatan, perlengkapan, dan penyaluran). "
                                                                  "Rincian penggunaan dana akan dirangkum di update/laporan berkala di halaman kampanye.",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    height:
                                                                        1.35,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          // ===== FAQ 2 =====
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 10,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  const Color(
                                                                    0xFFF8F8F8,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    14,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                Wrap(
                                                                  spacing: 8,
                                                                  runSpacing: 6,
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "Penyaluran",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "laporan",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                const Text(
                                                                  "Kapan dana disalurkan?",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 6,
                                                                ),
                                                                const Text(
                                                                  "Penyaluran dilakukan sesuai timeline program. Jika ada perubahan jadwal (misal cuaca/ketersediaan barang), "
                                                                  "kami akan update status dan alasan perubahan di halaman kampanye.",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    height:
                                                                        1.35,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          // ===== FAQ 3 =====
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 10,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  const Color(
                                                                    0xFFF8F8F8,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    14,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                Wrap(
                                                                  spacing: 8,
                                                                  runSpacing: 6,
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "Keamanan",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "validasi",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                const Text(
                                                                  "Gimana memastikan ini amanah dan bukan penipuan?",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 6,
                                                                ),
                                                                const Text(
                                                                  "Kami berkomitmen transparan: ada update progres, dokumentasi kegiatan, dan ringkasan laporan. "
                                                                  "Donatur juga boleh meminta bukti penyaluran sesuai kebijakan privasi penerima manfaat.",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    height:
                                                                        1.35,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          // ===== FAQ 4 =====
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 10,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  const Color(
                                                                    0xFFF8F8F8,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    14,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                Wrap(
                                                                  spacing: 8,
                                                                  runSpacing: 6,
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "Pembayaran",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "qris/transfer",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                const Text(
                                                                  "Metode pembayaran apa saja yang tersedia?",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 6,
                                                                ),
                                                                const Text(
                                                                  "Umumnya tersedia QRIS dan transfer bank (tergantung platform). Setelah pembayaran berhasil, status donasi akan otomatis tercatat.",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    height:
                                                                        1.35,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          // ===== FAQ 5 =====
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 10,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  const Color(
                                                                    0xFFF8F8F8,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    14,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                Wrap(
                                                                  spacing: 8,
                                                                  runSpacing: 6,
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "Refund",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "kebijakan",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                const Text(
                                                                  "Kalau berubah pikiran, bisa refund?",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 6,
                                                                ),
                                                                const Text(
                                                                  "Kebijakan refund mengikuti aturan platform. Jika refund memungkinkan, biasanya ada syarat tertentu "
                                                                  "(misal donasi belum disalurkan). Detailnya bisa kamu taruh di bagian kebijakan/terms.",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    height:
                                                                        1.35,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          // ===== FAQ 6 =====
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 10,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  const Color(
                                                                    0xFFF8F8F8,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    14,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                Wrap(
                                                                  spacing: 8,
                                                                  runSpacing: 6,
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "Donasi",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "anonim",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                const Text(
                                                                  "Bisa donasi anonim?",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 6,
                                                                ),
                                                                const Text(
                                                                  "Bisa. Kamu dapat memilih untuk menampilkan nama atau menyembunyikannya (anonim) sesuai opsi yang tersedia saat checkout.",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    height:
                                                                        1.35,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          // ===== FAQ 7 =====
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 10,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  const Color(
                                                                    0xFFF8F8F8,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    14,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                Wrap(
                                                                  spacing: 8,
                                                                  runSpacing: 6,
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "Penyaluran",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "bukti",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                const Text(
                                                                  "Ada bukti dokumentasi penyaluran?",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 6,
                                                                ),
                                                                const Text(
                                                                  "Ada update berupa foto/video/nota/ringkasan laporan (secukupnya). Kami tetap menjaga privasi penerima manfaat "
                                                                  "agar tidak mengekspos data sensitif.",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    height:
                                                                        1.35,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          // ===== FAQ 8 =====
                                                          Container(
                                                            margin:
                                                                const EdgeInsets.only(
                                                                  bottom: 0,
                                                                ),
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  const Color(
                                                                    0xFFF8F8F8,
                                                                  ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    14,
                                                                  ),
                                                              border: Border.all(
                                                                color: Colors
                                                                    .black12,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                Wrap(
                                                                  spacing: 8,
                                                                  runSpacing: 6,
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "Keamanan",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            6,
                                                                      ),
                                                                      decoration: BoxDecoration(
                                                                        color: const Color(
                                                                          0xFFF6F7FB,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              999,
                                                                            ),
                                                                        border: Border.all(
                                                                          color:
                                                                              Colors.black12,
                                                                        ),
                                                                      ),
                                                                      child: const Text(
                                                                        "kontak",
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                const Text(
                                                                  "Kalau ada pertanyaan lebih lanjut, hubungi siapa?",
                                                                  style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 6,
                                                                ),
                                                                const Text(
                                                                  "Kamu bisa hubungi creator lewat kontak yang tersedia di halaman kampanye (email/DM). "
                                                                  "Kami akan jawab secepat mungkin dan tetap sopan serta transparan.",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    height:
                                                                        1.35,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        : value.users?.creatorStatus == "APPROVED"
                        ? Expanded(
                            child: ListView(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              value.users!.name,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.green.withOpacity(
                                                0.15,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                              border: Border.all(
                                                color: Colors.green.withOpacity(
                                                  0.35,
                                                ),
                                              ),
                                            ),
                                            child: Text(
                                              value.users!.creatorStatus,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.green,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            width: 110,
                                            child: Text(
                                              "Email",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 2),
                                          Expanded(
                                            child: Text(
                                              value.users!.email,
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            width: 110,
                                            child: Text(
                                              "Tanggal \nPengajuan",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 2),
                                          Expanded(
                                            child: Text(
                                              value.formatTanggalIndo(
                                                value.users!.creatorRequestedAt,
                                              ),
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            width: 110,
                                            child: Text(
                                              "Catatan",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 2),
                                          Expanded(
                                            child: Text(
                                              value.users!.creatorNote,
                                              style: const TextStyle(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 20),
                                      Container(
                                        child: MyCampaignPage(embedded: true),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SizedBox(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
