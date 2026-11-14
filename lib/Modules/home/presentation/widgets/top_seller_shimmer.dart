import 'package:WinWin/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

const _kPrimary = AppColors.accent;
const _kCardBg = Color(0xFFFFFFFF);

class TopSellersShimmer extends StatelessWidget {
  const TopSellersShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ShimmerHeader(),
        const SizedBox(height: 12),
        SizedBox(
          height: 215,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 10,
            itemBuilder: (context, index) {
              final rank = index + 1;
              return _ShimmerSellerCard(rank: rank);
            },
          ),
        ),
      ],
    );
  }
}

class _ShimmerHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: _kPrimary.withValues(alpha: 0.5),
      highlightColor: _kPrimary.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 18,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 6),
                  Container(width: 180, height: 12, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShimmerSellerCard extends StatelessWidget {
  final int rank;

  const _ShimmerSellerCard({required this.rank});

  Color _rankColor(int rank) {
    switch (rank) {
      case 1:
        return const Color(0xFFFFD700);
      case 2:
        return const Color(0xFFB0BEC5);
      case 3:
        return const Color(0xFFCD7F32);
      default:
        return _kPrimary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final rc = _rankColor(rank);

    return Container(
      width: 128,
      margin: const EdgeInsets.only(right: 12, bottom: 6, top: 4),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
        border: rank <= 3
            ? Border.all(color: rc.withValues(alpha: 0.35), width: 1.5)
            : Border.all(color: Colors.grey.withValues(alpha: 0.10), width: 1),
      ),
      child: Shimmer.fromColors(
        baseColor: _kPrimary.withValues(alpha: 0.5),
        highlightColor: _kPrimary.withValues(alpha: 0.1),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 35,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Row(
                        children: [
                          Container(width: 16, height: 16, color: Colors.white),
                          const SizedBox(width: 4),
                          Container(width: 16, height: 16, color: Colors.white),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 70,
                    height: 70,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(width: 80, height: 12, color: Colors.white),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 14, height: 14, color: Colors.white),
                      const SizedBox(width: 3),
                      Container(width: 25, height: 12, color: Colors.white),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    width: double.infinity,
                    height: 28,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
