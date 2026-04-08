import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/message_model.dart';
import '../../../providers/repository_providers.dart';

class ChatState {
  const ChatState({
    this.messages = const [],
    this.isLoading = false,
    this.inputText = '',
    this.errorMessage,
  });

  final List<MessageModel> messages;
  final bool isLoading;
  final String inputText;
  final String? errorMessage;

  ChatState copyWith({
    List<MessageModel>? messages,
    bool? isLoading,
    String? inputText,
    String? errorMessage,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      inputText: inputText ?? this.inputText,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class ChatNotifier extends StateNotifier<ChatState> {
  ChatNotifier(this._ref, this._conversationId) : super(const ChatState()) {
    fetchMessages();
  }

  final Ref _ref;
  final String _conversationId;

  Future<void> fetchMessages() async {
    state = state.copyWith(isLoading: true);
    try {
      final messages = await _ref
          .read(chatRepositoryProvider)
          .getMessages(_conversationId);
      state = state.copyWith(messages: messages, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  void updateInput(String text) => state = state.copyWith(inputText: text);

  Future<void> sendMessage() async {
    final text = state.inputText.trim();
    if (text.isEmpty) return;
    state = state.copyWith(inputText: '');
    try {
      final message = await _ref.read(chatRepositoryProvider).sendMessage(
            conversationId: _conversationId,
            text: text,
          );
      state = state.copyWith(messages: [...state.messages, message]);
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }
}

final chatNotifierProvider = StateNotifierProvider.autoDispose
    .family<ChatNotifier, ChatState, String>(
  (ref, conversationId) => ChatNotifier(ref, conversationId),
);
