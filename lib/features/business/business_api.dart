import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/branch.dart';
part 'business_api.g.dart';
@RestApi()
abstract class BusinessApi {
  factory BusinessApi(Dio dio) = _BusinessApi;
  @GET('/business/branches') Future<ApiResponse<List<Branch>>> getBranches(@Query('page') int page, @Query('pageSize') int pageSize, {@Query('search') String? search});
  @GET('/business/branches/{id}') Future<ApiResponse<Branch>> getBranch(@Path('id') String id);
  @POST('/business/branches') Future<ApiResponse<Branch>> createBranch(@Body() Branch branch);
  @PUT('/business/branches/{id}') Future<ApiResponse<Branch>> updateBranch(@Path('id') String id, @Body() Branch branch);
}
