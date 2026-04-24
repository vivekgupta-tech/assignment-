import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/navigation/app_route_names.dart';
import '../controllers/home_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.controller});

  final HomeController controller;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller.load();
    });
  }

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
                _buildTopBar(),
                const SizedBox(height: 30),
                _buildGreetingBubble(AppStrings.homeGreeting),
                const Spacer(),
                _buildPriorityCard(),
                const SizedBox(height: 16),
                _buildBottomInputArea(),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(AppStrings.icHeader, width: 36, height: 36),
          _buildGuidePill(),
          SvgPicture.asset(AppStrings.icBell, width: 36, height: 36), 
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

  Widget _buildPriorityCard() {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(AppRouteNames.details);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface.withOpacity(0.85),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.white08),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Text(
                AppStrings.priorityConversation,
                style: TextStyle(color: AppColors.white70, fontSize: 11, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text(
                    AppStrings.marathonPlan,
                    style: TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
                SvgPicture.asset(AppStrings.icArrow, width: 20, height: 20),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              AppStrings.marathonDescription,
              style: TextStyle(color: AppColors.white54, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 2.5),
                width: index == 0 ? 14 : 5,
                height: 5,
                decoration: BoxDecoration(
                  color: index == 0 ? AppColors.white : AppColors.white24,
                  borderRadius: BorderRadius.circular(3),
                ),
              )),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildBottomInputArea() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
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
              const SizedBox(width: 8),
              _buildGuideSelector(),
              const Spacer(),
              SvgPicture.asset(AppStrings.icMic, width: 40, height: 40),
              const SizedBox(width: 4),
              SvgPicture.asset(AppStrings.icVoice, width: 40, height: 40),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGuideSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1F23),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.white12, width: 0.5),
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppStrings.icBulb, width: 18, height: 18),
          const SizedBox(width: 6),
          const Text(AppStrings.guide, style: TextStyle(color: AppColors.white, fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(width: 6),
          SvgPicture.asset(AppStrings.icDropdown, width: 12, height: 12),
        ],
      ),
    );
  }
}
