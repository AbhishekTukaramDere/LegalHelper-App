import 'package:flutter/material.dart';

class FaqsPage extends StatefulWidget {
  const FaqsPage({super.key});

  @override
  State<FaqsPage> createState() => _FaqsPageState();
}

class _FaqsPageState extends State<FaqsPage> {
  String _selectedCategory = 'All';
  String _searchQuery = '';

  final List<String> _categories = [
    'All',
    'Getting Started',
    'Account & Settings',
    'Features',
    'Privacy & Security',
    'Billing',
    'Technical',
  ];

  final List<Map<String, String>> _faqs = [
    {
      'category': 'Getting Started',
      'question': 'What is LegalHelper?',
      'answer':
          'LegalHelper is an AI-powered legal assistance platform that provides instant legal information, document analysis, and personalized guidance. It\'s designed to make legal knowledge accessible to everyone, whether you\'re a citizen, lawyer, or law student.',
    },
    {
      'category': 'Getting Started',
      'question': 'How do I get started with LegalHelper?',
      'answer':
          'Simply download the app, create an account, select your role (citizen, lawyer, or student), and start exploring. You can ask legal questions, upload documents for analysis, or browse our legal resources library.',
    },
    {
      'category': 'Getting Started',
      'question': 'Is LegalHelper free to use?',
      'answer':
          'LegalHelper offers both free and premium plans. The free plan includes basic AI assistance and limited document analysis. Premium plans unlock advanced features, unlimited queries, priority support, and more detailed legal analysis.',
    },
    {
      'category': 'Account & Settings',
      'question': 'How do I change my language?',
      'answer':
          'Go to the Menu Drawer, tap on "Language" or "Settings", and select your preferred language from the available options. LegalHelper supports multiple languages including English, Spanish, French, German, Hindi, and more.',
    },
    {
      'category': 'Account & Settings',
      'question': 'How do I switch roles?',
      'answer':
          'In the Menu Drawer, tap on "Switch Role" to change between citizen, lawyer, and student roles. Each role provides tailored features and content relevant to your needs. You can switch roles anytime without losing your data.',
    },
    {
      'category': 'Account & Settings',
      'question': 'Can I have multiple accounts?',
      'answer':
          'Each user is allowed one account per email address. However, you can switch between different roles within the same account to access role-specific features.',
    },
    {
      'category': 'Account & Settings',
      'question': 'How do I update my profile information?',
      'answer':
          'Navigate to Menu > Profile > Edit Profile. Here you can update your name, email, phone number, profile picture, and professional credentials if you\'re a lawyer.',
    },
    {
      'category': 'Features',
      'question': 'What types of legal questions can I ask?',
      'answer':
          'You can ask questions about civil law, criminal law, family law, property law, contract law, employment law, and more. Our AI provides general legal information, but remember it\'s not a substitute for professional legal advice.',
    },
    {
      'category': 'Features',
      'question': 'How does document analysis work?',
      'answer':
          'Upload any legal document (contracts, agreements, notices, etc.) and our AI will analyze it, highlight key clauses, identify potential issues, explain legal terms, and provide a summary. Supported formats include PDF, DOC, DOCX, and images.',
    },
    {
      'category': 'Features',
      'question': 'Can I save my conversations?',
      'answer':
          'Yes! All your conversations are automatically saved in your account. You can access them anytime from the "Chat History" section. You can also bookmark important conversations for quick access.',
    },
    {
      'category': 'Features',
      'question': 'What is the Legal Resources Library?',
      'answer':
          'Our library contains thousands of legal articles, case laws, statutes, regulations, and guides. You can search by topic, jurisdiction, or keywords. Premium users get access to advanced search filters and downloadable resources.',
    },
    {
      'category': 'Features',
      'question': 'How accurate is the AI legal assistant?',
      'answer':
          'Our AI is trained on vast legal databases and continuously updated. While it provides highly accurate general legal information, it should not replace consultation with a licensed attorney for specific legal matters. Always verify critical information with a legal professional.',
    },
    {
      'category': 'Privacy & Security',
      'question': 'How is my data protected?',
      'answer':
          'We use end-to-end encryption, secure cloud storage, and follow strict privacy policies compliant with GDPR and CCPA. Your conversations and documents are never shared with third parties without your explicit consent. We implement regular security audits and multi-factor authentication.',
    },
    {
      'category': 'Privacy & Security',
      'question': 'Are my legal queries confidential?',
      'answer':
          'Absolutely. All your queries and uploaded documents are encrypted and stored securely. We do not share your personal legal information with anyone. You can also delete your conversations and documents anytime.',
    },
    {
      'category': 'Privacy & Security',
      'question': 'Can I delete my account and data?',
      'answer':
          'Yes, you have full control over your data. Go to Settings > Account > Delete Account. This will permanently remove all your personal information, conversations, and documents within 30 days.',
    },
    {
      'category': 'Privacy & Security',
      'question': 'Do you share my information with lawyers or law firms?',
      'answer':
          'No, we never share your information without your explicit permission. If you choose to connect with a lawyer through our platform, you control what information is shared.',
    },
    {
      'category': 'Billing',
      'question': 'What payment methods do you accept?',
      'answer':
          'We accept credit cards (Visa, Mastercard, Amex), debit cards, PayPal, Apple Pay, Google Pay, and bank transfers. All transactions are processed securely through encrypted payment gateways.',
    },
    {
      'category': 'Billing',
      'question': 'Can I cancel my subscription anytime?',
      'answer':
          'Yes, you can cancel your subscription anytime from Settings > Subscription > Cancel. You\'ll continue to have premium access until the end of your billing period. No cancellation fees apply.',
    },
    {
      'category': 'Billing',
      'question': 'Do you offer refunds?',
      'answer':
          'We offer a 14-day money-back guarantee for annual subscriptions if you\'re not satisfied. Monthly subscriptions are non-refundable but can be canceled anytime. Contact support@legalhelper.ai for refund requests.',
    },
    {
      'category': 'Technical',
      'question': 'What devices are supported?',
      'answer':
          'LegalHelper is available on iOS (12.0+), Android (8.0+), and web browsers (Chrome, Firefox, Safari, Edge). You can sync your account across all devices.',
    },
    {
      'category': 'Technical',
      'question': 'The app is not loading. What should I do?',
      'answer':
          'Try these steps: 1) Check your internet connection, 2) Force close and restart the app, 3) Clear app cache from Settings, 4) Update to the latest version, 5) Restart your device. If the issue persists, contact our support team.',
    },
    {
      'category': 'Technical',
      'question': 'How do I report a bug or issue?',
      'answer':
          'Go to Menu > Help & Support > Report a Bug. Provide details about the issue, including screenshots if possible. Our technical team will investigate and respond within 24-48 hours.',
    },
    {
      'category': 'Technical',
      'question': 'Can I use LegalHelper offline?',
      'answer':
          'Some features like viewing saved conversations and downloaded resources work offline. However, AI assistance, document analysis, and legal database access require an internet connection.',
    },
    {
      'category': 'Technical',
      'question': 'Who can I contact for support?',
      'answer':
          'You can reach our support team via:\n• Email: support@legalhelper.ai\n• In-app chat (Menu > Help & Support > Chat with Us)\n• Phone: +91 7249648750 (Mon-Fri, 9 AM - 6 PM EST)\n• Help Center: www.legalhelper.ai/help\n\nPremium users get priority support with 24/7 availability.',
    },
  ];

  List<Map<String, String>> get _filteredFaqs {
    return _faqs.where((faq) {
      final matchesCategory =
          _selectedCategory == 'All' || faq['category'] == _selectedCategory;
      final matchesSearch = _searchQuery.isEmpty ||
          faq['question']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          faq['answer']!.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Frequently Asked Questions'),
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            color: Theme.of(context).primaryColor.withOpacity(0.05),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search questions...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _categories.map((category) {
                      final isSelected = _selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedCategory = category;
                            });
                          },
                          backgroundColor: Colors.white,
                          selectedColor:
                              Theme.of(context).primaryColor.withOpacity(0.2),
                          checkmarkColor: Theme.of(context).primaryColor,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Theme.of(context).primaryColor
                                : Colors.black87,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _filteredFaqs.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No questions found',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try a different search or category',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: _filteredFaqs.length + 1,
                    itemBuilder: (context, index) {
                      if (index == _filteredFaqs.length) {
                        return _buildContactSupport(context);
                      }
                      final faq = _filteredFaqs[index];
                      return _FaqItem(
                        question: faq['question']!,
                        answer: faq['answer']!,
                        category: faq['category']!,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactSupport(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16, bottom: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).primaryColor.withOpacity(0.1),
            Theme.of(context).primaryColor.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).primaryColor.withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.help_outline,
            size: 48,
            color: Theme.of(context).primaryColor,
          ),
          const SizedBox(height: 12),
          const Text(
            'Still have questions?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Our support team is here to help you',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to support or open email
            },
            icon: const Icon(Icons.email),
            label: const Text('Contact Support'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  final String question;
  final String answer;
  final String category;

  const _FaqItem({
    required this.question,
    required this.answer,
    required this.category,
  });

  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[300]!),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          onExpansionChanged: (expanded) {
            setState(() {
              _isExpanded = expanded;
            });
          },
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _isExpanded
                  ? Theme.of(context).primaryColor.withOpacity(0.1)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.help_outline,
              color: _isExpanded
                  ? Theme.of(context).primaryColor
                  : Colors.grey[600],
              size: 24,
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  widget.category,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.question,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          trailing: Icon(
            _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: Theme.of(context).primaryColor,
          ),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.answer,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.grey[700],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  'Was this helpful?',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Thanks for your feedback!'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.thumb_up_outlined),
                  iconSize: 20,
                  color: Colors.green,
                  tooltip: 'Yes',
                ),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('We\'ll work on improving this answer.'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.thumb_down_outlined),
                  iconSize: 20,
                  color: Colors.red,
                  tooltip: 'No',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
