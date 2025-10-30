import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.privacy_tip, color: Colors.blue, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Privacy Matters',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Last Updated: 24 October 2025',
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
            ),
            const SizedBox(height: 24),
            const Text(
              'At LegalHelper, we are committed to protecting your privacy and ensuring the security of your personal information. This Privacy Policy explains how we collect, use, store, and protect your data.',
              style: TextStyle(fontSize: 15, height: 1.6),
            ),
            const SizedBox(height: 32),
            _buildSection(
              title: '1. Information We Collect',
              content:
                  'We collect information that you provide directly to us, including:',
              items: [
                'Account Information: Name, email address, phone number, and profile details',
                'Legal Queries: Questions and interactions with our AI assistant',
                'Document Uploads: Legal documents you choose to analyze (encrypted and secure)',
                'Usage Data: App interactions, features used, and preferences',
                'Device Information: Device type, operating system, and app version',
                'Location Data: General location for providing region-specific legal information (optional)',
              ],
            ),
            _buildSection(
              title: '2. How We Use Your Information',
              content: 'Your information is used to:',
              items: [
                'Provide personalized legal assistance and AI-powered responses',
                'Improve and optimize our services and user experience',
                'Send important updates, notifications, and security alerts',
                'Conduct research and analysis to enhance our AI capabilities',
                'Comply with legal obligations and prevent fraudulent activities',
                'Provide customer support and respond to your inquiries',
              ],
            ),
            _buildSection(
              title: '3. Data Storage and Security',
              content: 'We implement industry-standard security measures:',
              items: [
                'End-to-end encryption for sensitive data transmission',
                'Secure cloud storage with regular backups',
                'Multi-factor authentication options for account protection',
                'Regular security audits and vulnerability assessments',
                'Strict access controls and employee training on data protection',
                'Compliance with GDPR, CCPA, and other data protection regulations',
              ],
            ),
            _buildSection(
              title: '4. Data Sharing and Third Parties',
              content: 'We respect your privacy and limit data sharing:',
              items: [
                'We DO NOT sell your personal information to third parties',
                'We DO NOT share your legal queries or documents without consent',
                'We may share anonymized, aggregated data for research purposes',
                'Third-party service providers (hosting, analytics) are bound by strict confidentiality agreements',
                'We may disclose information when required by law or to protect rights and safety',
              ],
            ),
            _buildSection(
              title: '5. Your Rights and Choices',
              content: 'You have control over your data:',
              items: [
                'Access: Request a copy of all data we hold about you',
                'Correction: Update or correct inaccurate information',
                'Deletion: Request permanent deletion of your account and data',
                'Portability: Export your data in a machine-readable format',
                'Opt-out: Unsubscribe from marketing communications anytime',
                'Restrict Processing: Limit how we use your information',
              ],
            ),
            _buildSection(
              title: '6. Cookies and Tracking',
              content: 'We use cookies and similar technologies for:',
              items: [
                'Essential cookies: Required for app functionality',
                'Analytics cookies: Understanding user behavior and improving services',
                'Preference cookies: Remembering your settings and preferences',
                'You can manage cookie preferences in your device settings',
              ],
            ),
            _buildSection(
              title: '7. Children\'s Privacy',
              content:
                  'LegalHelper is not intended for users under 13 years of age. We do not knowingly collect personal information from children. If you believe a child has provided us with personal information, please contact us immediately.',
              items: [],
            ),
            _buildSection(
              title: '8. International Data Transfers',
              content:
                  'Your data may be transferred and processed in countries outside your residence. We ensure appropriate safeguards are in place, including:',
              items: [
                'Standard contractual clauses approved by regulatory authorities',
                'Adequacy decisions for countries with equivalent data protection',
                'Your consent when required by law',
              ],
            ),
            _buildSection(
              title: '9. Data Retention',
              content:
                  'We retain your personal information only as long as necessary:',
              items: [
                'Active accounts: Data retained while your account is active',
                'Deleted accounts: Most data deleted within 30 days of deletion request',
                'Legal requirements: Some data may be retained to comply with legal obligations',
                'Anonymized data: May be retained indefinitely for research and improvement',
              ],
            ),
            _buildSection(
              title: '10. Changes to This Policy',
              content:
                  'We may update this Privacy Policy periodically. We will notify you of significant changes via:',
              items: [
                'In-app notifications',
                'Email to your registered address',
                'Prominent notice on our website',
                'Continued use after changes constitutes acceptance',
              ],
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.contact_mail, color: Colors.green),
                      SizedBox(width: 12),
                      Text(
                        'Contact Us',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'If you have questions about this Privacy Policy or wish to exercise your rights, please contact us:',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  _buildContactRow(Icons.email, 'privacy@legalhelper.ai'),
                  _buildContactRow(
                      Icons.language, 'www.legalhelper.ai/privacy'),
                  _buildContactRow(Icons.location_on,
                      'Data Protection Officer\n123 Legal Avenue, Suite 100\nLegal District, LD 12345'),
                ],
              ),
            ),
            const SizedBox(height: 24),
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

  static Widget _buildSection({
    required String title,
    required String content,
    required List<String> items,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Colors.black87,
            ),
          ),
          if (items.isNotEmpty) ...[
            const SizedBox(height: 12),
            ...items
                .map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 8, left: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 8),
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item,
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                color: Colors.grey[800],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ],
        ],
      ),
    );
  }

  static Widget _buildContactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
