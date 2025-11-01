import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/text_styles.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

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
          'Terms & Conditions',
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
                  'Welcome to Live Streaming App ("we," "our," or "us"). These Terms and Conditions govern your access to and use of our mobile application, website, and services. By accessing or using our platform, you agree to be bound by these Terms.',
            ),

            _buildSection(
              title: '2. Acceptance of Terms',
              content:
                  'By creating an account or using our services, you acknowledge that you have read, understood, and agree to be bound by these Terms and Conditions, as well as our Privacy Policy. If you do not agree to these terms, please do not use our services.',
            ),

            _buildSection(
              title: '3. User Accounts',
              content:
                  'You must create an account to access certain features of our platform. You are responsible for:\n\n• Maintaining the confidentiality of your account credentials\n• All activities that occur under your account\n• Ensuring that your account information is accurate and up-to-date\n• Notifying us immediately of any unauthorized use of your account',
            ),

            _buildSection(
              title: '4. User Content',
              content:
                  'Our platform allows you to stream, upload, and share content. By posting content, you:\n\n• Retain ownership of your content\n• Grant us a worldwide, non-exclusive license to use, reproduce, and distribute your content\n• Represent that you have all necessary rights to the content you share\n• Agree not to post content that is illegal, harmful, or violates others\' rights',
            ),

            _buildSection(
              title: '5. Prohibited Activities',
              content:
                  'You agree not to:\n\n• Violate any applicable laws or regulations\n• Infringe upon intellectual property rights\n• Harass, abuse, or harm other users\n• Post spam or misleading content\n• Attempt to hack or disrupt our services\n• Use bots or automated tools without permission\n• Impersonate others or misrepresent your identity',
            ),

            _buildSection(
              title: '6. Virtual Gifts and Payments',
              content:
                  'Our platform may offer virtual gifts and in-app purchases:\n\n• All purchases are final and non-refundable\n• Virtual items have no real-world monetary value\n• We reserve the right to modify pricing at any time\n• You are responsible for all charges incurred on your account',
            ),

            _buildSection(
              title: '7. VIP Membership',
              content:
                  'VIP memberships provide premium features and benefits:\n\n• Membership fees are charged according to the selected plan\n• Benefits are subject to change with notice\n• Memberships auto-renew unless cancelled\n• Refunds are not provided for partial membership periods',
            ),

            _buildSection(
              title: '8. Content Moderation',
              content:
                  'We reserve the right to:\n\n• Monitor and review user content\n• Remove content that violates these Terms\n• Suspend or terminate accounts for violations\n• Cooperate with law enforcement when necessary',
            ),

            _buildSection(
              title: '9. Intellectual Property',
              content:
                  'All platform content, features, and functionality are owned by us and protected by copyright, trademark, and other intellectual property laws. You may not copy, modify, or distribute our content without permission.',
            ),

            _buildSection(
              title: '10. Disclaimer of Warranties',
              content:
                  'Our services are provided "as is" without warranties of any kind. We do not guarantee that:\n\n• Services will be uninterrupted or error-free\n• Defects will be corrected\n• The platform is free from viruses or harmful components',
            ),

            _buildSection(
              title: '11. Limitation of Liability',
              content:
                  'To the maximum extent permitted by law, we shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of our services.',
            ),

            _buildSection(
              title: '12. Termination',
              content:
                  'We reserve the right to suspend or terminate your account at any time for:\n\n• Violation of these Terms\n• Fraudulent or illegal activity\n• Requests from law enforcement\n• Extended periods of inactivity',
            ),

            _buildSection(
              title: '13. Changes to Terms',
              content:
                  'We may modify these Terms at any time. We will notify you of significant changes via email or in-app notification. Continued use of our services after changes constitutes acceptance of the new Terms.',
            ),

            _buildSection(
              title: '14. Governing Law',
              content:
                  'These Terms shall be governed by and construed in accordance with the laws of the jurisdiction in which our company is registered, without regard to conflict of law principles.',
            ),

            _buildSection(
              title: '15. Contact Information',
              content:
                  'If you have questions about these Terms and Conditions, please contact us at:\n\nEmail: support@livestreamapp.com\nAddress: 123 Stream Street, Digital City, 12345\nPhone: +1 (555) 123-4567',
            ),

            const SizedBox(height: 40),

            // Acceptance Button
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.electricBlue, AppColors.cyan]),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.electricBlue.withOpacity(0.3),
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
