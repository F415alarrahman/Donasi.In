import 'package:flutter/material.dart';

class AvatarNetwork extends StatelessWidget {
  final String? url;
  final double size;

  const AvatarNetwork({super.key, required this.url, this.size = 36});

  @override
  Widget build(BuildContext context) {
    final u = (url ?? "").trim();

    // block "null", empty, atau url yang jelas-jelas salah
    if (u.isEmpty || u.toLowerCase() == "null") {
      return _fallback();
    }

    return ClipOval(
      child: Image.network(
        u,
        width: size,
        height: size,
        fit: BoxFit.cover,
        // penting: kalau error, jangan crash, tampilin fallback
        errorBuilder: (context, error, stackTrace) => _fallback(),
      ),
    );
  }

  Widget _fallback() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey.shade200,
      ),
      child: Icon(Icons.person, color: Colors.grey.shade600, size: size * 0.6),
    );
  }
}
