import 'dart:async';

import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_state.dart';
import 'package:WinWin/core/services/chat_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatService _chatService;
  StreamSubscription? _messagesSubscription;

  ChatCubit(this._chatService) : super(ChatInitial());

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }

  //* load user chats
  Future<void> loadUserChats(String userId) async {
    emit(ChatLoading());
    _chatService.getUserChatRooms(userId).listen((rooms) {
      emit(ChatRoomsLoaded(rooms));
    }, onError: (e) => emit(ChatError(e.toString())));
  }

  //* open chat room
  Future<void> openChat(String buyerId, String sellerId) async {
    emit(ChatLoading());
    try {
      String roomId = await _chatService.getOrCreateChatRoom(buyerId, sellerId);

      emit(ChatRoomOpened(roomId));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  //* load messages
  void loadMessages(String roomId) {
    _messagesSubscription?.cancel();

    emit(ChatLoading());

    _messagesSubscription = _chatService
        .getMessages(roomId)
        .listen(
          (snapshot) {
            final messages = snapshot.docs.map((doc) {
              final data = Map<String, dynamic>.from(
                doc.data() as Map<String, dynamic>,
              );
              // تحويل Timestamp إلى String
              if (data['date'] != null) {
                if (data['date'] is Timestamp) {
                  final timestamp = data['date'] as Timestamp;
                  data['date'] = timestamp.toDate().toString();
                } else if (data['date'] is! String) {
                  data['date'] = data['date'].toString();
                }
              } else {
                data['date'] = DateTime.now().toString();
              }
              return data;
            }).toList();
            emit(MessagesLoaded(messages));
          },
          onError: (error) {
            emit(ChatError(error.toString()));
          },
        );
  }

  //* send message
  Future<void> sendMessage(
    String roomId,
    String senderId,
    String message,
  ) async {
    if (message.trim().isEmpty) return;

    try {
      await _chatService.sendMessage(roomId, senderId, message.trim());
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  //* delete chat room
  Future<void> deleteChatRoom(String roomId) async {
    try {
      await _chatService.deleteChatRoom(roomId);
      // await loadUserChats(CacheHelper.getCachedUserModel()!.id.toString());
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  //* delete all chats
  Future<void> deleteAllChats(String userId) async {
    try {
      final chatRooms = await _chatService.getUserChatRooms(userId).first;
      for (var room in chatRooms) {
        await _chatService.deleteChatRoom(room['chatRoomId']);
      }
      // await loadUserChats(userId);
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }
}
