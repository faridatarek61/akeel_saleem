import 'package:akel_saleem/features/shared_features/chat/model/message_model.dart';

sealed class ChatState {
  const ChatState();
}

class ChatInitial extends ChatState {
  const ChatInitial();
}

class ChatLoading extends ChatState {
  const ChatLoading();
}

class ChatLoaded extends ChatState {
  final List<MessageModel> messages;
  const ChatLoaded(this.messages);
}

class ChatError extends ChatState {
  final String message;
  const ChatError(this.message);
}

class SendMessageLoading extends ChatState {
  const SendMessageLoading();
}

class SendMessageError extends ChatState {
  final String message;
  const SendMessageError(this.message);
}
