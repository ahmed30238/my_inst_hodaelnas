import 'dart:math';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../controller/lecture/flash_card_cubit/flash_card_cubit.dart';
import '../../../../../controller/lecture/flash_card_cubit/flash_card_state.dart';

class FlipCardWidget extends StatelessWidget {
  const FlipCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FlashcardCubit, FlashcardState>(
      builder: (context, state) {
        final cubit = BlocProvider.of<FlashcardCubit>(context);
        if (state is FlashcardEmpty) {
          return _buildEmptyState();
        }
        if (state is FlashcardInitial || state is FlashcardLoading) {
          return _buildLoadingState();
        }
        if (state is FlashcardError) {
          return _buildErrorState(state.message);
        }
        if (state is FlashcardLoaded) {
          return _buildCardsContent(state, cubit);
        }
        return _buildEmptyState();
      },
    );
  }

  Widget _buildLoadingState() => const Center(
        child: CircularProgressIndicator(),
      );

  Widget _buildEmptyState() => const Center(
        child: Text(
          'لا توجد بطاقات متاحة',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      );

  Widget _buildErrorState(String message) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.red),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(fontSize: 16)),
          ],
        ),
      );

  Widget _buildCardsContent(FlashcardLoaded state, FlashcardCubit cubit) => Stack(
        children: [
          _BlobDecor(
            size: 220.r,
            color: MainColors.primary.withValues(alpha: 0.07),
          ),
          Positioned(
            bottom: 120.h,
            right: -60.w,
            child: _BlobDecor(
              size: 260.r,
              color: MainColors.primary.withValues(alpha: 0.05),
            ),
          ),
          Column(
            children: [
              Expanded(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: FlipCard(
                      key: ValueKey(state.currentIndex),
                      question: state.currentQuestion,
                      answer: state.currentAnswer,
                    ),
                  ),
                ),
              ),
              _buildProgressSection(state),
              _buildNavigationButtons(state, cubit),
            ],
          ),
        ],
      );

  Widget _buildProgressSection(FlashcardLoaded state) => Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Text(
              'الكارت ${state.currentIndex + 1} من ${state.totalCards}',
              style: MainTextStyle.boldTextStyle(
                fontSize: 13,
                color: MainColors.primary,
              ),
            ),
          ),
          12.ph,
          SizedBox(
            width: 160.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: LinearProgressIndicator(
                value: state.totalCards == 0
                    ? 0
                    : (state.currentIndex + 1) / state.totalCards,
                minHeight: 6.h,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(MainColors.primary),
              ),
            ),
          ),
          32.ph,
        ],
      );

  Widget _buildNavigationButtons(FlashcardLoaded state, FlashcardCubit cubit) {
    final canGoPrev = state.canGoPrevious;
    final canGoNext = state.canGoNext;
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        border: Border(
          top: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 28.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavButton(
            label: 'السابق',
            icon: Icons.arrow_back,
            iconOnRight: false,
            enabled: canGoPrev,
            filled: false,
            onTap: canGoPrev ? cubit.previousCard : null,
          ),
          _NavButton(
            label: 'التالي',
            icon: Icons.arrow_forward,
            iconOnRight: true,
            enabled: canGoNext,
            filled: true,
            onTap: canGoNext ? cubit.nextCard : null,
          ),
        ],
      ),
    );
  }
}

class FlipCard extends StatefulWidget {
  final String question;
  final String answer;

  const FlipCard({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  bool _showQuestion = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (_controller.isAnimating) return;
    if (_showQuestion) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() => _showQuestion = !_showQuestion);
  }

  @override
  Widget build(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width - 48.w;
    final cardHeight = cardWidth * (4 / 3);

    return GestureDetector(
      onTap: _flipCard,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, _) {
          final angle = _animation.value * pi;
          final isFront = angle < pi / 2;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: isFront
                ? _CardFace(
                    width: cardWidth,
                    height: cardHeight,
                    text: widget.question,
                    isQuestion: true,
                  )
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(pi),
                    child: _CardFace(
                      width: cardWidth,
                      height: cardHeight,
                      text: widget.answer,
                      isQuestion: false,
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class _CardFace extends StatelessWidget {
  const _CardFace({
    required this.width,
    required this.height,
    required this.text,
    required this.isQuestion,
  });

  final double width;
  final double height;
  final String text;
  final bool isQuestion;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF4a6700), Color(0xFF84a63d)],
        ),
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4a6700).withValues(alpha: 0.20),
            blurRadius: 40,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: -20.h,
            right: -20.w,
            child: Container(
              width: 100.r,
              height: 100.r,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 36.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isQuestion ? Icons.quiz_rounded : Icons.check_circle_rounded,
                    color: Colors.white,
                    size: 40.r,
                  ),
                ),
                Column(
                  children: [
                    Text(
                      text,
                      textAlign: TextAlign.center,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 26,
                        color: Colors.white,
                      ),
                    ),
                    12.ph,
                    Text(
                      isQuestion ? 'السؤال' : 'الإجابة',
                      style: MainTextStyle.regularTextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.touch_app_rounded,
                        color: Colors.white,
                        size: 16.r,
                      ),
                      6.pw,
                      Text(
                        'اضغط للقلب',
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.icon,
    required this.iconOnRight,
    required this.enabled,
    required this.filled,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final bool iconOnRight;
  final bool enabled;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: enabled ? 1.0 : 0.45,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
          decoration: BoxDecoration(
            gradient: filled
                ? const LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF4a6700), Color(0xFF84a63d)],
                  )
                : null,
            color: filled ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(30.r),
            border: filled
                ? null
                : Border.all(color: const Color(0xFFC5C9B4), width: 2),
            boxShadow: filled && enabled
                ? [
                    BoxShadow(
                      color: const Color(0xFF4a6700).withValues(alpha: 0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!iconOnRight) ...[
                Icon(icon, size: 18.r, color: _iconColor),
                8.pw,
              ],
              Text(label, style: _labelStyle),
              if (iconOnRight) ...[
                8.pw,
                Icon(icon, size: 18.r, color: _iconColor),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color get _iconColor => filled
      ? Colors.white
      : enabled
          ? const Color(0xFF757968)
          : Colors.grey.shade400;

  TextStyle get _labelStyle => MainTextStyle.boldTextStyle(
        fontSize: 14,
        color: _iconColor,
      );
}

class _BlobDecor extends StatelessWidget {
  const _BlobDecor({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}