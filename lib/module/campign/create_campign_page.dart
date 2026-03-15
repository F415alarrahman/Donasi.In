import 'package:apps/module/campign/create_campign_notifier.dart';
import 'package:apps/utils/colors.dart';
import 'package:apps/utils/images_path.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateCampaignPage extends StatelessWidget {
  const CreateCampaignPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CreateCampaignNotifier(context: context),
      child: Consumer<CreateCampaignNotifier>(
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
                          InkWell(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: colorPrimary,
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios_new,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          const Text(
                            "Create Campaign",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: Form(
                          key: value.keyForm,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Title",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: value.title,
                                textInputAction: TextInputAction.next,
                                validator: (e) {
                                  if (e == null || e.isEmpty) {
                                    return "Title tidak boleh kosong";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Judul campaign",
                                  prefixIcon: const Icon(Icons.title_outlined),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 16,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: const BorderSide(
                                      color: Colors.black87,
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              const Text(
                                "Deskripsi",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: value.description,
                                textInputAction: TextInputAction.next,
                                validator: (e) {
                                  if (e == null || e.isEmpty) {
                                    return "Deskripsi tidak boleh kosong";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText:
                                      "Deskripsi singkat tentang campaign",
                                  prefixIcon: const Icon(
                                    Icons.description_outlined,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 16,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: const BorderSide(
                                      color: Colors.black87,
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              const Text(
                                "Target IDR",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: value.targetIdr,
                                keyboardType: TextInputType.number,
                                validator: (e) {
                                  if (e == null || e.isEmpty) {
                                    return "Target IDR tidak boleh kosong";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "0",
                                  prefixIcon: const Icon(
                                    Icons.monetization_on_outlined,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 16,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: const BorderSide(
                                      color: Colors.black87,
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              const SizedBox(height: 6),
                              const Text(
                                "Kategori",
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: value.categories.map((c) {
                                  final int id = c["id"];
                                  final String name = c["name"];
                                  final bool selected =
                                      value.selectedCategoryId == id;

                                  return ChoiceChip(
                                    label: Text(name),
                                    selected: selected,
                                    onSelected: (_) => value.selectCategory(id),
                                    selectedColor: colorPrimary.withOpacity(
                                      0.18,
                                    ),
                                    labelStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: selected
                                          ? colorPrimary
                                          : Colors.black87,
                                    ),
                                    shape: StadiumBorder(
                                      side: BorderSide(
                                        color: selected
                                            ? colorPrimary
                                            : Colors.black26,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "Tanggal Mulai",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: value.startAt,
                                readOnly: true, // ✅ biar ga bisa ngetik
                                onTap: () => value.pickDateTime(
                                  value.startAt,
                                ), // ✅ buka kalender(+jam)
                                validator: (e) {
                                  if (e == null || e.isEmpty)
                                    return "Tanggal Mulai wajib diisi";
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Pilih Tanggal Mulai",
                                  prefixIcon: const Icon(Icons.calendar_month),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 16,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: const BorderSide(
                                      color: Colors.black87,
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16),

                              const Text(
                                "Tanggal Selesai",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: value.endAt,
                                readOnly: true, // ✅
                                onTap: () =>
                                    value.pickDateTime(value.endAt), // ✅
                                validator: (e) {
                                  if (e == null || e.isEmpty)
                                    return "Tanggal Selesai wajib diisi";
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Pilih Tanggal Selesai",
                                  prefixIcon: const Icon(Icons.calendar_month),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 16,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: const BorderSide(
                                      color: Colors.black87,
                                      width: 1.2,
                                    ),
                                  ),
                                ),
                              ),

                              // ===== COVER PREVIEW =====
                              const SizedBox(height: 6),
                              const Text(
                                "Cover Image",
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),

                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black26),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    AspectRatio(
                                      aspectRatio: 16 / 9,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: value.coverBytes == null
                                            ? Container(
                                                color: Colors.grey[200],
                                                child: const Center(
                                                  child: Text(
                                                    "Belum ada cover.\nKlik tombol pilih untuk upload.",
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              )
                                            : Image.memory(
                                                value.coverBytes!,
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton.icon(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: colorPrimary,
                                            ),
                                            onPressed: () => value.pickCover(),
                                            icon: const Icon(
                                              Icons.image,
                                              color: Colors.white,
                                            ),
                                            label: Text(
                                              value.coverBytes == null
                                                  ? "Pilih Cover"
                                                  : "Ganti Cover",
                                              style: const TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        if (value.coverBytes != null)
                                          OutlinedButton.icon(
                                            onPressed: () =>
                                                value.removeCover(),
                                            icon: const Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                            ),
                                            label: const Text(
                                              "Hapus",
                                              style: TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 16),
                              // ===== DOKUMEN VERIFIKASI =====
                              const SizedBox(height: 20),
                              const Text(
                                "Dokumen Verifikasi",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),

                              // KTP
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black26),
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "KTP",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      value.ktpFileName ??
                                          "Belum ada file dipilih",
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton.icon(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: colorPrimary,
                                            ),
                                            onPressed: () => value.pickKtp(),
                                            icon: const Icon(
                                              Icons.badge_outlined,
                                              color: Colors.white,
                                            ),
                                            label: Text(
                                              value.ktpBytes == null
                                                  ? "Pilih KTP"
                                                  : "Ganti KTP",
                                              style: const TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        if (value.ktpBytes != null)
                                          OutlinedButton.icon(
                                            onPressed: value.removeKtp,
                                            icon: const Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                            ),
                                            label: const Text(
                                              "Hapus",
                                              style: TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 12),

                              // SELFIE KTP
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black26),
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Selfie dengan KTP",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      value.selfieKtpFileName ??
                                          "Belum ada file dipilih",
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton.icon(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: colorPrimary,
                                            ),
                                            onPressed: () =>
                                                value.pickSelfieKtp(),
                                            icon: const Icon(
                                              Icons.camera_alt_outlined,
                                              color: Colors.white,
                                            ),
                                            label: Text(
                                              value.selfieKtpBytes == null
                                                  ? "Pilih Selfie KTP"
                                                  : "Ganti Selfie KTP",
                                              style: const TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        if (value.selfieKtpBytes != null)
                                          OutlinedButton.icon(
                                            onPressed: value.removeSelfieKtp,
                                            icon: const Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                            ),
                                            label: const Text(
                                              "Hapus",
                                              style: TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 12),

                              // KK
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black26),
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Kartu Keluarga (KK)",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      value.kkFileName ??
                                          "Belum ada file dipilih",
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton.icon(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: colorPrimary,
                                            ),
                                            onPressed: () => value.pickKk(),
                                            icon: const Icon(
                                              Icons.folder_shared_outlined,
                                              color: Colors.white,
                                            ),
                                            label: Text(
                                              value.kkBytes == null
                                                  ? "Pilih KK"
                                                  : "Ganti KK",
                                              style: const TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        if (value.kkBytes != null)
                                          OutlinedButton.icon(
                                            onPressed: value.removeKk,
                                            icon: const Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                            ),
                                            label: const Text(
                                              "Hapus",
                                              style: TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              // ===== PERSETUJUAN =====
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black26),
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Persetujuan",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    CheckboxListTile(
                                      value: value.agreeDataTruth,
                                      onChanged: (v) =>
                                          value.setAgreeDataTruth(v ?? false),
                                      contentPadding: EdgeInsets.zero,
                                      controlAffinity:
                                          ListTileControlAffinity.leading,
                                      title: const Text(
                                        "Saya menyatakan data dan dokumen yang saya unggah adalah benar dan sah.",
                                        style: TextStyle(fontSize: 13),
                                      ),
                                    ),
                                    CheckboxListTile(
                                      value: value.agreePersonalData,
                                      onChanged: (v) => value
                                          .setAgreePersonalData(v ?? false),
                                      contentPadding: EdgeInsets.zero,
                                      controlAffinity:
                                          ListTileControlAffinity.leading,
                                      title: const Text(
                                        "Saya menyetujui pemrosesan data pribadi untuk keperluan verifikasi campaign.",
                                        style: TextStyle(fontSize: 13),
                                      ),
                                    ),
                                    CheckboxListTile(
                                      value: value.agreeAudit,
                                      onChanged: (v) =>
                                          value.setAgreeAudit(v ?? false),
                                      contentPadding: EdgeInsets.zero,
                                      controlAffinity:
                                          ListTileControlAffinity.leading,
                                      title: const Text(
                                        "Saya bersedia apabila campaign dan dokumen saya diverifikasi atau diaudit sewaktu-waktu.",
                                        style: TextStyle(fontSize: 13),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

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
                                  onPressed: value.isLoading
                                      ? null
                                      : () => value.cek(),
                                  child: value.isLoading
                                      ? const CircularProgressIndicator(
                                          color: Colors.white,
                                        )
                                      : const Text(
                                          "Create Campaign",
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
                      ),
                    ),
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
