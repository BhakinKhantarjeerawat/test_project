import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/article.dart';
import '../../domain/entities/news_endpoint.dart';
import '../dto/gnews_response_dto.dart';

/// Fetches news articles from the GNews remote API.
///
/// All HTTP/parse errors are translated to [AppException] subclasses
/// so the repository layer never leaks Dio types.
class NewsRemoteDatasource {
  const NewsRemoteDatasource({required this.dio});

  final Dio dio;

  Future<List<Article>> fetchArticles(NewsEndpoint endpoint) async {
    try {
      final queryParams = <String, dynamic>{
        'lang': 'en',
        'max': ApiConstants.maxArticlesPerRequest.toString(),
        'apikey': ApiConstants.gnewsApiKey,
      };
      if (endpoint.topicParam != null) {
        queryParams['topic'] = endpoint.topicParam;
      }

      final response = await dio.get<Map<String, dynamic>>(
        '/top-headlines',
        queryParameters: queryParams,
      );

      final body = response.data;
      if (body == null) throw const ParseException('Empty response body.');

      final dto = GNewsResponseDto.fromJson(body);

      // GNews can embed errors inside a 200 response.
      if (dto.errors != null && dto.errors!.isNotEmpty) {
        final msg = dto.errors!.first;
        if (_isRateLimitMessage(msg)) throw RateLimitException(msg);
        throw ApiException(msg);
      }

      return dto.articles.map((a) => a.toDomain(endpoint)).toList();
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;

      if (statusCode == 429 || statusCode == 403) {
        throw const RateLimitException();
      }
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw const NetworkException();
      }
      throw NetworkException(e.message ?? 'A network error occurred.');
    } on AppException {
      rethrow;
    } catch (e) {
      throw ParseException('Unexpected error parsing news data: $e');
    }
  }

  bool _isRateLimitMessage(String message) {
    final lower = message.toLowerCase();
    return lower.contains('limit') ||
        lower.contains('exceeded') ||
        lower.contains('quota') ||
        lower.contains('plan');
  }
}
