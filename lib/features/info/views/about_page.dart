import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.balance,
                  size: 60,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'LegalHelper',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Your AI Legal Companion',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.green),
                ),
                child: const Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            _buildSectionTitle('Our Mission'),
            const SizedBox(height: 12),
            const Text(
              'LegalHelper is designed to democratize legal knowledge and make it accessible to everyone. We aim to bridge the gap between complex legal systems and everyday citizens by providing AI-powered legal assistance, making justice more accessible and understandable.',
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Key Features'),
            const SizedBox(height: 12),
            _buildFeatureItem(
              icon: Icons.chat_bubble_outline,
              title: 'AI Legal Assistant',
              description:
                  'Get instant answers to your legal questions powered by advanced AI technology.',
            ),
            _buildFeatureItem(
              icon: Icons.document_scanner,
              title: 'Document Analysis',
              description:
                  'Upload and analyze legal documents with AI-driven insights and summaries.',
            ),
            _buildFeatureItem(
              icon: Icons.library_books,
              title: 'Legal Resources',
              description:
                  'Access a comprehensive library of legal articles, case laws, and regulations.',
            ),
            _buildFeatureItem(
              icon: Icons.people_outline,
              title: 'Multi-Role Support',
              description:
                  'Tailored experiences for citizens, lawyers, and law students.',
            ),
            _buildFeatureItem(
              icon: Icons.language,
              title: 'Multi-Language',
              description:
                  'Available in multiple languages to serve diverse communities.',
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Who We Serve'),
            const SizedBox(height: 12),
            _buildRoleCard(
              icon: Icons.person,
              title: 'Citizens',
              description:
                  'Everyday people seeking legal guidance and understanding their rights.',
            ),
            const SizedBox(height: 12),
            _buildRoleCard(
              icon: Icons.gavel,
              title: 'Lawyers',
              description:
                  'Legal professionals looking for quick research and case analysis tools.',
            ),
            const SizedBox(height: 12),
            _buildRoleCard(
              icon: Icons.school,
              title: 'Law Students',
              description:
                  'Students learning and exploring various aspects of law and legal systems.',
            ),
            const SizedBox(height: 32),
            _buildSectionTitle('Contact Us'),
            const SizedBox(height: 12),
            _buildContactItem(Icons.email, 'support@legalhelper.ai'),
            _buildContactItem(Icons.language, 'www.legalhelper.ai'),
            _buildContactItem(Icons.phone, '+91 7249648750'),
            const SizedBox(height: 32),
            Center(
              child: Text(
                '© 2025 LegalHelper. All rights reserved.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blue, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32, color: Colors.blue),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(fontSize: 15),
          ),
        ],
      ),
    );
  }
}
