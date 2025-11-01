import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/text_styles.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Privacy Policy',
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Last Updated
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: AppColors.electricBlue),
                  const SizedBox(width: 8),
                  Text(
                    'Last Updated: November 1, 2025',
                    style: AppTextStyles.labelMedium.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Introduction
            _buildSection(
              title: '1. Introduction',
              content:
                  'At Live Streaming App, we are committed to protecting your privacy and ensuring the security of your personal information. This Privacy Policy explains how we collect, use, disclose, and safeguard your data when you use our mobile application and services.',
            ),

            _buildSection(
              title: '2. Information We Collect',
              content:
                  'We collect several types of information to provide and improve our services:\n\n• Personal Information: Name, email address, phone number, profile picture\n• Account Information: Username, password (encrypted), preferences\n• Content: Streams, videos, photos, messages, and comments you create\n• Usage Data: App interactions, features used, time spent, device information\n• Location Data: Approximate location based on IP address (with your consent)\n• Payment Information: Payment details for in-app purchases (processed securely)',
            ),

            _buildSection(
              title: '3. How We Collect Information',
              content:
                  'We collect information through:\n\n• Information you provide directly when creating an account or using features\n• Automatic collection through cookies and similar technologies\n• Third-party services (Google, Facebook) when you use social login\n• Device sensors and settings with your permission',
            ),

            _buildSection(
              title: '4. How We Use Your Information',
              content:
                  'We use your information to:\n\n• Provide, maintain, and improve our services\n• Create and manage your account\n• Process transactions and send notifications\n• Personalize your experience and content recommendations\n• Communicate with you about updates, promotions, and support\n• Detect and prevent fraud, abuse, and illegal activities\n• Analyze usage patterns and improve app performance\n• Comply with legal obligations',
            ),

            _buildSection(
              title: '5. Information Sharing',
              content:
                  'We may share your information with:\n\n• Other Users: Your profile information and public content are visible to other users\n• Service Providers: Third-party companies that help us operate our services (hosting, analytics, payment processing)\n• Business Partners: With your consent for specific features or promotions\n• Legal Requirements: When required by law or to protect our rights\n• Business Transfers: In case of merger, acquisition, or sale of assets',
            ),

            _buildSection(
              title: '6. Data Storage and Security',
              content:
                  'We implement industry-standard security measures to protect your data:\n\n• Encryption of data in transit and at rest\n• Secure server infrastructure\n• Regular security audits and updates\n• Access controls and authentication\n• However, no method of transmission over the internet is 100% secure',
            ),

            _buildSection(
              title: '7. Your Privacy Rights',
              content:
                  'You have the right to:\n\n• Access your personal information\n• Correct inaccurate data\n• Request deletion of your account and data\n• Object to certain data processing activities\n• Export your data in a portable format\n• Withdraw consent for data collection\n• Opt-out of marketing communications',
            ),

            _buildSection(
              title: '8. Cookies and Tracking',
              content:
                  'We use cookies and similar technologies to:\n\n• Remember your preferences and settings\n• Analyze app usage and performance\n• Provide personalized content and advertisements\n• Improve security and prevent fraud\n\nYou can control cookies through your device settings.',
            ),

            _buildSection(
              title: '9. Children\'s Privacy',
              content:
                  'Our services are not intended for children under 13 years of age. We do not knowingly collect personal information from children under 13. If we become aware of such collection, we will delete the information immediately.',
            ),

            _buildSection(
              title: '10. Third-Party Services',
              content:
                  'Our app may contain links to third-party websites or integrate with third-party services:\n\n• Google Sign-In and Analytics\n• Facebook Login\n• Payment processors\n• Advertising networks\n\nThese services have their own privacy policies, and we are not responsible for their practices.',
            ),

            _buildSection(
              title: '11. Data Retention',
              content:
                  'We retain your information for as long as necessary to:\n\n• Provide our services\n• Comply with legal obligations\n• Resolve disputes\n• Enforce our agreements\n\nWhen you delete your account, we will delete or anonymize your information within 90 days, except as required by law.',
            ),

            _buildSection(
              title: '12. International Data Transfers',
              content:
                  'Your information may be transferred to and processed in countries other than your own. We ensure appropriate safeguards are in place to protect your data in accordance with this Privacy Policy.',
            ),

            _buildSection(
              title: '13. Changes to Privacy Policy',
              content:
                  'We may update this Privacy Policy from time to time. We will notify you of significant changes through:\n\n• In-app notifications\n• Email notifications\n• Update notice on our website\n\nContinued use of our services after changes indicates acceptance of the updated policy.',
            ),

            _buildSection(
              title: '14. Contact Us',
              content:
                  'If you have questions or concerns about this Privacy Policy or our data practices, please contact us:\n\nEmail: privacy@livestreamapp.com\nData Protection Officer: dpo@livestreamapp.com\nAddress: 123 Stream Street, Digital City, 12345\nPhone: +1 (555) 123-4567',
            ),

            _buildSection(
              title: '15. Your Consent',
              content:
                  'By using our services, you consent to the collection, use, and sharing of your information as described in this Privacy Policy.',
            ),

            const SizedBox(height: 40),

            // Acceptance Button
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.pink, AppColors.magenta]),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.pink.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => context.pop(),
                  borderRadius: BorderRadius.circular(12),
                  child: Center(
                    child: Text(
                      'I Understand',
                      style: AppTextStyles.titleSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary, height: 1.6),
          ),
        ],
      ),
    );
  }
}
