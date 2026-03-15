import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpBoxes extends StatefulWidget {
  final int length;
  final ValueChanged<String> onChanged;

  const OtpBoxes({super.key, this.length = 5, required this.onChanged});

  @override
  State<OtpBoxes> createState() => _OtpBoxesState();
}

class _OtpBoxesState extends State<OtpBoxes> {
  late final List<TextEditingController> _c;
  late final List<FocusNode> _f;

  @override
  void initState() {
    super.initState();
    _c = List.generate(widget.length, (_) => TextEditingController());
    _f = List.generate(widget.length, (_) => FocusNode());
  }

  String get _otp => _c.map((e) => e.text).join();

  void _emit() => widget.onChanged(_otp);

  @override
  void dispose() {
    for (final x in _c) x.dispose();
    for (final x in _f) x.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(widget.length, (i) {
        return Padding(
          padding: EdgeInsets.only(right: i == widget.length - 1 ? 0 : 10),
          child: SizedBox(
            width: 42,
            height: 42,
            child: TextFormField(
              controller: _c[i],
              focusNode: _f[i],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(1),
              ],
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.zero,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Colors.black87,
                    width: 1.2,
                  ),
                ),
              ),
              onChanged: (v) {
                if (v.isNotEmpty) {
                  if (i < widget.length - 1) {
                    _f[i + 1].requestFocus();
                  } else {
                    _f[i].unfocus();
                  }
                } else {
                  if (i > 0) _f[i - 1].requestFocus();
                }
                _emit();
              },
              onTap: () {
                // kalau user tap kotak tengah saat kotak sebelumnya kosong,
                // arahkan ke kotak pertama yang kosong
                final firstEmpty = _c.indexWhere((e) => e.text.isEmpty);
                if (firstEmpty != -1 && firstEmpty < i) {
                  _f[firstEmpty].requestFocus();
                }
              },
            ),
          ),
        );
      }),
    );
  }
}
