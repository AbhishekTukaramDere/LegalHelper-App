import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart'; // ✨ ADD THIS IMPORT
import '../../../core/constants/app_colors.dart';
import '../../../data/models/case_model.dart';
import '../../../routes/app_routes.dart'; // ✨ ADD THIS IMPORT

class LawCard extends StatelessWidget {
  final CaseModel caseModel;

  const LawCard({
    Key? key,
    required this.caseModel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16), // [cite: 1208]
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface, // [cite: 1208]
        borderRadius: BorderRadius.circular(16), // [cite: 1208]
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05), // Updated from withValues
            blurRadius: 10, // [cite: 1208]
            spreadRadius: 1, // [cite: 1209]
          ),
        ],
      ),
      child: InkWell(
        // ✨ UPDATED onTap BEHAVIOR ✨
        onTap: () {
          Get.toNamed(Routes.LAW_DETAIL,
              arguments: caseModel); // Navigate and pass data
        },
        // ✨ END OF UPDATE ✨
        borderRadius: BorderRadius.circular(16), // [cite: 1209]
        child: Padding(
          padding: const EdgeInsets.all(16), // [cite: 1209]
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // [cite: 1209]
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12, // [cite: 1211]
                      vertical: 6, // [cite: 1211]
                    ),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(caseModel.category, context)
                          .withOpacity(0.1), // Updated from withValues
                      borderRadius: BorderRadius.circular(20), // [cite: 1212]
                    ),
                    child: Text(
                      caseModel.category, // [cite: 1213]
                      style: TextStyle(
                        fontSize: 12, // [cite: 1213]
                        color: _getCategoryColor(
                            caseModel.category, context), // [cite: 1213]
                        fontWeight: FontWeight.w600, // [cite: 1214]
                      ),
                    ),
                  ),
                  const Spacer(), // [cite: 1214]
                  // Removed IconButton [cite: 1215-1216]
                ],
              ),
              const SizedBox(height: 12), // [cite: 1216]
              Text(
                caseModel.title, // [cite: 1217]
                style: TextStyle(
                  fontSize: 16, // [cite: 1217]
                  fontWeight: FontWeight.bold, // [cite: 1217]
                  color: Theme.of(context)
                      .colorScheme
                      .onBackground, // [cite: 1217]
                ),
              ), // [cite: 1218]
              const SizedBox(height: 8), // [cite: 1218]
              Text(
                caseModel.description, // [cite: 1218]
                style: TextStyle(
                  fontSize: 14, // [cite: 1218]
                  color:
                      Theme.of(context).colorScheme.secondary, // [cite: 1219]
                ),
                maxLines: 2, // [cite: 1219]
                overflow: TextOverflow.ellipsis, // [cite: 1219]
              ),
              const SizedBox(height: 12), // [cite: 1219]
              Row(
                // [cite: 1220]
                children: [
                  Icon(
                    Icons.location_city, // [cite: 1220]
                    size: 16, // [cite: 1220]
                    color: AppColors.textTertiary, // [cite: 1221]
                  ),
                  const SizedBox(width: 4), // [cite: 1221]
                  Text(
                    caseModel.court, // [cite: 1221]
                    style: const TextStyle(
                      // Updated from TextStyle()
                      fontSize: 12, // [cite: 1222]
                      color: AppColors.textTertiary, // [cite: 1222]
                    ),
                  ),
                  const SizedBox(width: 16), // [cite: 1222]
                  const Icon(
                    // Updated from Icon() [cite: 1223]
                    Icons.calendar_today, // [cite: 1223]
                    size: 16, // [cite: 1223]
                    color: AppColors.textTertiary, // [cite: 1223]
                  ),
                  const SizedBox(width: 4), // [cite: 1224]
                  Text(
                    DateFormat('MMM d, yyyy')
                        .format(caseModel.date), // [cite: 1224]
                    style: const TextStyle(
                      // Updated from TextStyle() [cite: 1224]
                      fontSize: 12, // [cite: 1225]
                      color: AppColors.textTertiary, // [cite: 1225]
                    ),
                  ),
                ],
              ),
              if (caseModel.tags.isNotEmpty) ...[
                // [cite: 1226]
                const SizedBox(height: 12), // [cite: 1226]
                Wrap(
                  spacing: 8, // [cite: 1226]
                  runSpacing: 8, // [cite: 1226]
                  children: caseModel.tags.map((tag) {
                    // [cite: 1227]
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8, // [cite: 1227]
                        vertical: 4, // [cite: 1227]
                      ), // [cite: 1228]
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .background, // [cite: 1228]
                        borderRadius: BorderRadius.circular(8), // [cite: 1228]
                      ), // [cite: 1229]
                      child: Text(
                        tag, // [cite: 1229]
                        style: TextStyle(
                          fontSize: 10, // [cite: 1230]
                          color: Theme.of(context)
                              .colorScheme
                              .secondary, // [cite: 1230]
                        ),
                      ),
                    ); // [cite: 1231]
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // _getCategoryColor remains the same [cite: 1232-1237]
  Color _getCategoryColor(String category, BuildContext context) {
    switch (category) {
      case 'Criminal Law':
        return AppColors.error; // [cite: 1232]
      case 'Civil Law':
        return AppColors.info; // [cite: 1233]
      case 'Constitutional Law':
        return AppColors.primaryBlue; // [cite: 1234]
      case 'Corporate Law':
        return AppColors.warning; // [cite: 1235]
      case 'Family Law':
        return AppColors.citizenColor; // [cite: 1236]
      default:
        return Theme.of(context).colorScheme.secondary; // [cite: 1237]
    }
  }
}
