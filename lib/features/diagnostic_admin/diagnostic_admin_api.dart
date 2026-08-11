import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/lab_center.dart';

part 'diagnostic_admin_api.g.dart';

@RestApi()
abstract class DiagnosticAdminApi {
  factory DiagnosticAdminApi(Dio dio) = _DiagnosticAdminApi;

  @GET('/diagnostic/lab-centers')
  Future<ApiResponse<List<LabCenter>>> getLabCenters(
    @Query('page') int page,
    @Query('pageSize') int pageSize, {
    @Query('search') String? search,
  });

  @GET('/diagnostic/lab-centers/{id}')
  Future<ApiResponse<LabCenter>> getLabCenter(@Path('id') String id);

  @POST('/diagnostic/lab-centers')
  Future<ApiResponse<LabCenter>> createLabCenter(@Body() LabCenter center);

  @PUT('/diagnostic/lab-centers/{id}')
  Future<ApiResponse<LabCenter>> updateLabCenter(
    @Path('id') String id,
    @Body() LabCenter center,
  );
}
