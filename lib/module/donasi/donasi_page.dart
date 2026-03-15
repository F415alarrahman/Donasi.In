import 'package:apps/models/donasi_models.dart';
import 'package:apps/module/donasi/create_donasi_page.dart';
import 'package:apps/module/donasi/donasi_notifier.dart';
import 'package:apps/utils/colors.dart';
import 'package:apps/utils/images_path.dart';
import 'package:apps/utils/pro_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DonasiPage extends StatelessWidget {
  const DonasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DonasiNotifier(context: context),
      child: Consumer<DonasiNotifier>(
        builder: (context, value, child) => Scaffold(
          backgroundColor: Colors.grey[300],
          body: SafeArea(
            child: Center(
              child: Container(
                color: Colors.white,
                width: MediaQuery.of(context).size.width > 600
                    ? 400
                    : MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    const _Header(),
                    Container(
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border(top: BorderSide(color: Colors.black12)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: value.searchC,
                              onChanged: value.onSearchChanged,
                              decoration: InputDecoration(
                                hintText: "Cari campaign...",
                                prefixIcon: const Icon(Icons.search),
                                suffixIcon: value.searchC.text.isEmpty
                                    ? null
                                    : IconButton(
                                        icon: const Icon(Icons.close),
                                        onPressed: value.clearSearch,
                                      ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(child: _Content(value: value)),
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

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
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
        children: const [
          SizedBox(width: 12),
          Text(
            "Donasi",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final DonasiNotifier value;
  const _Content({required this.value});

  @override
  Widget build(BuildContext context) {
    if (value.isLoading) {
      return Align(
        alignment: Alignment.topLeft,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              ProShimmer(height: 12, width: 220),
              SizedBox(height: 10),
              ProShimmer(height: 10, width: 170),
              SizedBox(height: 6),
              ProShimmer(height: 10, width: 150),
              SizedBox(height: 10),
              ProShimmer(height: 160, width: double.infinity),
            ],
          ),
        ),
      );
    }

    // notifier kamu simpan per page (DonasiModels), jadi flatten
    String filterStatus = "ACTIVE";

    final items = value.list
        .expand((m) => m.items)
        .where((e) => e.status.toUpperCase().trim() == filterStatus)
        .toList();

    if (items.isEmpty) {
      return const Center(child: Text("Belum ada data donasi."));
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      itemCount: items.length + 1,
      itemBuilder: (context, index) {
        // row terakhir: load more / spacer
        if (index == items.length) {
          if (value.last) return const SizedBox(height: 16);

          return Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 16),
            child: value.isLoadMore
                ? Container(
                    padding: const EdgeInsets.all(16),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProShimmer(height: 10, width: 200),
                        SizedBox(height: 6),
                        ProShimmer(height: 10, width: 120),
                        SizedBox(height: 6),
                        ProShimmer(height: 10, width: 160),
                      ],
                    ),
                  )
                : SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => value.getMore(),
                      child: const Text(
                        "Muat lebih banyak",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
          );
        }

        final item = items[index];
        return _DonasiCampaignCard(item: item);
      },
    );
  }
}

class _DonasiCampaignCard extends StatelessWidget {
  final Item item;
  const _DonasiCampaignCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final status = item.status.toUpperCase();

    Color badgeColor = Colors.orange;
    if (status == "ACTIVE") badgeColor = Colors.green;
    if (status == "CLOSED" || status == "CANCELLED") badgeColor = Colors.red;

    final percent = item.progressPercent.clamp(0, 100);
    final progress = percent / 100.0;

    String rupiah(int v) => "Rp $v";

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // title + badge
          Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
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
                  color: badgeColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: badgeColor.withOpacity(0.35)),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: badgeColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),
          Text(
            item.description,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),

          const SizedBox(height: 10),

          // progress bar + percent
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.grey.shade200,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                "$percent%",
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          _InfoRow(label: "Target", value: rupiah(item.targetIdr)),
          const SizedBox(height: 6),
          _InfoRow(label: "Terkumpul", value: rupiah(item.collectedIdr)),
          const SizedBox(height: 6),
          _InfoRow(label: "Sisa hari", value: "${item.daysLeft} hari"),
          const SizedBox(height: 6),
          _InfoRow(label: "Mulai", value: item.startAt),
          const SizedBox(height: 6),
          _InfoRow(label: "Berakhir", value: item.endAt),

          const SizedBox(height: 10),

          if (item.coverImageUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                item.coverImageUrl,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox(),
              ),
            ),
          SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: colorPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => CreateDonasiPage(campaignId: item.id),
                );
              },
              child: const Text(
                "Donasi Sekarang",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 12))),
      ],
    );
  }
}
