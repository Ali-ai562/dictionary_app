import 'dart:convert';
import 'package:dictionary_app/models/dictionary_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';

class ApiController extends GetxController {
  final String baseUrl = 'https://api.dictionaryapi.dev/api/v2/entries/en/';

  var isLoading = false.obs;
  var error = ''.obs;
  var wordData = Rxn<DictionaryModel>();

  Future<void> fetchData(String word) async {
    if (word.trim().isEmpty) return;

    try {
      // EasyLoading.show(status: 'Searching...');
      isLoading.value = true;
      error.value = '';

      final response = await get(Uri.parse('$baseUrl$word'));

      if (response.statusCode == 200) {
        final List decoded = jsonDecode(response.body);
        wordData.value = DictionaryModel.fromJson(decoded[0]);
      } else {
        error.value = 'Word not found';
        wordData.value = null;
      }
    } catch (e) {
      error.value = 'Network error';
      wordData.value = null;
    } finally {
      isLoading.value = false;
      // EasyLoading.dismiss();
    }
  }

  String? getAudioUrl(DictionaryModel data) {
    for (final p in data.phonetics) {
      if (p.audio != null && p.audio!.isNotEmpty) {
        return p.audio!;
      }
    }
    return null;
  }
}
