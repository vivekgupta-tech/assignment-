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
                // Top Bar
                _buildTopBar(context),
                
                const SizedBox(height: 30),

                // Guide Message Bubble
                _buildGreetingBubble(AppStrings.guideGreeting),

                const Spacer(),

                // Bottom Input Area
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
          _buildRoundedIcon(AppStrings.icHeader),
          _buildGuidePill(),
          _buildRoundedIcon(AppStrings.icEdit), 
        ],
      ),
    );
  }

  Widget _buildRoundedIcon(String svgPath) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.9),
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Center(
        child: SvgPicture.asset(
          svgPath,
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
        ),
      ),
    );
  }

  Widget _buildGuidePill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.9),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            AppStrings.icBulb,
            width: 16,
            height: 16,
            colorFilter: ColorFilter.mode(AppColors.white.withOpacity(0.7), BlendMode.srcIn),
          ),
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
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.white05),
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 8, bottom: 12),
              child: Text(
                AppStrings.askAnything,
                style: TextStyle(color: AppColors.white38, fontSize: 16),
              ),
            ),
          ),
          Row(
            children: [
              _buildInputIcon(AppStrings.icDocs),
              const Spacer(),
              _buildInputIcon(AppStrings.icMic),
              const SizedBox(width: 8),
              _buildInputIcon(AppStrings.icVoice),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputIcon(String svgPath) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.white06,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: SvgPicture.asset(
          svgPath,
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
        ),
      ),
    );
  }
}
