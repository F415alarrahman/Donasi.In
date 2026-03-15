// import 'package:ecovia/utils/colors.dart';
// import 'package:flutter/material.dart';

// class PartnerPill extends StatelessWidget {
//   final String label;
//   final bool selected;
//   final VoidCallback onTap;

//   const PartnerPill({
//     required this.label,
//     required this.selected,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final borderColor = selected ? colorPrimary : Colors.black54;

//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(999),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 180),
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
//         decoration: BoxDecoration(
//           color: Colors.transparent,
//           borderRadius: BorderRadius.circular(999),
//           border: Border.all(color: borderColor, width: 2),
//         ),
//         child: Center(
//           child: Text(
//             label,
//             style: TextStyle(
//               fontWeight: FontWeight.w600,
//               color: selected ? colorPrimary : Colors.black54,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
