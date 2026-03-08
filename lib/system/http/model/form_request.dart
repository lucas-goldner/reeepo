import 'package:reeepo/system/http/model/api_request.dart';

abstract class FormRequest implements ApiRequest<dynamic> {
  Map<String, String> get formData;
}
