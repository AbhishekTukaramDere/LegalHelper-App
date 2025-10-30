// File: /lib/features/know_my_rights/controllers/know_my_rights_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/right_info_model.dart'; // Import the model

class KnowMyRightsController extends GetxController {
  final searchController = TextEditingController();
  final isLoading = false.obs;
  final allRights = <RightInfo>[].obs; // Holds all rights data
  final filteredRights = <RightInfo>[].obs; // Rights to display
  final selectedCategory = 'Citizen'.obs; // Default category

  // Define categories (roles)
  final List<String> categories = [
    'Citizen',
    'Student',
    'Lawyer',
    'Employee',
    'Business', // Added Business Owner context
    'Employer', // Added Employer context
  ];

  @override
  void onInit() {
    super.onInit();
    _loadRightsData(); // Load the hardcoded data
    // Initially filter by the default category
    filterByCategory(selectedCategory.value);
  }

  // Load hardcoded rights data
  Future<void> _loadRightsData() async {
    isLoading.value = true;
    // Simulate loading time
    await Future.delayed(const Duration(milliseconds: 500));

    allRights.value = _getHardcodedRights(); // Get data from helper method

    isLoading.value = false;
    // Apply initial filter after loading
    filterByCategory(selectedCategory.value);
  }

  // Filter rights based on the selected category
  void filterByCategory(String category) {
    selectedCategory.value = category;
    _applyFiltersAndSearch(); // Apply filter and current search term
  }

  // Filter rights based on the search query
  void searchRights(String query) {
    _applyFiltersAndSearch(); // Apply search term and current category filter
  }

  // Combined filter and search logic
  void _applyFiltersAndSearch() {
    final query = searchController.text.toLowerCase().trim();
    final category = selectedCategory.value;

    filteredRights.value = allRights.where((right) {
      // Check if the right belongs to the selected category
      final matchesCategory = right.category == category;

      // Check if the right matches the search query (in title or description)
      final matchesSearch = query.isEmpty ||
          right.title.toLowerCase().contains(query) ||
          right.description.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // --- Hardcoded Rights Data ---
  List<RightInfo> _getHardcodedRights() {
    return [
      // == Citizen Rights (India) ==
      RightInfo(
        id: 'C001',
        title: 'Right to Equality (Article 14)',
        category: 'Citizen',
        description:
            'Ensures equality before the law and equal protection of the laws within the territory of India. Prohibits discrimination on grounds of religion, race, caste, sex, or place of birth.',
        relevantActs: ['Constitution of India - Article 14', 'Article 15'],
        keyPoints: [
          'Equality before law.',
          'Equal protection of laws.',
          'No discrimination based on religion, race, caste, sex, place of birth.',
        ],
      ),
      RightInfo(
        id: 'C002',
        title: 'Right to Freedom (Article 19)',
        category: 'Citizen',
        description:
            'Guarantees six fundamental freedoms: speech and expression, assembly, association, movement, residence, and profession. These rights are subject to reasonable restrictions.',
        relevantActs: ['Constitution of India - Article 19'],
        keyPoints: [
          'Freedom of speech and expression.',
          'Freedom to assemble peacefully without arms.',
          'Freedom to form associations or unions.',
          'Freedom to move freely throughout India.',
          'Freedom to reside and settle anywhere in India.',
          'Freedom to practice any profession, occupation, trade, or business.',
        ],
      ),
      RightInfo(
        id: 'C003',
        title: 'Right to Life and Personal Liberty (Article 21)',
        category: 'Citizen',
        description:
            'Protects life and personal liberty. This right has been interpreted broadly by the Supreme Court to include the right to privacy, right to clean environment, right to health, right to education (Article 21A), etc.',
        relevantActs: ['Constitution of India - Article 21', 'Article 21A'],
        keyPoints: [
          'Protection of life.',
          'Protection of personal liberty.',
          'Includes right to privacy, health, education (up to 14 years).',
        ],
      ),
      RightInfo(
        id: 'C004',
        title: 'Right Against Exploitation (Articles 23-24)',
        category: 'Citizen',
        description:
            'Prohibits traffic in human beings (begar) and other similar forms of forced labor. Also prohibits the employment of children below the age of 14 years in factories, mines, or other hazardous occupations.',
        relevantActs: ['Constitution of India - Article 23', 'Article 24'],
        keyPoints: [
          'Prohibition of human trafficking and forced labour.',
          'Prohibition of child labour (below 14 years) in hazardous jobs.',
        ],
      ),
      RightInfo(
        id: 'C005',
        title: 'Right to Freedom of Religion (Articles 25-28)',
        category: 'Citizen',
        description:
            'Guarantees freedom of conscience and the right to freely profess, practice, and propagate religion, subject to public order, morality, and health. Also includes freedom to manage religious affairs.',
        relevantActs: ['Constitution of India - Articles 25-28'],
        keyPoints: [
          'Freedom of conscience.',
          'Right to profess, practice, and propagate religion.',
          'Freedom to manage religious affairs.',
        ],
      ),
      RightInfo(
        id: 'C006',
        title: 'Cultural and Educational Rights (Articles 29-30)',
        category: 'Citizen',
        description:
            'Protects the interests of minorities by allowing them to conserve their distinct language, script, and culture. Grants minorities the right to establish and administer educational institutions of their choice.',
        relevantActs: ['Constitution of India - Articles 29-30'],
        keyPoints: [
          'Protection of interests of minorities (language, script, culture).',
          'Right of minorities to establish and administer educational institutions.',
        ],
      ),
      RightInfo(
        id: 'C007',
        title: 'Right to Constitutional Remedies (Article 32)',
        category: 'Citizen',
        description:
            'Guarantees the right to move the Supreme Court for the enforcement of Fundamental Rights. The Supreme Court can issue writs like Habeas Corpus, Mandamus, Prohibition, Certiorari, and Quo Warranto.',
        relevantActs: [
          'Constitution of India - Article 32',
          'Article 226 (High Courts)'
        ],
        keyPoints: [
          'Right to approach Supreme Court (and High Courts) for enforcing Fundamental Rights.',
          'Empowers courts to issue writs.',
        ],
      ),
      RightInfo(
        id: 'C008',
        title: 'Right to Information (RTI)',
        category: 'Citizen',
        description:
            'Allows citizens to request information from public authorities, promoting transparency and accountability in government functioning.',
        relevantActs: ['Right to Information Act, 2005'],
        keyPoints: [
          'Right to seek information from government bodies.',
          'Promotes transparency and accountability.',
        ],
      ),

      // == Student Rights (India) ==
      RightInfo(
        id: 'S001',
        title: 'Right to Education (Article 21A)',
        category: 'Student',
        description:
            'The Constitution guarantees free and compulsory education for all children between the ages of 6 and 14 years as a Fundamental Right.',
        relevantActs: [
          'Constitution of India - Article 21A',
          'Right of Children to Free and Compulsory Education Act, 2009'
        ],
        keyPoints: [
          'Free and compulsory education (6-14 years).',
          'Fundamental Right.',
        ],
      ),
      RightInfo(
        id: 'S002',
        title: 'Right Against Ragging',
        category: 'Student',
        description:
            'Ragging in educational institutions is strictly prohibited and punishable under various regulations (UGC regulations) and state laws. Institutions are mandated to have anti-ragging committees and take preventive measures.',
        relevantActs: [
          'UGC Regulations on Curbing the Menace of Ragging',
          'State Anti-Ragging Acts'
        ],
        keyPoints: [
          'Ragging is a punishable offense.',
          'Institutions must have anti-ragging policies.',
          'Victims can file complaints.',
        ],
      ),
      RightInfo(
        id: 'S003',
        title: 'Right to Fair Admission Process',
        category: 'Student',
        description:
            'Students have the right to a transparent and non-discriminatory admission process based on merit or established criteria as per the institution\'s rules and relevant reservation policies.',
        relevantActs: [
          'Constitution of India - Article 15',
          'Institution Admission Rules'
        ],
        keyPoints: [
          'Admission based on merit/criteria.',
          'Non-discrimination (subject to reservation).',
          'Transparency in process.',
        ],
      ),
      RightInfo(
        id: 'S004',
        title: 'Right to Access Facilities',
        category: 'Student',
        description:
            'Enrolled students generally have the right to access libraries, laboratories, sports facilities, and other resources provided by the educational institution as per its rules.',
        relevantActs: ['Institution Rules and Regulations'],
        keyPoints: [
          'Access to library, labs, etc.',
          'Subject to institutional rules.',
        ],
      ),

      // == Lawyer Rights (India) ==
      RightInfo(
        id: 'L001',
        title: 'Right to Practice',
        category: 'Lawyer',
        description:
            'Enrolled advocates have the right to practice law before any court or tribunal in India, subject to the Advocates Act and rules framed by the Bar Council.',
        relevantActs: ['Advocates Act, 1961'],
        keyPoints: [
          'Right to appear before courts/tribunals.',
          'Subject to enrollment and rules.',
        ],
      ),
      RightInfo(
        id: 'L002',
        title: 'Right to Audience',
        category: 'Lawyer',
        description:
            'Advocates have the right to be heard by courts and tribunals when representing their clients, ensuring fair representation.',
        relevantActs: [
          'Advocates Act, 1961',
          'Code of Civil Procedure',
          'Code of Criminal Procedure'
        ],
        keyPoints: [
          'Right to present arguments for the client.',
          'Essential for fair trial/hearing.',
        ],
      ),
      RightInfo(
        id: 'L003',
        title: 'Privilege Against Disclosure (Attorney-Client Privilege)',
        category: 'Lawyer',
        description:
            'Communications between a lawyer and their client made for the purpose of seeking or giving legal advice are privileged and generally cannot be disclosed without the client\'s consent.',
        relevantActs: ['Indian Evidence Act, 1872 - Section 126'],
        keyPoints: [
          'Confidentiality of lawyer-client communication.',
          'Client holds the privilege.',
          'Exceptions apply (e.g., furtherance of crime).',
        ],
      ),
      RightInfo(
        id: 'L004',
        title: 'Right to Fees',
        category: 'Lawyer',
        description:
            'Advocates have the right to charge reasonable fees for their professional services rendered, as agreed upon with the client or as per established norms.',
        relevantActs: ['Bar Council Rules'],
        keyPoints: [
          'Entitlement to payment for services.',
          'Fees should be reasonable and agreed upon.',
        ],
      ),

      // == Employee Rights (India) ==
      RightInfo(
        id: 'E001',
        title: 'Right to Minimum Wage',
        category: 'Employee',
        description:
            'Employees are entitled to receive wages not less than the minimum rates fixed by the government for their specific employment category and region.',
        relevantActs: ['Minimum Wages Act, 1948'],
        keyPoints: [
          'Guaranteed minimum pay based on work/region.',
          'Varies across states and industries.',
        ],
      ),
      RightInfo(
        id: 'E002',
        title: 'Right to Equal Pay for Equal Work',
        category: 'Employee',
        description:
            'Prohibits discrimination in remuneration based on gender for the same work or work of a similar nature.',
        relevantActs: ['Equal Remuneration Act, 1976'],
        keyPoints: [
          'No gender discrimination in wages.',
          'Applies to same or similar work.',
        ],
      ),
      RightInfo(
        id: 'E003',
        title: 'Right Against Unfair Dismissal',
        category: 'Employee',
        description:
            'Workmen (as defined under the Industrial Disputes Act) have protection against arbitrary termination. Employers must follow due process, provide notice/pay in lieu, and potentially compensation, depending on the circumstances and length of service.',
        relevantActs: ['Industrial Disputes Act, 1947'],
        keyPoints: [
          'Protection for certain categories of employees.',
          'Requires notice period or pay.',
          'Procedures for retrenchment/termination must be followed.',
        ],
      ),
      RightInfo(
        id: 'E004',
        title: 'Right to Safe Working Environment',
        category: 'Employee',
        description:
            'Employers are obligated to provide a safe workplace, free from hazards. Specific laws like the Factories Act regulate safety measures. The Sexual Harassment of Women at Workplace Act mandates prevention and redressal mechanisms.',
        relevantActs: [
          'Factories Act, 1948',
          'Sexual Harassment of Women at Workplace (Prevention, Prohibition and Redressal) Act, 2013'
        ],
        keyPoints: [
          'Employer\'s duty to ensure safety.',
          'Protection against workplace harassment.',
        ],
      ),
      RightInfo(
        id: 'E005',
        title: 'Right to Maternity Benefit',
        category: 'Employee',
        description:
            'Eligible women employees are entitled to paid maternity leave and other benefits before and after childbirth.',
        relevantActs: ['Maternity Benefit Act, 1961 (Amended)'],
        keyPoints: [
          'Paid leave for eligible women employees (typically 26 weeks).',
          'Other benefits like creche facility may apply.',
        ],
      ),

      // == Business Rights (India) ==
      RightInfo(
        id: 'B001',
        title: 'Right to Establish and Run a Business',
        category: 'Business',
        description:
            'Citizens have the fundamental right to practice any profession, or to carry on any occupation, trade or business (Article 19(1)(g)), subject to reasonable restrictions and necessary licenses/registrations.',
        relevantActs: [
          'Constitution of India - Article 19(1)(g)',
          'Relevant registration acts (Companies Act, Partnership Act, etc.)'
        ],
        keyPoints: [
          'Fundamental right to conduct business.',
          'Subject to regulations, licenses, and restrictions.',
        ],
      ),
      RightInfo(
        id: 'B002',
        title: 'Right to Enforce Contracts',
        category: 'Business',
        description:
            'Businesses have the right to enter into legally binding contracts and seek legal remedies if the other party breaches the contract terms.',
        relevantActs: ['Indian Contract Act, 1872'],
        keyPoints: [
          'Right to form valid contracts.',
          'Right to sue for breach of contract.',
        ],
      ),
      RightInfo(
        id: 'B003',
        title: 'Right to Protect Intellectual Property (IP)',
        category: 'Business',
        description:
            'Businesses can protect their unique creations like trademarks, patents, copyrights, and designs through registration, granting exclusive rights for their use.',
        relevantActs: [
          'Trade Marks Act, 1999',
          'Patents Act, 1970',
          'Copyright Act, 1957',
          'Designs Act, 2000'
        ],
        keyPoints: [
          'Protection for logos, inventions, creative works, designs.',
          'Registration provides legal exclusivity.',
        ],
      ),
      RightInfo(
        id: 'B004',
        title: 'Right Against Unfair Competition',
        category: 'Business',
        description:
            'Businesses are protected against deceptive practices, false advertising, and other unfair methods of competition by competitors.',
        relevantActs: [
          'Competition Act, 2002',
          'Consumer Protection Act, 2019'
        ],
        keyPoints: [
          'Protection from anti-competitive practices.',
          'Action against misleading advertisements.',
        ],
      ),

      // == Employer Rights (India) ==
      RightInfo(
        id: 'ER001',
        title: 'Right to Manage Business Operations',
        category: 'Employer',
        description:
            'Employers have the right to direct and control their business operations, including assigning work, setting performance standards, and making operational decisions, within the bounds of law and employment contracts.',
        relevantActs: ['Employment Contracts', 'Company Policies'],
        keyPoints: [
          'Right to direct workforce.',
          'Set rules and standards (within legal limits).',
          'Make operational decisions.',
        ],
      ),
      RightInfo(
        id: 'ER002',
        title: 'Right to Take Disciplinary Action',
        category: 'Employer',
        description:
            'Employers can take disciplinary action against employees for misconduct, poor performance, or violation of company policies, provided they follow principles of natural justice (fair hearing) and adhere to legal procedures.',
        relevantActs: [
          'Industrial Disputes Act, 1947',
          'Standing Orders (if applicable)',
          'Employment Contracts'
        ],
        keyPoints: [
          'Right to discipline for valid reasons.',
          'Must follow fair procedures (show cause, inquiry).',
          'Action must be proportionate to misconduct.',
        ],
      ),
      RightInfo(
        id: 'ER003',
        title: 'Right to Protect Confidential Information',
        category: 'Employer',
        description:
            'Employers can take legal steps to protect their trade secrets, client lists, and other confidential business information from unauthorized disclosure or use by employees, often through non-disclosure agreements (NDAs).',
        relevantActs: ['Indian Contract Act, 1872', 'Common Law Principles'],
        keyPoints: [
          'Protection of trade secrets and sensitive data.',
          'Use of NDAs and confidentiality clauses.',
          'Legal action possible for breaches.',
        ],
      ),
      RightInfo(
        id: 'ER004',
        title: 'Right to Terminate Employment (with Cause/Procedure)',
        category: 'Employer',
        description:
            'Employers can terminate employment contracts based on valid reasons (e.g., misconduct, redundancy, poor performance) by following the legally prescribed procedures, including providing notice or pay in lieu thereof, and adhering to laws like the Industrial Disputes Act where applicable.',
        relevantActs: [
          'Industrial Disputes Act, 1947',
          'Shops and Establishment Act (State-specific)',
          'Employment Contracts'
        ],
        keyPoints: [
          'Termination must be for valid reasons.',
          'Legal procedures (notice, compensation) must be followed.',
          'Rights vary based on employee category (workman vs. non-workman).',
        ],
      ),
    ];
  }
}
