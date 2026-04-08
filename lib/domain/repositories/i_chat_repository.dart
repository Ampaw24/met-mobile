import '../../data/models/message_model.dart';

abstract class IChatRepository {
  Future<List<ConversationModel>> getConversations();
  Future<List<MessageModel>> getMessages(String conversationId, {int page = 1});
  Future<MessageModel> sendMessage({
    required String conversationId,
    required String text,
  });
  Future<ConversationModel> startConversation({
    required String sellerId,
    required String listingId,
  });
}
