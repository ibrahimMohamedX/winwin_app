import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────
//  COLORS  (mirrors AppColors.prim1 = #27BAD4)
// ─────────────────────────────────────────
const _kPrimary = Color(0xFF27BAD4);
const _kCardBg = Color(0xFFFFFFFF);

// ─────────────────────────────────────────
//  RANK COLORS  (gold / silver / bronze + default)
// ─────────────────────────────────────────
Color _rankColor(int rank) {
  switch (rank) {
    case 1:
      return const Color(0xFFFFD700); // gold
    case 2:
      return const Color(0xFFB0BEC5); // silver
    case 3:
      return const Color(0xFFCD7F32); // bronze
    default:
      return _kPrimary;
  }
}

// ─────────────────────────────────────────
//  MAIN WIDGET
// ─────────────────────────────────────────
class TopSellersWidget extends StatelessWidget {
  /// Pass real seller list from your Cubit / BLoC
  final List<SellerEntitiy> sellers;

  /// Called when "VIEW" is tapped on a card
  final void Function(SellerEntitiy seller)? onViewSeller;

  const TopSellersWidget({
    super.key,
    this.sellers = const [],
    this.onViewSeller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Header(),
        const SizedBox(height: 12),
        SizedBox(
          height: 215,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 10,
            itemBuilder: (context, index) {
              final seller = sellers[index];
              final rank = index + 1;

              return _SellerCard(
                seller: seller,
                rank: rank,
                onView: () => onViewSeller?.call(seller),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
//  SECTION HEADER
// ─────────────────────────────────────────
class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Icon badge
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF27BAD4), Color(0xFF1A95AA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: _kPrimary.withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.workspace_premium_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),

          // Title + subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Top 10 Sellers',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A2E),
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Real-time ranking based on trust, sales & activity',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: Colors.black.withValues(alpha: 0.45),
                    height: 1.3,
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

// ─────────────────────────────────────────
//  SELLER CARD
// ─────────────────────────────────────────
class _SellerCard extends StatelessWidget {
  final SellerEntitiy seller;
  final int rank;
  final VoidCallback? onView;

  const _SellerCard({required this.seller, required this.rank, this.onView});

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
          if (rank <= 3)
            BoxShadow(
              color: rc.withValues(alpha: 0.18),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
        ],
        border: rank <= 3
            ? Border.all(color: rc.withValues(alpha: 0.35), width: 1.5)
            : Border.all(color: Colors.grey.withValues(alpha: 0.10), width: 1),
      ),
      child: Stack(
        children: [
          // ── Rank number (background watermark) ──────────
          Positioned(
            left: -6,
            top: -4,
            child: Text(
              '$rank',
              style: TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.w900,
                color: rc.withValues(alpha: 0.10),
                height: 1,
              ),
            ),
          ),

          // ── Main content ─────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Rank badge + Avatar row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Rank pill
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: rc.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '#$rank',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: rc,
                        ),
                      ),
                    ),

                    // Badges
                    // const Row(
                    //   children: [
                    //     Text('🚀', style: TextStyle(fontSize: 13)),
                    //     Text('🌱', style: TextStyle(fontSize: 13)),
                    //   ],
                    // ),
                  ],
                ),
                const SizedBox(height: 8),

                // Avatar
                _Avatar(seller: seller, rankColor: rc),
                const SizedBox(height: 8),

                // Name
                Text(
                  seller.name ?? 'WinWin',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 4),

                // Star + rating
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFC107),
                      size: 14,
                    ),
                    SizedBox(width: 3),
                    Text(
                      '4.8',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),
                const Spacer(),

                // VIEW button
                GestureDetector(
                  onTap: onView,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF27BAD4), Color(0xFF1A95AA)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: _kPrimary.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Text(
                      'VIEW',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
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

// ─────────────────────────────────────────
//  AVATAR  (network image OR initials)
// ─────────────────────────────────────────
class _Avatar extends StatelessWidget {
  final SellerEntitiy seller;
  final Color rankColor;

  const _Avatar({required this.seller, required this.rankColor});

  @override
  Widget build(BuildContext context) {
    const double size = 70;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: rankColor.withValues(alpha: 0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: rankColor.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipOval(
        child: seller.image != null
            ? Image.network(
                seller.image!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _InitialsAvatar(seller: seller),
              )
            : _InitialsAvatar(seller: seller),
      ),
    );
  }
}

class _InitialsAvatar extends StatelessWidget {
  final SellerEntitiy seller;
  const _InitialsAvatar({required this.seller});

  /// Deterministic gradient index from seller id
  static const List<List<Color>> _gradients = [
    [Color(0xFF27BAD4), Color(0xFF1A95AA)],
    [Color(0xFFFF6B6B), Color(0xFFEE5A24)],
    [Color(0xFF6C5CE7), Color(0xFF5441D6)],
    [Color(0xFF00B894), Color(0xFF00967A)],
    [Color(0xFFFF9F43), Color(0xFFEE8130)],
    [Color(0xFFFF4757), Color(0xFFE84393)],
  ];

  @override
  Widget build(BuildContext context) {
    final idx = seller.id.hashCode.abs() % _gradients.length;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _gradients[idx],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        seller.name?[0].toUpperCase() ?? 'W',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
