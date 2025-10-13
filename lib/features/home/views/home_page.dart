// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/constants/app_strings.dart';
// import '../../../core/constants/app_colors.dart';
// import '../../../core/widgets/custom_search_bar.dart';
// import '../../../core/widgets/feature_card.dart';
// import '../controllers/home_controller.dart';
// import '../widgets/category_tabs.dart';
// import '../widgets/role_bottom_nav.dart';

// class HomePage extends GetView<HomeController> {
//   const HomePage({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Row(
//           children: [
//             Icon(Icons.balance, color: AppColors.primaryGold, size: 28),
//             const SizedBox(width: 8),
//             Text(
//               AppStrings.appName,
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: CircleAvatar(
//               backgroundColor: Colors.grey[400],
//               child: Icon(Icons.person, color: Colors.white),
//             ),
//             onPressed: () {},
//           ),
//           IconButton(
//             icon: Icon(Icons.notifications_outlined),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Search Bar
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: CustomSearchBar(onSupportTap: controller.openVoiceSupport),
//           ),

//           // Category Tabs
//           const CategoryTabs(),

//           const SizedBox(height: 16),

//           // Feature Cards List
//           Expanded(
//             child: ListView(
//               padding: const EdgeInsets.only(bottom: 80),
//               children: [
//                 FeatureCard(
//                   icon: Icons.description_outlined,
//                   title: AppStrings.documentTemplate,
//                   subtitle: AppStrings.documentSubtitle,
//                   onTap: () {},
//                 ),
//                 FeatureCard(
//                   icon: Icons.gavel,
//                   title: AppStrings.ipc,
//                   subtitle: AppStrings.ipcSubtitle,
//                   onTap: () {},
//                 ),
//                 FeatureCard(
//                   icon: Icons.business,
//                   title: AppStrings.findLawyer,
//                   subtitle: AppStrings.findLawyerSubtitle,
//                   onTap: () {},
//                   showActions: true,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: controller.openAIChat,
//         backgroundColor: AppColors.primaryBlue,
//         icon: Icon(Icons.psychology),
//         label: Text(AppStrings.askAI),
//       ),
//       bottomNavigationBar: RoleBottomNav(userRole: controller.currentRole),
//     );
//   }
// }
