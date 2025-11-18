import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/ayah_model.dart';
import '../model/surah_model.dart';

class ApiService {
  static const String baseUrl = 'https://api.alquran.cloud/v1';

  Future<List<Surah>> getSurahList() async {
    final response = await http.get(Uri.parse('$baseUrl/surah'));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body)['data'];
      return data.map((e) => Surah.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load Surah list');
    }
  }


  Future<List<Ayah>> getSurahAyahsWithAudio(int surahNumber) async {
    final response = await http.get(
      Uri.parse('$baseUrl/surah/$surahNumber/editions/quran-uthmani,en.asad'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'];

      List arabicAyahs = data[0]['ayahs'];
      List englishAyahs = data[1]['ayahs'];

      List<Ayah> ayahs = [];

      for (int i = 0; i < arabicAyahs.length; i++) {
        ayahs.add(Ayah.fromJsonWithTranslation(
          arabicAyahs[i],
          englishAyahs[i]['text'],
          "",
        ));
      }

      return ayahs;
    } else {
      throw Exception('Failed to load Ayahs');
    }
  }
}
