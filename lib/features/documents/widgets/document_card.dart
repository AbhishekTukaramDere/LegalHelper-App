// File: /lib/features/documents/widgets/document_card.dart

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/document_model.dart';

class DocumentCard extends StatelessWidget {
  final DocumentModel document;
  final VoidCallback onDownload;

  const DocumentCard({
    Key? key,
    required this.document,
    required this.onDownload,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface, // Card background
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context)
                .shadowColor
                .withOpacity(0.05), // Subtle shadow
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // File Type Icon
            Container(
              width: 50, // Slightly smaller icon background
              height: 50,
              decoration: BoxDecoration(
                color:
                    AppColors.warning.withOpacity(0.1), // Icon background color
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getFileIcon(document.fileType), // Get icon based on file type
                color: AppColors.warning, // Icon color
                size: 28, // Icon size
              ),
            ),
            const SizedBox(width: 16),

            // Document Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Expanded(
                        child: Text(
                          document.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onBackground,
                          ),
                          maxLines: 2, // Allow title to wrap
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Premium Badge (if applicable)
                      if (document.isPremium)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryGold.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            mainAxisSize:
                                MainAxisSize.min, // Take minimum space
                            children: [
                              Icon(
                                Icons.star,
                                color: AppColors.primaryGold,
                                size: 12,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Premium',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: AppColors.primaryGold,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Description
                  Text(
                    document.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context)
                          .colorScheme
                          .secondary, // Subdued text color
                    ),
                    maxLines: 2, // Limit description lines
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Download Count
                  Row(
                    children: [
                      Icon(
                        Icons
                            .download_for_offline_outlined, // More specific download icon
                        size: 14,
                        color: AppColors.textTertiary, // Very subtle color
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${document.downloadCount} downloads',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),

            // Download Button
            Column(
              // Align button to the top right area
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  padding: EdgeInsets.zero, // Remove default padding
                  constraints: const BoxConstraints(), // Allow custom size
                  onPressed: onDownload,
                  icon: Container(
                    // Custom button appearance
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient, // Use gradient
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryBlue.withOpacity(0.3),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.download,
                      color: AppColors.textWhite, // White icon on gradient
                      size: 20,
                    ),
                  ),
                  tooltip:
                      'Download ${document.fileType}', // Tooltip for accessibility
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to get the appropriate icon based on file type
  IconData _getFileIcon(String fileType) {
    switch (fileType.toUpperCase()) {
      case 'PDF':
        return Icons.picture_as_pdf_outlined; // Use outlined PDF icon
      case 'DOCX':
      case 'DOC':
        return Icons.description_outlined; // Use outlined document icon
      default:
        return Icons.insert_drive_file_outlined; // Generic file icon
    }
  }
}
