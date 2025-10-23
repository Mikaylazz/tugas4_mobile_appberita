import 'dart:convert';
import 'package:http/http.dart' as http;
import 'article_model.dart';

class ApiService {
  static const _apiKey = 'e15663c1ad3f49dc9363b1d03fe8fbfc';

  static const _newsUrl =
  'https://newsapi.org/v2/everything?q=indonesia&language=id&sortBy=publishedAt&apiKey=$_apiKey';


  Future<List<Article>> fetchArticles() async {
    try {
      // Encode URL supaya bisa dikirim lewat proxy
      final encodedUrl = Uri.encodeComponent(_newsUrl);
      final proxyUrl = 'https://api.allorigins.win/get?url=$encodedUrl';

      final response = await http.get(Uri.parse(proxyUrl));

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        // Ambil konten asli dari NewsAPI di dalam field 'contents'
        final Map<String, dynamic> contents =
            jsonDecode(jsonResponse['contents']);

        final List<dynamic> articlesJson = contents['articles'];

        return articlesJson.map((data) => Article.fromJson(data)).toList();
      } else {
        throw Exception('Gagal memuat artikel (kode: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Gagal memuat data: $e');
    }
  }
}
