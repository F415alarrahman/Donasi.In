import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

class WebImg extends StatelessWidget {
  final String url;
  final double size;

  const WebImg({super.key, required this.url, this.size = 36});

  @override
  Widget build(BuildContext context) {
    final u = url.trim();

    if (u.isEmpty || u.toLowerCase() == "null") {
      return _fallback();
    }

    if (!kIsWeb) {
      return ClipOval(
        child: Image.network(
          u,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _fallback(),
        ),
      );
    }

    final viewType = 'img-${u.hashCode}-${size.toInt()}';

    ui_web.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
      final img = html.ImageElement()
        ..src = u
        ..style.width = '${size}px'
        ..style.height = '${size}px'
        ..style.objectFit = 'cover'
        ..style.borderRadius = '50%';
      return img;
    });

    return SizedBox(
      width: size,
      height: size,
      child: ClipOval(child: HtmlElementView(viewType: viewType)),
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
