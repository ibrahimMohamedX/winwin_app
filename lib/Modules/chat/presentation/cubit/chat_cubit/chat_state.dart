abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatRoomsLoaded extends ChatState {
  final List<Map<String, dynamic>> rooms;
  ChatRoomsLoaded(this.rooms);
}

class ChatRoomOpened extends ChatState {
  final String roomId;

  ChatRoomOpened(this.roomId);
}

class MessagesLoaded extends ChatState {
  final List<Map<String, dynamic>> messages;
  MessagesLoaded(this.messages);
}

class ChatError extends ChatState {
  final String message;
  ChatError(this.message);
}
