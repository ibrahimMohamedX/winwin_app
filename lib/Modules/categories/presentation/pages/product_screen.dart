import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_feature_entitie.dart';
import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_cubit.dart';
import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_state.dart';
import 'package:WinWin/Modules/main/presentation/cubit/saved/saved_cubit.dart';
import 'package:WinWin/core/consts/app_assets.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart' as intl;
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, required this.product});

  final ProductEntite product;

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late final PageController _pageController;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  //* External application launcher for social links
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      bottomNavigationBar: _buildActionDock(),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          //* Immersive media gallery
          _buildSliverAppBar(),

          //* Core product details and description
          SliverToBoxAdapter(child: _buildProductMainInfo()),

          //* Seller identification and reputation card
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
            sliver: SliverToBoxAdapter(
              child: _buildSellerCard(auther: widget.product.auther),
            ),
          ),

          //* Technical specifications grid section
          if (widget.product.features != null &&
              widget.product.features!.isNotEmpty) ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
              sliver: SliverToBoxAdapter(
                child: _sectionTitle(title: 'Technical Specifications'),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 2.4,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildFeatureItem(
                    feature: widget.product.features![index],
                  ),
                  childCount: widget.product.features!.length,
                ),
              ),
            ),
          ],

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }

  //* Flexible dynamic header with parallax support
  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: MediaQuery.of(context).size.height * 0.48,
      pinned: true,
      stretch: true,
      elevation: 0,
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.white,
      leading: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: Colors.black.withValues(alpha: 0.05),
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: AppColors.black,
                  size: 18,
                ),
                onPressed: () {
                  //! Back
                  pop(context);
                },
              ),
            ),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleAvatar(
            backgroundColor: Colors.white.withValues(alpha: 0.9),
            child: const Icon(
              Icons.share_outlined,
              color: AppColors.black,
              size: 20,
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              controller: _pageController,
              onPageChanged: (index) =>
                  setState(() => _currentImageIndex = index),
              itemCount: widget.product.images.length,
              itemBuilder: (context, index) {
                final img = widget.product.images[index];
                return Hero(
                  tag: widget.product.id,
                  child: img.startsWith('http')
                      ? CachedNetworkImage(
                          imageUrl: img,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.hover1,
                            child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.broken_image),
                        )
                      : Image.asset(AppAssets.Pshoes1, fit: BoxFit.cover),
                );
              },
            ),
            //* Modern slim progress indicator
            if (widget.product.images.length > 1)
              Positioned(
                bottom: 24,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    widget.product.images.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInCirc,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: 4,
                      width: _currentImageIndex == index ? 28 : 8,
                      decoration: BoxDecoration(
                        color: _currentImageIndex == index
                            ? AppColors.prim1
                            : AppColors.white.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          if (_currentImageIndex == index)
                            BoxShadow(
                              color: AppColors.prim1.withValues(alpha: 0.3),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            //* Bottom curve overlay for visual smoothness
            Positioned(
              bottom: -1,
              left: 0,
              right: 0,
              child: Container(
                height: 24,
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //* Primary product informational layout
  Widget _buildProductMainInfo() {
    bool isRTL = intl.Bidi.detectRtlDirectionality(widget.product.title);
    return Container(
      width: double.infinity,
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.prim1.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  widget.product.category.toUpperCase(),
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.prim1,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    size: 14,
                    color: AppColors.gray,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    widget.product.date ?? '',
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            widget.product.title,
            style: AppTextStyles.headlineMedium.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.black,
              height: 1.3,
            ),
            textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${widget.product.price}',
                style: AppTextStyles.headlineLarge.copyWith(
                  color: AppColors.prim1,
                  fontWeight: FontWeight.w900,
                  fontSize: 28,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  'EGP',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.prim1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.hover2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.verified_outlined,
                      size: 16,
                      color: AppColors.dark_blue,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      widget.product.condition,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.dark_blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            'Product Description',
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.product.description ?? '',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.black.withValues(alpha: 0.6),
              height: 1.6,
              letterSpacing: 0.2,
            ),
            textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
          ),
        ],
      ),
    );
  }

  //* Collaborative seller profile component
  Widget _buildSellerCard({required SellerEntitiy? auther}) {
    if (auther == null) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.prim1.withValues(alpha: 0.2),
                width: 2,
              ),
            ),
            child: CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.hover2,
              backgroundImage:
                  (auther.image != null && auther.image!.isNotEmpty)
                  ? CachedNetworkImageProvider(auther.image!)
                  : null,
              child: (auther.image == null || auther.image!.isEmpty)
                  ? Text(
                      auther.name?[0] ?? 'U',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  auther.name ?? 'Verified Seller',
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 18,
                      color: Color(0xFFFFB800),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '4.9',
                      style: AppTextStyles.labelMedium.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(142 Reviews)',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              //! Go to Profile
              pushTo(context, AppRoutes.profile, auther);
            },
            icon: const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: AppColors.gray,
            ),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.hover1,
              padding: const EdgeInsets.all(12),
            ),
          ),
        ],
      ),
    );
  }

  //* Specification detail item
  Widget _buildFeatureItem({required ProductFeatureEntitie feature}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.hover2.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            feature.key,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.gray,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            feature.value,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.black,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  //* Elevated floating action hub
  Widget _buildActionDock() {
    final currentSeller = CacheHelper.getCachedUserModel();
    final isSaved = context.watch<SavedCubit>().isProductSaved(widget.product);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 30,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: Row(
        children: [
          //* Wishlist toggle interaction
          GestureDetector(
            onTap: () {
              //! Toggle Save
              if (!isSaved) {
                context.read<SavedCubit>().addProduct(widget.product);
              } else {
                context.read<SavedCubit>().removeProduct(widget.product);
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: isSaved
                    ? AppColors.red.withValues(alpha: 0.1)
                    : AppColors.hover1,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                isSaved
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: isSaved ? AppColors.red : AppColors.dark_blue,
              ),
            ),
          ),
          const SizedBox(width: 12),
          //* Communication gateway
          Expanded(
            child: BlocConsumer<ChatCubit, ChatState>(
              listener: (context, state) {
                if (state is ChatRoomOpened &&
                    widget.product.auther?.id != null) {
                  pushTo(context, AppRoutes.message, {
                    'other_side_id': widget.product.auther!,
                    'chatRoomId': state.roomId,
                  });
                }
              },
              builder: (context, state) {
                final isLoading = state is ChatLoading;
                return ElevatedButton(
                  onPressed: () async {
                    //! Open Chat
                    if (widget.product.auther?.id != null &&
                        currentSeller?.id != null) {
                      await context.read<ChatCubit>().openChat(
                        currentSeller!.id.toString(),
                        widget.product.auther!.id.toString(),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.dark_blue,
                    foregroundColor: AppColors.white,
                    minimumSize: const Size(0, 56),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          'Message Seller',
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          //* Direct WhatsApp redirection
          IconButton(
            onPressed: () {
              //! Open WhatsApp
              if (widget.product.auther?.whatsappNumber != null) {
                _launchUrl(
                  'https://wa.me/${widget.product.auther?.whatsappNumber}',
                );
              }
            },
            style: IconButton.styleFrom(
              fixedSize: const Size(56, 56),
              backgroundColor: const Color(0xFF25D366),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            icon: SvgPicture.asset(
              AppIcons.Swhatsapp,
              colorFilter: const ColorFilter.mode(
                AppColors.white,
                BlendMode.srcIn,
              ),
              width: 26,
            ),
          ),
        ],
      ),
    );
  }

  //* Branded section header
  Widget _sectionTitle({required String title}) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: AppColors.prim1,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}
