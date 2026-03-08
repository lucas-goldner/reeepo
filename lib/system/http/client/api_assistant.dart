import 'package:reeepo/system/http/client/api_command.dart';

class ApiAssistant {
  Future<T> perform<T>(ApiCommand<T> command) async {
    try {
      return await command.execute(command.request);
    } catch (error) {
      await command.recover(error);
      return await command.execute(command.request);
    }
  }
}
