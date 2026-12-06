import 'package:web_socket_channel/web_socket_channel.dart';

class FootballWebSocket {
  late final WebSocketChannel channel;
  late final Stream<dynamic> messages;

  FootballWebSocket(String apiKey) {
    channel = WebSocketChannel.connect(
      Uri.parse('wss://wss.allsportsapi.com/live_events')
          .replace(queryParameters: {'APIkey': apiKey, 'timezone': '+02:00'}),
    );
    messages = channel.stream.asBroadcastStream();
  }
}
