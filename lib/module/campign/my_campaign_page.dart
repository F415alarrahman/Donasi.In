import 'package:apps/models/my_campign_models.dart';
import 'package:apps/module/campign/my_campaign_notiier.dart';
import 'package:apps/module/withdraw/request_withdraw_page.dart';
import 'package:apps/utils/colors.dart';
import 'package:apps/utils/pro_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyCampaignPage extends StatelessWidget {
  final bool embedded;
  const MyCampaignPage({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MyCampaignNotiier(context: context),
      child: Consumer<MyCampaignNotiier>(
        builder: (context, value, child) {
          final content = _Content(value: value, embedded: embedded);
          if (!embedded) {
            return Scaffold(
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
                        const SizedBox(height: 16),
                        Expanded(child: content),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          return content;
        },
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final MyCampaignNotiier value;
  final bool embedded;

  const _Content({required this.value, required this.embedded});

  @override
  Widget build(BuildContext context) {
    if (value.isLoading) {
      return Align(
        alignment: Alignment.topLeft,
        child: Container(
          padding: const EdgeInsets.all(16),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProShimmer(height: 10, width: 200),
              SizedBox(height: 4),
              ProShimmer(height: 10, width: 120),
              SizedBox(height: 4),
              ProShimmer(height: 10, width: 100),
              SizedBox(height: 4),
            ],
          ),
        ),
      );
    }

    final items = value.list.expand((m) => m.items).toList();

    if (items.isEmpty) {
      return const Center(child: Text("Belum ada campaign."));
    }

    return ListView.builder(
      shrinkWrap: embedded,
      physics: embedded
          ? const NeverScrollableScrollPhysics()
          : const AlwaysScrollableScrollPhysics(),

      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: items.length + 1,
      itemBuilder: (context, index) {
        if (index == items.length) {
          if (value.last) return const SizedBox(height: 16);
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: value.isLoadMore
                ? Container(
                    padding: const EdgeInsets.all(16),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProShimmer(height: 10, width: 200),
                        SizedBox(height: 4),
                        ProShimmer(height: 10, width: 120),
                        SizedBox(height: 4),
                        ProShimmer(height: 10, width: 100),
                        SizedBox(height: 4),
                      ],
                    ),
                  )
                : ElevatedButton(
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
          );
        }
        final item = items[index];
        final status = item.status.toUpperCase();
        Color badgeColor = Colors.orange;
        if (status == "ACTIVE") badgeColor = Colors.green;
        if (status == "CLOSED" || status == "CANCELLED")
          badgeColor = Colors.red;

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

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 110,
                    child: Text(
                      "Target",
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Rp ${item.targetIdr}",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 110,
                    child: Text(
                      "Terkumpul",
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Rp ${item.collectedIdr}",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 110,
                    child: Text(
                      "Mulai",
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      value.formatTanggalIndo(item.startAt),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 110,
                    child: Text(
                      "Berakhir",
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      value.formatTanggalIndo(item.endAt),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 110,
                    child: Text(
                      "Dibuat",
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      value.formatTanggalIndo(item.createdAt),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),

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
              SizedBox(height: 10),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        value.noteDelete.clear();

                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => Padding(
                            padding: EdgeInsets.only(
                              left: 16,
                              right: 16,
                              top: 16,
                              bottom:
                                  MediaQuery.of(context).viewInsets.bottom + 16,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  "Hapus Campaign",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: value.noteDelete,
                                  decoration: InputDecoration(
                                    hintText: "Note (contoh: hapus)",
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  height: 45,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                      value.deleteCampaignAction(
                                        item.campaignIdDb,
                                      );
                                    },
                                    child: const Text(
                                      "Delete",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        "Haapus",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        value.fillEditForm(item);

                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) =>
                              ChangeNotifierProvider<MyCampaignNotiier>.value(
                                value: value, // ✅ pakai instance yg sudah ada
                                child: _EditCampaignSheet(item: item),
                              ),
                        );
                      },
                      child: const Text(
                        "Edit",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RequestWithdrawPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Tarik",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EditCampaignSheet extends StatelessWidget {
  final Item item;
  const _EditCampaignSheet({required this.item});

  @override
  Widget build(BuildContext context) {
    return Consumer<MyCampaignNotiier>(
      builder: (context, v, child) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Update Campaign",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: v.editTitle,
                  decoration: InputDecoration(
                    hintText: "Title",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: v.editDescription,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Description",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: v.editTargetIdr,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Target IDR",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: v.editStartAt,
                  readOnly: true,
                  onTap: () => v.pickDateTime(v.editStartAt),
                  decoration: InputDecoration(
                    hintText: "Start At",
                    prefixIcon: const Icon(Icons.calendar_month),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: v.editEndAt,
                  readOnly: true,
                  onTap: () => v.pickDateTime(v.editEndAt),
                  decoration: InputDecoration(
                    hintText: "End At",
                    prefixIcon: const Icon(Icons.calendar_month),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                // ===== Cover Image Card =====
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.black12),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 12,
                        offset: Offset(0, 4),
                        color: Color(0x14000000),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              "Cover Image",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          if (v.editCoverBytes != null)
                            TextButton(
                              onPressed: () => v.clearEditCover(),
                              child: const Text(
                                "Hapus pilihan",
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Preview box
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          height: 170,
                          width: double.infinity,
                          color: Colors.grey.shade100,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (v.editCoverBytes != null)
                                Image.memory(
                                  v.editCoverBytes!,
                                  fit: BoxFit.cover,
                                )
                              else if (item.coverImageUrl.isNotEmpty)
                                Image.network(
                                  item.coverImageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      _CoverPlaceholder(),
                                )
                              else
                                const _CoverPlaceholder(),

                              // gradient overlay biar nggak polos
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0x00000000),
                                        Color(0x7A000000),
                                      ],
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.image,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          v.editCoverFileName ??
                                              (item.coverImageUrl.isNotEmpty
                                                  ? "Cover saat ini"
                                                  : "Belum ada cover"),
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // File row + button
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.black12),
                              ),
                              child: Text(
                                v.editCoverFileName ??
                                    "Pilih gambar (jpg/png/webp)",
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            height: 42,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: colorPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () => v.pickEditCover(),
                              icon: const Icon(
                                Icons.upload,
                                color: Colors.white,
                                size: 18,
                              ),
                              label: const Text(
                                "Pilih",
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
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
                      Navigator.pop(context);
                      v.updateCampaignAction(item.campaignIdDb);
                    },
                    child: const Text(
                      "Update Kampanye",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.photo_outlined, size: 42, color: Colors.black38),
          SizedBox(height: 8),
          Text(
            "Tidak ada gambar",
            style: TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "Tap 'Pilih' untuk upload cover",
            style: TextStyle(color: Colors.black45, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
