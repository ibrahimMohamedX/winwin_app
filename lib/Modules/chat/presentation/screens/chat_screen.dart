// import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
// import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
// import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_cubit.dart';
// import 'package:WinWin/core/consts/app_const.dart';
// import 'package:WinWin/core/routes/app_routes.dart';
// import 'package:WinWin/core/routes/navigation_data.dart';
// import 'package:WinWin/core/services/cache/cache_helper.dart';
// import 'package:WinWin/core/services/chat_service.dart';
// import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
// import 'package:WinWin/core/shared/widgets/components/main_appbar.dart';
// import 'package:WinWin/core/themes/app_colors.dart';
// import 'package:WinWin/core/themes/app_responsive.dart';
// import 'package:WinWin/core/themes/app_textstyle.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   final Map<int, SellerEntitiy> _sellersCache = {};

//   @override
//   Widget build(BuildContext context) {
//     final currentUser = CacheHelper.getCachedUserModel();
//     return Scaffold(
//       appBar: const MainAppBar(title: 'Chat'),
//       body: RefreshIndicator(
//         color: AppColors.prim1,
//         onRefresh: () async {
//           await context.read<ChatCubit>().loadUserChats(
//             currentUser.id.toString(),
//           );
//         },
//         child: Padding(
//           padding: AppConsts.padd_marg_small,
//           child: Column(
//             spacing: 10,
//             children: [
//               Container(
//                 height: 40,
//                 color: AppColors.hover1,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text('All Chats', style: AppTextStyles.bodyMedium),
//                     _popupMenu(current_seller: currentUser!),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: StreamBuilder<List<Map<String, dynamic>>>(
//                   stream: ChatService().getUserChatRooms(
//                     currentUser.id.toString(),
//                   ),
//                   builder: (context, asyncSnapshot) {
//                     if (asyncSnapshot.connectionState ==
//                         ConnectionState.waiting) {
//                       return const Center(child: CircularProgressIndicator());
//                     }
//                     final chatRooms = asyncSnapshot.data ?? [];
//                     if (chatRooms.isEmpty) {
//                       return const Center(
//                         child: Text('No Chats', style: AppTextStyles.bodyLarge),
//                       );
//                     }
//                     return ListView.separated(
//                       itemCount: chatRooms.length,
//                       separatorBuilder: (context, index) =>
//                           const SizedBox(height: 10),
//                       itemBuilder: (context, index) {
//                         final room = chatRooms[index];
//                         List participants = room['participants'];
//                         String otherUserId = participants.firstWhere(
//                           (id) => id != currentUser.id.toString(),
//                         );
//                         return FadeINAnimated(
//                           delay_milisec: AppConsts.fadeinDelay + (index * 50),
//                           widget: Dismissible(
//                             key: Key(room['chatRoomId']),
//                             direction: DismissDirection.startToEnd,
//                             background: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: AppConsts.raduis_small,
//                                 color: AppColors.red,
//                               ),
//                               alignment: Alignment.centerLeft,
//                               padding: AppConsts.pagepadding,
//                               child: const Icon(
//                                 Icons.delete,
//                                 color: Colors.white,
//                                 size: 35,
//                               ),
//                             ),
//                             onDismissed: (direction) async {
//                               context.read<ChatCubit>().deleteChatRoom(
//                                 room['chatRoomId'],
//                               );
//                             },
//                             child: _chatItem(
//                               context,
//                               other_id: int.parse(otherUserId),
//                               chat_id: room['chatRoomId'],
//                               last_message: room['lastMessage'] ?? 'chat now',
//                               last_time: room['lastTime'] != null
//                                   ? (room['lastTime'] as Timestamp)
//                                         .toDate()
//                                         .toString()
//                                         .substring(11, 16)
//                                   : "",
//                             ),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _popupMenu({required SellerEntitiy current_seller}) {
//     return PopupMenuButton(
//       icon: const Icon(Icons.more_horiz),
//       shape: RoundedRectangleBorder(borderRadius: AppConsts.raduis_medium),

//       offset: const Offset(0, 50),

//       onSelected: (value) {},

//       itemBuilder: (BuildContext context) => [
//         PopupMenuItem(
//           value: 'profile',
//           child: InkWell(
//             onTap: () {
//               //! delete all chats
//               context.read<ChatCubit>().deleteAllChats(
//                 current_seller.id.toString(),
//               );
//             },
//             child: Row(
//               children: [
//                 Icon(Icons.delete, color: Colors.red[700], size: 20),
//                 const SizedBox(width: 12),
//                 Text(
//                   'Delete All Chats',
//                   style: TextStyle(
//                     color: Colors.red[900],
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         // ممكن تضيف خيارات تانية هنا بنفس الطريقة
//       ],
//     );
//   }

//   Widget _chatItem(
//     BuildContext context, {
//     required int other_id,
//     required String chat_id,
//     required String last_message,
//     required String last_time,
//   }) {
//     if (!_sellersCache.containsKey(other_id)) {
//       context.read<UserCubit>().getSellerById(other_id);

//       return BlocConsumer<UserCubit, UserState>(
//         listener: (context, state) {
//           if (state is UserSuccess && state.user.id == other_id) {
//             _sellersCache[other_id] = state.user;
//           }
//         },
//         builder: (context, state) {
//           if (state is UserLoading) {
//             return _buildChatItemPlaceholder();
//           }

//           final otherSeller = _sellersCache[other_id];
//           if (otherSeller != null) {
//             return _buildChatItemContent(
//               otherSeller: otherSeller,
//               chat_id: chat_id,
//               last_message: last_message,
//               last_time: last_time,
//             );
//           }

//           var fallbackSeller = context.read<UserCubit>().getUserByFirebaseId(
//             id: other_id,
//           );
//           return _buildChatItemContent(
//             otherSeller: fallbackSeller,
//             chat_id: chat_id,
//             last_message: last_message,
//             last_time: last_time,
//           );
//         },
//       );
//     }

//     return _buildChatItemContent(
//       otherSeller: _sellersCache[other_id]!,
//       chat_id: chat_id,
//       last_message: last_message,
//       last_time: last_time,
//     );
//   }

//   Widget _buildChatItemPlaceholder() {
//     return Container(
//       width: Responsive.mobileMaxWidth,
//       padding: AppConsts.padd_marg_small,
//       decoration: BoxDecoration(
//         color: AppColors.white.withValues(alpha:  0.5),
//         borderRadius: AppConsts.raduis_small,
//         border: AppConsts.border_accent,
//       ),
//       child: Row(
//         spacing: 10,
//         children: [
//           const CircleAvatar(
//             radius: 35,
//             backgroundColor: AppColors.prim1,
//             child: CircularProgressIndicator(),
//           ),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               spacing: 5,
//               children: [
//                 Container(
//                   width: 100,
//                   height: 16,
//                   decoration: BoxDecoration(
//                     color: AppColors.gray.withValues(alpha:  0.3),
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                 ),
//                 Container(
//                   width: 150,
//                   height: 14,
//                   decoration: BoxDecoration(
//                     color: AppColors.gray.withValues(alpha:  0.3),
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildChatItemContent({
//     required SellerEntitiy otherSeller,
//     required String chat_id,
//     required String last_message,
//     required String last_time,
//   }) {
//     return InkWell(
//       onTap: () {
//         //! go to message screen
//         pushTo(context, AppRoutes.message, {
//           'other_side_id': otherSeller,
//           'chatRoomId': chat_id,
//         });
//       },
//       child: Container(
//         width: Responsive.mobileMaxWidth,
//         padding: AppConsts.padd_marg_small,
//         decoration: BoxDecoration(
//           color: AppColors.white,
//           borderRadius: AppConsts.raduis_small,
//           border: AppConsts.border_accent,
//         ),
//         child: Row(
//           spacing: 10,
//           children: [
//             //* image
//             Container(
//               decoration: const BoxDecoration(
//                 shape: BoxShape.circle,
//                 boxShadow: AppConsts.blackshadow,
//               ),
//               //* image
//               child: CircleAvatar(
//                 radius: 35,
//                 backgroundColor: AppColors.prim1,
//                 child: CircleAvatar(
//                   backgroundColor:
//                       (otherSeller.image != null &&
//                           otherSeller.image != '' &&
//                           otherSeller.image!.startsWith('https://'))
//                       ? null
//                       : AppColors.white,
//                   radius: 32,
//                   child:
//                       (otherSeller.image != null &&
//                           otherSeller.image != '' &&
//                           otherSeller.image!.startsWith('https://'))
//                       ? ClipRRect(
//                           borderRadius: BorderRadius.circular(32),
//                           child: CachedNetworkImage(
//                             imageUrl: otherSeller.image!,
//                             fit: BoxFit.cover,
//                             width: 65,
//                             height: 65,
//                             placeholder: (context, url) => const Center(
//                               child: CircularProgressIndicator(),
//                             ),
//                             errorWidget: (context, url, error) =>
//                                 const Icon(Icons.error),
//                           ),
//                         )
//                       : Text(
//                           otherSeller.name?[0] ?? '',
//                           style: AppTextStyles.headlineLarge.copyWith(
//                             fontSize: 40,
//                             color: AppColors.accent,
//                           ),
//                         ),
//                 ),
//               ),
//             ),
//             //* name and last message
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               spacing: 5,
//               children: [
//                 Text(
//                   otherSeller.name ?? 'Unknown',
//                   style: AppTextStyles.bodyMedium.copyWith(
//                     color: AppColors.black,
//                   ),
//                 ),
//                 Text(
//                   last_message,
//                   style: AppTextStyles.labelMedium.copyWith(
//                     color: AppColors.half_black,
//                   ),
//                 ),
//               ],
//             ),
//             const Spacer(),
//             //* go to chat screen and time
//             Column(
//               children: [
//                 const Icon(Icons.arrow_forward_ios, color: AppColors.gray),
//                 Text(
//                   last_time,
//                   style: AppTextStyles.labelMedium.copyWith(
//                     color: AppColors.half_black,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_state.dart';
import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_cubit.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/services/chat_service.dart';
import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final Map<int, SellerEntitiy> _sellersCache = {};

  @override
  Widget build(BuildContext context) {
    final currentUser = CacheHelper.getCachedUserModel();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          //* AppBar
          SliverAppBar(
            pinned: true,
            floating: false,
            expandedHeight: 90,
            elevation: 5,
            scrolledUnderElevation: 1,
            shadowColor: Theme.of(
              context,
            ).colorScheme.shadow.withValues(alpha: 0.08),
            backgroundColor: Theme.of(context).colorScheme.surface,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              titlePadding: const EdgeInsets.only(
                bottom: 14,
                left: 48,
                right: 48,
              ),
              title: Text(
                'Messages',
                style: AppTextStyles.headlineLarge.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            actions: [
              if (currentUser != null)
                _ChatPopupMenu(
                  currentSeller: currentUser,
                  onDeleteAll: () {
                    //! deleteAllChats
                    context.read<ChatCubit>().deleteAllChats(
                      currentUser.id.toString(),
                    );
                  },
                ),
              const SizedBox(width: 4),
            ],
          ),
          const SliverToBoxAdapter(child: Divider(color: AppColors.accent)),
          //* ChatList
          SliverFillRemaining(
            child: RefreshIndicator(
              color: AppColors.prim1,
              onRefresh: () async {
                //! refreshChats
                await context.read<ChatCubit>().loadUserChats(
                  currentUser.id.toString(),
                );
              },
              child: StreamBuilder<List<Map<String, dynamic>>>(
                stream: ChatService().getUserChatRooms(
                  currentUser!.id.toString(),
                ),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final chatRooms = snapshot.data ?? [];

                  if (chatRooms.isEmpty) {
                    return const _EmptyChatsView();
                  }

                  return ListView.separated(
                    padding: AppConsts.pagepadding.copyWith(
                      top: 12,
                      bottom: 24,
                    ),
                    physics: const BouncingScrollPhysics(),
                    itemCount: chatRooms.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final room = chatRooms[index];
                      final List participants = room['participants'];
                      final String otherUserId = participants.firstWhere(
                        (id) => id != currentUser.id.toString(),
                      );
                      final String lastTime = room['lastTime'] != null
                          ? (room['lastTime'] as Timestamp)
                                .toDate()
                                .toString()
                                .substring(11, 16)
                          : '';

                      return FadeINAnimated(
                        delay_milisec: AppConsts.fadeinDelay + (index * 50),
                        widget: _DismissibleChatTile(
                          roomId: room['chatRoomId'],
                          otherId: int.parse(otherUserId),
                          chatId: room['chatRoomId'],
                          lastMessage: room['lastMessage'] ?? 'Chat now',
                          lastTime: lastTime,
                          sellersCache: _sellersCache,
                          onCacheUpdate: (id, seller) {
                            setState(() => _sellersCache[id] = seller);
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DismissibleChatTile extends StatelessWidget {
  const _DismissibleChatTile({
    required this.roomId,
    required this.otherId,
    required this.chatId,
    required this.lastMessage,
    required this.lastTime,
    required this.sellersCache,
    required this.onCacheUpdate,
  });

  final String roomId;
  final int otherId;
  final String chatId;
  final String lastMessage;
  final String lastTime;
  final Map<int, SellerEntitiy> sellersCache;
  final void Function(int id, SellerEntitiy seller) onCacheUpdate;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(roomId),
      direction: DismissDirection.startToEnd,
      background: _DismissBackground(),
      confirmDismiss: (_) async {
        return await _showDeleteConfirmation(context);
      },
      onDismissed: (_) {
        //! deleteChatRoom
        context.read<ChatCubit>().deleteChatRoom(roomId);
      },
      child: _ChatItemResolver(
        otherId: otherId,
        chatId: chatId,
        lastMessage: lastMessage,
        lastTime: lastTime,
        sellersCache: sellersCache,
        onCacheUpdate: onCacheUpdate,
      ),
    );
  }

  Future<bool?> _showDeleteConfirmation(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Delete Chat',
          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w700),
        ),
        content: const Text(
          'Are you sure you want to delete this conversation?',
          style: AppTextStyles.bodySmall,
        ),
        actions: [
          TextButton(
            onPressed: () {
              //! cancelDelete
              Navigator.of(ctx).pop(false);
            },
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () {
              //! confirmDelete
              Navigator.of(ctx).pop(true);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

// ─── Dismiss Background ───────────────────────────────────────────────────────

class _DismissBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: AppConsts.raduis_small,
      ),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.only(left: 24),
      child: Icon(
        Icons.delete_sweep_rounded,
        color: Theme.of(context).colorScheme.onErrorContainer,
        size: 28,
      ),
    );
  }
}

// ─── Chat Item Resolver ───────────────────────────────────────────────────────

class _ChatItemResolver extends StatelessWidget {
  const _ChatItemResolver({
    required this.otherId,
    required this.chatId,
    required this.lastMessage,
    required this.lastTime,
    required this.sellersCache,
    required this.onCacheUpdate,
  });

  final int otherId;
  final String chatId;
  final String lastMessage;
  final String lastTime;
  final Map<int, SellerEntitiy> sellersCache;
  final void Function(int, SellerEntitiy) onCacheUpdate;

  @override
  Widget build(BuildContext context) {
    if (sellersCache.containsKey(otherId)) {
      return _ChatItemCard(
        seller: sellersCache[otherId]!,
        chatId: chatId,
        lastMessage: lastMessage,
        lastTime: lastTime,
      );
    }

    context.read<UserCubit>().getSellerById(otherId);

    return BlocConsumer<UserCubit, UserState>(
      listener: (context, state) {
        if (state is UserSuccess && state.user.id == otherId) {
          onCacheUpdate(otherId, state.user);
        }
      },
      builder: (context, state) {
        if (state is UserLoading) {
          return const _ChatItemSkeleton();
        }

        final cached = sellersCache[otherId];
        if (cached != null) {
          return _ChatItemCard(
            seller: cached,
            chatId: chatId,
            lastMessage: lastMessage,
            lastTime: lastTime,
          );
        }

        try {
          final fallback = context.read<UserCubit>().getUserByFirebaseId(
            id: otherId,
          );
          return _ChatItemCard(
            seller: fallback,
            chatId: chatId,
            lastMessage: lastMessage,
            lastTime: lastTime,
          );
        } catch (_) {
          return const _ChatItemSkeleton();
        }
      },
    );
  }
}

class _ChatItemCard extends StatelessWidget {
  const _ChatItemCard({
    required this.seller,
    required this.chatId,
    required this.lastMessage,
    required this.lastTime,
  });

  final SellerEntitiy seller;
  final String chatId;
  final String lastMessage;
  final String lastTime;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      borderOnForeground: true,
      child: InkWell(
        onTap: () {
          //! openMessageScreen
          pushTo(context, AppRoutes.message, {
            'other_side_id': seller,
            'chatRoomId': chatId,
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            border: AppConsts.border_prim_half,
            borderRadius: AppConsts.raduis_small,
            boxShadow: AppConsts.prim1shadow_half,
          ),
          padding: AppConsts.padd_marg_small,
          child: Row(
            children: [
              //* Avatar
              _SellerAvatar(seller: seller),
              const SizedBox(width: 14),
              //* Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            seller.name ?? 'Unknown',
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          lastTime,
                          style: AppTextStyles.labelMedium.copyWith(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      lastMessage,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              //* Chevron
              Icon(
                Icons.chevron_right_rounded,
                color: Theme.of(
                  context,
                ).colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
                size: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SellerAvatar extends StatelessWidget {
  const _SellerAvatar({required this.seller});

  final SellerEntitiy seller;

  bool get _hasValidImage =>
      seller.image != null &&
      seller.image!.isNotEmpty &&
      seller.image!.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 65,
      height: 65,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.prim1.withValues(alpha: 0.7), AppColors.prim1],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.prim1.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipOval(
        child: _hasValidImage
            ? CachedNetworkImage(
                imageUrl: seller.image!,
                fit: BoxFit.cover,
                width: 52,
                height: 52,
                placeholder: (_, __) => _InitialsContent(name: seller.name),
                errorWidget: (_, __, ___) =>
                    _InitialsContent(name: seller.name),
              )
            : _InitialsContent(name: seller.name),
      ),
    );
  }
}

class _InitialsContent extends StatelessWidget {
  const _InitialsContent({this.name});
  final String? name;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        name?.isNotEmpty == true ? name![0].toUpperCase() : '?',
        style: AppTextStyles.headlineLarge.copyWith(
          color: AppColors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ─── Skeleton ─────────────────────────────────────────────────────────────────

class _ChatItemSkeleton extends StatelessWidget {
  const _ChatItemSkeleton();

  @override
  Widget build(BuildContext context) {
    final shimmer = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.06);
    return Container(
      padding: AppConsts.padd_marg_small,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: AppConsts.raduis_small,
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: shimmer, shape: BoxShape.circle),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 14,
                  width: 110,
                  decoration: BoxDecoration(
                    color: shimmer,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 12,
                  width: 180,
                  decoration: BoxDecoration(
                    color: shimmer,
                    borderRadius: BorderRadius.circular(6),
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

// ─── Popup Menu ───────────────────────────────────────────────────────────────

class _ChatPopupMenu extends StatelessWidget {
  const _ChatPopupMenu({
    required this.currentSeller,
    required this.onDeleteAll,
  });

  final SellerEntitiy currentSeller;
  final VoidCallback onDeleteAll;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(
        Icons.more_vert_rounded,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      offset: const Offset(0, 48),
      onSelected: (value) {
        if (value == 'delete_all') {
          //! deleteAllChats
          onDeleteAll();
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem<String>(
          value: 'delete_all',
          child: Row(
            children: [
              Icon(
                Icons.delete_sweep_rounded,
                color: Theme.of(context).colorScheme.error,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                'Delete All Chats',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _EmptyChatsView extends StatelessWidget {
  const _EmptyChatsView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              size: 38,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'No conversations yet',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Start chatting with a seller',
            style: AppTextStyles.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
