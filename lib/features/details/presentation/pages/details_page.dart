import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../home/domain/entities/home_summary.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, this.summary});

  final HomeSummary? summary;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          // 1. Background Image (Character)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              AppStrings.bgPath,
              fit: BoxFit.contain,
              height: size.height * 0.75,
            ),
          ),

          // 2. UI Overlay
          SafeArea(
            child: Column(
              children: [
                _buildTopBar(context),
                const SizedBox(height: 30),
                _buildGreetingBubble(AppStrings.guideGreeting),
                const Spacer(),
                _buildBottomInputArea(),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(AppStrings.icHeader, width: 36, height: 36),
          _buildGuidePill(),
          SvgPicture.asset(AppStrings.icEdit, width: 36, height: 36), 
        ],
      ),
    );
  }

  Widget _buildGuidePill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1F23).withOpacity(0.9),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.white12, width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(AppStrings.icBulb, width: 16, height: 16),
          const SizedBox(width: 8),
          const Text(
            AppStrings.noorvaGuide,
            style: TextStyle(color: AppColors.white, fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildGreetingBubble(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 50),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.white05),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.white, fontSize: 16, height: 1.4, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildBottomInputArea() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16), // Figma Padding 16
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.white05, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 16),
            child: Text(
              AppStrings.askAnything,
              style: TextStyle(color: AppColors.white38, fontSize: 16),
            ),
          ),
          Row(
            children: [
              SvgPicture.asset(AppStrings.icDocs, width: 40, height: 40),
              const Spacer(),
              SvgPicture.asset(AppStrings.icMic, width: 40, height: 40),
              const SizedBox(width: 4), // Figma Gap 4px
              SvgPicture.asset(AppStrings.icVoice, width: 40, height: 40),
            ],
          ),
        ],
      ),
    );
  }
}
