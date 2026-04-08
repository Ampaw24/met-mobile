import '../../domain/repositories/i_chat_repository.dart';
import '../models/message_model.dart';
import '../services/api/chat_api_service.dart';

class ChatRepository implements IChatRepository {
  ChatRepository(this._apiService);
  final ChatApiService _apiService;

  @override
  Future<List<ConversationModel>> getConversations() async {
    final data = await _apiService.getConversations();
    return data.map(ConversationModel.fromJson).toList();
  }

  @override
  Future<List<MessageModel>> getMessages(
    String conversationId, {
    int page = 1,
  }) async {
    final data = await _apiService.getMessages(conversationId, page: page);
    return data.map(MessageModel.fromJson).toList();
  }

  @override
  Future<MessageModel> sendMessage({
    required String conversationId,
    required String text,
  }) async {
    final data = await _apiService.sendMessage(
      conversationId: conversationId,
      text: text,
    );
    return MessageModel.fromJson(data);
  }

  @override
  Future<ConversationModel> startConversation({
    required String sellerId,
    required String listingId,
  }) async {
    final data = await _apiService.startConversation(
      sellerId: sellerId,
      listingId: listingId,
    );
    return ConversationModel.fromJson(data);
  }
}
