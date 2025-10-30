// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/constants/app_strings.dart';
// import '../controllers/home_controller.dart';

// class CategoryTabs extends StatelessWidget {
//   const CategoryTabs({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<HomeController>();

//     return SizedBox(
//       height: 48,
//       child: Obx(
//         () => ListView(
//           scrollDirection: Axis.horizontal,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           children: [
//             _buildTab(
//               context,
//               AppStrings.topics,
//               0,
//               controller.selectedCategory.value,
//               () => controller.changeCategory(0),
//             ),
//             _buildTab(
//               context,
//               AppStrings.acts,
//               1,
//               controller.selectedCategory.value,
//               () => controller.changeCategory(1),
//             ),
//             _buildTab(
//               context,
//               AppStrings.acts,
//               2,
//               controller.selectedCategory.value,
//               () => controller.changeCategory(2),
//             ),
//             _buildTab(
//               context,
//               AppStrings.cases,
//               3,
//               controller.selectedCategory.value,
//               () => controller.changeCategory(3),
//             ),
//             _buildTab(
//               context,
//               AppStrings.simplimaries,
//               4,
//               controller.selectedCategory.value,
//               () => controller.changeCategory(4),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTab(
//     BuildContext context,
//     String label,
//     int index,
//     int selectedIndex,
//     VoidCallback onTap,
//   ) {
//     final isSelected = index == selectedIndex;

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4),
//       child: FilterChip(
//         label: Text(label),
//         selected: isSelected,
//         onSelected: (_) => onTap(),
//         backgroundColor: Colors.grey[200],
//         selectedColor: Theme.of(context).colorScheme.primaryContainer,
//         labelStyle: TextStyle(
//           color: isSelected
//               ? Theme.of(context).colorScheme.onPrimaryContainer
//               : Colors.grey[700],
//           fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//         ),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         showCheckmark: false,
//       ),
//     );
//   }
// }
