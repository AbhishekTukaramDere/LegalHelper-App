// File: /lib/features/know_my_rights/widgets/right_info_card.dart

import 'package:flutter/material.dart';
import '../../../data/models/right_info_model.dart';
import '../../../core/constants/app_colors.dart'; // Ensure correct path

class RightInfoCard extends StatefulWidget {
  final RightInfo rightInfo;

  const RightInfoCard({Key? key, required this.rightInfo}) : super(key: key);

  @override
  State<RightInfoCard> createState() => _RightInfoCardState();
}

class _RightInfoCardState extends State<RightInfoCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final right = widget.rightInfo;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shadowColor: theme.shadowColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        tilePadding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        onExpansionChanged: (bool expanded) {
          setState(() {
            _isExpanded = expanded;
          });
        },
        leading: Icon(
          Icons.gavel, // Or another relevant icon
          color: AppColors.primaryBlue, // Consistent color
          size: 28,
        ),
        title: Text(
          right.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        trailing: Icon(
          _isExpanded ? Icons.expand_less : Icons.expand_more,
          color: AppColors.primaryBlue,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          // Detailed Description
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              right.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.secondary,
                height: 1.5, // Better readability
              ),
            ),
          ),

          // Key Points (if available)
          if (right.keyPoints != null && right.keyPoints!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Key Points:',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 4),
            ...right.keyPoints!.map((point) => Padding(
                  padding: const EdgeInsets.only(left: 8.0, bottom: 4.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ',
                          style: TextStyle(
                              color: AppColors.primaryBlue,
                              fontWeight: FontWeight.bold)),
                      Expanded(
                        child: Text(
                          point,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],

          // Relevant Acts (if available)
          if (right.relevantActs != null && right.relevantActs!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Relevant Acts/Articles:',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: right.relevantActs!
                  .map((act) => Chip(
                        label: Text(act),
                        backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                        labelStyle: const TextStyle(
                            fontSize: 10, color: AppColors.primaryBlue),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        materialTapTargetSize: MaterialTapTargetSize
                            .shrinkWrap, // Smaller tap area
                      ))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
