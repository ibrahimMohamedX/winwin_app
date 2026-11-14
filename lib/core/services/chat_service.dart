import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> getOrCreateChatRoom(
    String buyerId,
    String sellerId,
    // String productId,
  ) async {
    List<String> ids = [buyerId, sellerId];
    ids.sort();
    // String chatRoomId = "${ids.join("_")}_$productId";
    String chatRoomId = ids.join("_");

    DocumentSnapshot room = await _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .get();

    if (!room.exists) {
      await _firestore.collection('chat_rooms').doc(chatRoomId).set({
        'participants': [buyerId, sellerId],
        // 'productId': productId,
        'lastMessage': '',
        'lastTime': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
    return chatRoomId;
  }

  Future<void> sendMessage(
    String chatRoomId,
    String senderId,
    String message,
  ) async {
    final timestamp = FieldValue.serverTimestamp();

    await _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .add({'senderId': senderId, 'message': message, 'date': timestamp});

    await _firestore.collection('chat_rooms').doc(chatRoomId).update({
      'lastMessage': message,
      'lastTime': timestamp,
    });
  }

  Stream<QuerySnapshot> getMessages(String chatRoomId) {
    return _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('date', descending: true)
        .snapshots();
  }

  Stream<List<Map<String, dynamic>>> getUserChatRooms(String currentUserId) {
    return _firestore
        .collection('chat_rooms')
        .where('participants', arrayContains: currentUserId)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            Map<String, dynamic> data = doc.data();
            data['chatRoomId'] = doc.id;
            return data;
          }).toList();
        });
  }

  //* delete single chat room
  Future<void> deleteChatRoom(String chatRoomId) async {
    try {
      WriteBatch batch = _firestore.batch();
      var messages = await _firestore
          .collection('chat_rooms')
          .doc(chatRoomId)
          .collection('messages')
          .get();

      for (var doc in messages.docs) {
        batch.delete(doc.reference);
      }

      batch.delete(_firestore.collection('chat_rooms').doc(chatRoomId));

      await batch.commit();
    } catch (e) {
      print("Error deleting chat room: $e");
      rethrow;
    }
  }

  //* delete all chat rooms
  Future<void> deleteAllUserChatRooms(String currentUserId) async {
    try {
      var userRooms = await _firestore
          .collection('chat_rooms')
          .where('participants', arrayContains: currentUserId)
          .get();

      for (var room in userRooms.docs) {
        await deleteChatRoom(room.id);
      }
    } catch (e) {
      print("Error deleting all user chat rooms: $e");
      rethrow;
    }
  }
}
