import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class PixabayImage {
  final int id;
  final String previewURL;
  final String webformatURL;
  final String largeImageURL;
  final String user;
  final String tags;
  final int likes;
  final int downloads;
  final int views;

  PixabayImage({
    required this.id,
    required this.previewURL,
    required this.webformatURL,
    required this.largeImageURL,
    required this.user,
    required this.tags,
    required this.likes,
    required this.downloads,
    required this.views,
  });

  factory PixabayImage.fromJson(Map<String, dynamic> json) {
    return PixabayImage(
      id: json['id'],
      previewURL: json['previewURL'],
      webformatURL: json['webformatURL'],
      largeImageURL: json['largeImageURL'],
      user: json['user'],
      tags: json['tags'],
      likes: json['likes'],
      downloads: json['downloads'],
      views: json['views'],
    );
  }
}

class PixabayService with ChangeNotifier {
  List<PixabayImage> _images = [];
  bool _isLoading = false;
  String _error = '';

  List<PixabayImage> get images => _images;
  bool get isLoading => _isLoading;
  String get error => _error;

  static const String _apiKey = '52460378-1dc75efee81a256c34e938250'; 
  static const String _baseUrl = 'https://pixabay.com/api/';

  Future<void> fetchTrendingImages() async {
  _isLoading = true;
  _error = '';
  notifyListeners();

  try {
    final response = await http.get(
      Uri.parse('$_baseUrl?key=$_apiKey&order=popular&image_type=photo&per_page=20'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List hits = data['hits'];

      _images = hits.map((hit) => PixabayImage.fromJson(hit)).toList();
      _error = '';
    } else {
      _error = 'Failed to load images: ${response.statusCode}';
    }
  } catch (e) {
    _error = 'Error fetching images: $e';
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}


  
  Future<void> searchImages(String query) async {
  _isLoading = true;
  _error = '';
  notifyListeners();

  try {
    final response = await http.get(
      Uri.parse('$_baseUrl?key=$_apiKey&q=${Uri.encodeQueryComponent(query)}&image_type=photo&per_page=20'),
    );

    

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List hits = data['hits'];
      
      if (hits.isEmpty) {
        _error = 'No images found for "$query"';
      } else {
        _images = hits.map((hit) => PixabayImage.fromJson(hit)).toList();
        _error = '';
      }
    } else {
      _error = 'API Error: ${response.statusCode} - ${response.reasonPhrase}';
    }
  } catch (e) {
    _error = 'Network Error: $e';
    
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}
}