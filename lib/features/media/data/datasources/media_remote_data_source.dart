
import '../../../../core/models/api_response_model.dart';
import '../../../../core/network/dio_client.dart';

import '../models/media_access_model.dart';

class MediaRemoteDataSource {

  MediaRemoteDataSource(
    this._dioClient,
  );

  final DioClient _dioClient;

  Future<String> getSignedUrl(
    String fileKey,
  ) async {

   final response =
    await _dioClient.client.get(
  '/media/signed-url',
  queryParameters: {
    'fileKey': fileKey,
  },
);

    final apiResponse =
        ApiResponseModel.fromJson(
      response.data,
      (json) =>
          MediaAccessModel.fromJson(
        json,
      ),
    );

    return apiResponse.data.url;
  }
}