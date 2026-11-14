// import 'dart:developer';

// import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
// import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
// import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_cubit.dart';
// import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_state.dart';
// import 'package:WinWin/core/consts/app_const.dart';
// import 'package:WinWin/core/routes/app_routes.dart';
// import 'package:WinWin/core/routes/navigation_data.dart';
// import 'package:WinWin/core/services/cache/cache_helper.dart';
// import 'package:WinWin/core/shared/widgets/components/main_appbar.dart';
// import 'package:WinWin/core/shared/widgets/components/main_textfiled.dart';
// import 'package:WinWin/core/themes/app_colors.dart';
// import 'package:WinWin/core/themes/app_textstyle.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';

// class MessageScreen extends StatefulWidget {
//   const MessageScreen({
//     super.key,
//     required this.other_side_id,
//     required this.chat_room_id,
//   });

//   final int other_side_id;
//   final String chat_room_id;

//   @override
//   State<MessageScreen> createState() => _MessageScreenState();
// }

// class _MessageScreenState extends State<MessageScreen> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<ChatCubit>().loadMessages(widget.chat_room_id);
//     // context.read<UserCubit>().getSellerById(widget.other_side_id);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final TextEditingController messageController = TextEditingController();

//     final otherSeller = context.read<UserCubit>().getUserByFirebaseId(
//       id: widget.other_side_id,
//     );
//     @override
//     void dispose() {
//       messageController.dispose();
//       super.dispose();
//     }

//     log(widget.other_side_id.toString());

//     return Scaffold(
//       appBar: MainAppBar(
//         leftwidget: Row(
//           spacing: 10,
//           children: [
//             InkWell(
//               onTap: () {
//                 //! back
//                 pop(context);
//               },
//               child: const Icon(Icons.arrow_back, size: 30),
//             ),
//             //* image
//             CircleAvatar(
//               radius: 30,
//               backgroundColor: AppColors.prim1,
//               child: CircleAvatar(
//                 backgroundColor:
//                     (otherSeller.image != null &&
//                         otherSeller.image != '' &&
//                         otherSeller.image!.startsWith('https://'))
//                     ? null
//                     : AppColors.white,
//                 radius: 28,
//                 child:
//                     (otherSeller.image != null &&
//                         otherSeller.image != '' &&
//                         otherSeller.image!.startsWith('https://'))
//                     ? ClipRRect(
//                         borderRadius: BorderRadius.circular(32),
//                         child: CachedNetworkImage(
//                           imageUrl: otherSeller.image!,
//                           fit: BoxFit.cover,
//                           width: 64,
//                           height: 64,
//                           placeholder: (context, url) =>
//                               const Center(child: CircularProgressIndicator()),
//                           errorWidget: (context, url, error) =>
//                               const Icon(Icons.error),
//                         ),
//                       )
//                     : Text(
//                         otherSeller.name?[0] ?? '',
//                         style: AppTextStyles.headlineLarge.copyWith(
//                           fontSize: 40,
//                           color: AppColors.accent,
//                         ),
//                       ),
//               ),
//             ),
//             //* name
//             Text(
//               otherSeller.name ?? '',
//               style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black),
//             ),
//             // Spacer(),
//             // Icon(Icons.arrow_forward_ios, color: AppColors.gray),
//           ],
//         ),
//         //! open minu
//         rightwidget: _popupMenu(other_seller: otherSeller),
//       ),
//       body: Column(
//         children: [
//           //* message
//           // Expanded(
//           //   child: Padding(
//           //     padding: AppConsts.padd_marg,
//           //     child: Column(
//           //       spacing: 10,
//           //       mainAxisAlignment: MainAxisAlignment.end,
//           //       children: [_rihgtMessage(), _leftMessage()],
//           //     ),
//           //   ),
//           // ),
//           Expanded(
//             child: Padding(
//               padding: AppConsts.padd_marg,
//               child: BlocBuilder<ChatCubit, ChatState>(
//                 builder: (context, state) {
//                   if (state is ChatLoading) {
//                     return const Center(child: CircularProgressIndicator());
//                   }

//                   if (state is MessagesLoaded) {
//                     return ListView.separated(
//                       separatorBuilder: (context, index) =>
//                           const SizedBox(height: 10),
//                       shrinkWrap: true,
//                       reverse: true,
//                       itemCount: state.messages.length,
//                       itemBuilder: (context, index) {
//                         final msg = state.messages[index];
//                         if (msg['senderId'] ==
//                             CacheHelper.getCachedUserModel()?.id.toString()) {
//                           return _leftMessage(
//                             message: msg['message'],
//                             date: DateFormat(
//                               'hh:mm a',
//                             ).format(DateTime.parse(msg['date'])),
//                           );
//                         } else {
//                           return _rihgtMessage(
//                             message: msg['message'],
//                             date: msg['date'],
//                           );
//                         }
//                       },
//                     );
//                   }
//                   if (state is ChatError) {
//                     return Center(child: Text(state.message));
//                   }

//                   return Container();
//                 },
//               ),
//             ),
//           ),
//           //* send message
//           _sendMessage(messageController),
//         ],
//       ),
//     );
//   }

//   Align _leftMessage({required String message, required String date}) {
//     return Align(
//       alignment: AlignmentGeometry.centerLeft,
//       child: Container(
//         padding: AppConsts.padd_marg,
//         decoration: const BoxDecoration(
//           color: AppColors.hover2,
//           borderRadius: BorderRadius.only(
//             topRight: Radius.circular(15),
//             bottomLeft: Radius.circular(15),
//             bottomRight: Radius.circular(15),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             //* message
//             Text(
//               message,
//               style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black),
//             ),
//             //* date
//             Text(
//               // '07:03 AM',
//               date,
//               style: AppTextStyles.bodySmall.copyWith(color: AppColors.black),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Align _rihgtMessage({required String message, required String date}) {
//     return Align(
//       alignment: AlignmentGeometry.centerRight,
//       child: Container(
//         padding: AppConsts.padd_marg,
//         decoration: const BoxDecoration(
//           color: AppColors.blue,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(15),
//             bottomLeft: Radius.circular(15),
//             bottomRight: Radius.circular(15),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             //* message
//             Text(
//               message,
//               style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white),
//             ),
//             //* date
//             Text(
//               // '07:03 AM',
//               date,
//               style: AppTextStyles.bodySmall.copyWith(color: AppColors.white),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Container _sendMessage(TextEditingController messageController) {
//     final currenUser = CacheHelper.getCachedUserModel();
//     return Container(
//       height: 70,
//       padding: AppConsts.padd_marg_small,
//       decoration: const BoxDecoration(
//         color: AppColors.white,
//         border: Border(top: BorderSide(color: AppColors.gray)),
//       ),
//       child: Row(
//         spacing: 10,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Flexible(
//             flex: 8,
//             child: MainTextField(
//               controller: messageController,
//               hintText: 'Type a message',
//               isRequired: false,
//             ),
//           ),
//           Flexible(
//             flex: 1,
//             child: InkWell(
//               onTap: () {
//                 //! send message
//                 if (messageController.text.isNotEmpty) {
//                   context.read<ChatCubit>().sendMessage(
//                     widget.chat_room_id,
//                     currenUser?.id.toString() ?? '',
//                     messageController.text,
//                   );
//                   messageController.clear();
//                 }
//               },
//               child: const Icon(
//                 Icons.send,
//                 color: AppColors.dark_blue,
//                 size: 35,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _popupMenu({required SellerEntitiy other_seller}) {
//     return PopupMenuButton(
//       icon: const Icon(Icons.more_vert),
//       shape: RoundedRectangleBorder(borderRadius: AppConsts.raduis_medium),

//       offset: const Offset(0, 50),

//       onSelected: (value) {},

//       itemBuilder: (BuildContext context) => [
//         PopupMenuItem(
//           value: 'profile',
//           child: InkWell(
//             onTap: () {
//               //! go to profile screen
//               pushTo(context, AppRoutes.profile, other_seller);
//             },
//             child: Row(
//               children: [
//                 Icon(
//                   Icons.person_outline,
//                   color: Colors.blueGrey[700],
//                   size: 20,
//                 ),
//                 const SizedBox(width: 12),
//                 Text(
//                   'View Profile',
//                   style: TextStyle(
//                     color: Colors.blueGrey[900],
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'dart:developer';
import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_cubit.dart';
import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_state.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({
    super.key,
    required this.other_side_id,
    required this.chat_room_id,
  });

  final SellerEntitiy other_side_id;
  final String chat_room_id;

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen>
    with TickerProviderStateMixin {
  late final TextEditingController _messageController;
  late final ScrollController _scrollController;
  late final FocusNode _messageFocusNode;
  late final AnimationController _sendButtonController;
  late final Animation<double> _sendButtonScale;
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController()..addListener(_onTyping);
    _scrollController = ScrollController();
    _messageFocusNode = FocusNode();
    _sendButtonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _sendButtonScale = CurvedAnimation(
      parent: _sendButtonController,
      curve: Curves.easeOutBack,
    );
    context.read<ChatCubit>().loadMessages(widget.chat_room_id);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _messageFocusNode.dispose();
    _sendButtonController.dispose();
    super.dispose();
  }

  void _onTyping() {
    final isTyping = _messageController.text.isNotEmpty;
    if (isTyping != _isTyping) {
      setState(() => _isTyping = isTyping);
      isTyping
          ? _sendButtonController.forward()
          : _sendButtonController.reverse();
    }
  }

  void _sendMessage() {
    final currentUser = CacheHelper.getCachedUserModel();
    final message = _messageController.text.trim();
    if (message.isEmpty) return;

    context.read<ChatCubit>().sendMessage(
      widget.chat_room_id,
      currentUser?.id.toString() ?? '',
      message,
    );

    _messageController.clear();
    setState(() => _isTyping = false);
  }

  @override
  Widget build(BuildContext context) {
    // final otherSeller = context.read<UserCubit>().getUserByFirebaseId(
    //   id: widget.other_side_id,
    // );
    final otherSeller = widget.other_side_id;
    log(widget.other_side_id.toString());

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          //* AppBar
          _ChatAppBar(
            otherSeller: otherSeller,
            otherId: widget.other_side_id.id!,
          ),
          //* MessageList
          Expanded(
            child: BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                if (state is ChatLoading) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.primary,
                      strokeWidth: 2.5,
                    ),
                  );
                }

                if (state is MessagesLoaded) {
                  if (state.messages.isEmpty) {
                    return _EmptyConversation(otherSeller: otherSeller);
                  }
                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    reverse: true,
                    itemCount: state.messages.length,
                    itemBuilder: (context, index) {
                      final msg = state.messages[index];
                      final isCurrentUser =
                          msg['senderId'] ==
                          CacheHelper.getCachedUserModel()?.id.toString();
                      final showAvatar =
                          !isCurrentUser &&
                          (index == state.messages.length - 1 ||
                              state.messages[index + 1]['senderId'] !=
                                  msg['senderId']);
                      final isFirstInGroup =
                          index == 0 ||
                          state.messages[index - 1]['senderId'] !=
                              msg['senderId'];

                      return _MessageBubble(
                        message: msg['message'] ?? '',
                        date: DateFormat(
                          'hh:mm a',
                        ).format(DateTime.parse(msg['date'])),
                        isCurrentUser: isCurrentUser,
                        showAvatar: showAvatar,
                        isFirstInGroup: isFirstInGroup,
                        otherSeller: otherSeller,
                      );
                    },
                  );
                }

                if (state is ChatError) {
                  return _ErrorView(message: state.message);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
          //* InputBar
          _MessageInputBar(
            controller: _messageController,
            focusNode: _messageFocusNode,
            isTyping: _isTyping,
            sendButtonScale: _sendButtonScale,
            onSend: _sendMessage,
          ),
        ],
      ),
    );
  }
}

class _ChatAppBar extends StatelessWidget {
  const _ChatAppBar({required this.otherSeller, required this.otherId});

  final SellerEntitiy otherSeller;
  final int otherId;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      padding: EdgeInsets.only(top: topPadding),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.outlineVariant.withValues(alpha: 0.4),
            width: 1,
          ),
        ),
      ),
      child: SizedBox(
        height: 64,
        child: Row(
          children: [
            //* BackButton
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
              onPressed: () {
                //! back
                Navigator.of(context).pop();
              },
            ),
            //* Avatar
            Hero(
              tag: 'user_avatar_$otherId',
              child: GestureDetector(
                onTap: () {
                  //! viewProfile
                  pushTo(context, AppRoutes.profile, otherSeller);
                },
                child: _AvatarWidget(seller: otherSeller, radius: 20),
              ),
            ),
            const SizedBox(width: 12),
            //* UserInfo
            Expanded(
              child: GestureDetector(
                onTap: () {
                  //! viewProfile
                  pushTo(context, AppRoutes.profile, otherSeller);
                },
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      otherSeller.name ?? 'Unknown',
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onSurface,
                        letterSpacing: 0.1,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: AppColors.green,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.green.withValues(alpha: 0.5),
                                blurRadius: 4,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Online',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.green,
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            //* Actions
            _ChatPopupMenu(otherSeller: otherSeller),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}

class _AvatarWidget extends StatelessWidget {
  const _AvatarWidget({required this.seller, this.radius = 20});

  final SellerEntitiy seller;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final hasValidImage =
        seller.image != null &&
        seller.image!.isNotEmpty &&
        seller.image!.startsWith('https://');

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.prim1.withValues(alpha: 0.7), AppColors.prim1],
        ),
      ),
      child: ClipOval(
        child: hasValidImage
            ? CachedNetworkImage(
                imageUrl: seller.image!,
                fit: BoxFit.cover,
                width: radius * 2,
                height: radius * 2,
                placeholder: (_, __) => _Initials(name: seller.name),
                errorWidget: (_, __, ___) => _Initials(name: seller.name),
              )
            : _Initials(name: seller.name),
      ),
    );
  }
}

class _Initials extends StatelessWidget {
  const _Initials({this.name});
  final String? name;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        name?.isNotEmpty == true ? name![0].toUpperCase() : '?',
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _ChatPopupMenu extends StatelessWidget {
  const _ChatPopupMenu({required this.otherSeller});
  final SellerEntitiy otherSeller;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(
        Icons.more_vert_rounded,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      shadowColor: Colors.black26,
      onSelected: (value) {
        //! menuAction
        switch (value) {
          case 'profile':
            pushTo(context, AppRoutes.profile, otherSeller);
            break;
          case 'clear_chat':
            break;
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'profile',
          child: Row(
            children: [
              Icon(
                Icons.person_outline_rounded,
                color: Theme.of(context).colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                'View Profile',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const PopupMenuDivider(height: 1),
        PopupMenuItem(
          value: 'clear_chat',
          child: Row(
            children: [
              Icon(
                Icons.delete_sweep_outlined,
                color: Theme.of(context).colorScheme.error,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                'Clear Chat',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.date,
    required this.isCurrentUser,
    required this.showAvatar,
    required this.isFirstInGroup,
    required this.otherSeller,
  });

  final String message;
  final String date;
  final bool isCurrentUser;
  final bool showAvatar;
  final bool isFirstInGroup;
  final SellerEntitiy otherSeller;

  BorderRadius _getBubbleRadius() {
    const double full = 20;
    const double tight = 5;
    if (isCurrentUser) {
      return BorderRadius.only(
        topLeft: const Radius.circular(full),
        topRight: Radius.circular(isFirstInGroup ? full : tight),
        bottomLeft: const Radius.circular(full),
        bottomRight: const Radius.circular(tight),
      );
    }
    return BorderRadius.only(
      topLeft: Radius.circular(isFirstInGroup ? full : tight),
      topRight: const Radius.circular(full),
      bottomLeft: const Radius.circular(tight),
      bottomRight: const Radius.circular(full),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isFirstInGroup ? 6 : 2, top: 2),
      child: Row(
        mainAxisAlignment: isCurrentUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          //* ReceivedAvatar
          if (!isCurrentUser)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: showAvatar
                  ? _AvatarWidget(seller: otherSeller, radius: 14)
                  : const SizedBox(width: 28),
            ),
          //* BubbleContent
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.72,
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: isCurrentUser
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.blue, AppColors.dark_blue],
                      )
                    : null,
                color: isCurrentUser
                    ? null
                    : Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: _getBubbleRadius(),
                boxShadow: [
                  BoxShadow(
                    color: isCurrentUser
                        ? AppColors.blue.withValues(alpha: 0.25)
                        : Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
              child: Column(
                crossAxisAlignment: isCurrentUser
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  //* Text
                  Text(
                    message,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isCurrentUser
                          ? AppColors.white
                          : Theme.of(context).colorScheme.onSurface,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  //* Timestamp
                  Text(
                    date,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontSize: 10,
                      color: isCurrentUser
                          ? AppColors.white.withValues(alpha: 0.7)
                          : Theme.of(context).colorScheme.onSurfaceVariant
                                .withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isCurrentUser) const SizedBox(width: 4),
        ],
      ),
    );
  }
}

class _MessageInputBar extends StatelessWidget {
  const _MessageInputBar({
    required this.controller,
    required this.focusNode,
    required this.isTyping,
    required this.sendButtonScale,
    required this.onSend,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isTyping;
  final Animation<double> sendButtonScale;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.outlineVariant.withValues(alpha: 0.4),
            width: 1,
          ),
        ),
      ),
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 10,
        bottom: bottomInset > 0 ? bottomInset + 10 : bottomPadding + 10,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const SizedBox(width: 8),
          //* TextField
          Expanded(
            child: Container(
              constraints: const BoxConstraints(maxHeight: 120),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(26),
              ),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  hintStyle: AppTextStyles.bodyMedium.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurfaceVariant.withValues(alpha: 0.55),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 11,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          //* SendButton
          ScaleTransition(
            scale: sendButtonScale,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                gradient: isTyping
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.blue, AppColors.dark_blue],
                      )
                    : null,
                color: isTyping
                    ? null
                    : Theme.of(context).colorScheme.surfaceContainerHighest,
                shape: BoxShape.circle,
                boxShadow: isTyping
                    ? [
                        BoxShadow(
                          color: AppColors.blue.withValues(alpha: 0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    //! sendMessage
                    onSend();
                  },
                  customBorder: const CircleBorder(),
                  child: Padding(
                    padding: const EdgeInsets.all(11),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      transitionBuilder: (child, anim) =>
                          ScaleTransition(scale: anim, child: child),
                      child: Icon(
                        Icons.send_rounded,
                        key: ValueKey(isTyping),
                        size: 20,
                        color: isTyping
                            ? AppColors.white
                            : Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class _InputAction extends StatelessWidget {
//   const _InputAction({required this.icon, required this.onTap});
//   final IconData icon;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         customBorder: const CircleBorder(),
//         child: Padding(
//           padding: const EdgeInsets.all(8),
//           child: Icon(
//             icon,
//             size: 22,
//             color: Theme.of(context).colorScheme.onSurfaceVariant,
//           ),
//         ),
//       ),
//     );
//   }
// }

class _EmptyConversation extends StatelessWidget {
  const _EmptyConversation({required this.otherSeller});
  final SellerEntitiy otherSeller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _AvatarWidget(seller: otherSeller, radius: 36),
          const SizedBox(height: 16),
          Text(
            otherSeller.name ?? 'Unknown',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 17,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No messages yet.\nSay hello! 👋',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.errorContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.wifi_off_rounded,
              size: 32,
              color: Theme.of(context).colorScheme.onErrorContainer,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Something went wrong',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            style: AppTextStyles.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
