import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/factory_worker.dart';

part 'manufacturing_hrm_api.g.dart';

@RestApi()
abstract class ManufacturingHrmApi {
  factory ManufacturingHrmApi(Dio dio) = _ManufacturingHrmApi;

  @GET('/manufacturing/workers')
  Future<ApiResponse<List<FactoryWorker>>> getWorkers(
    @Query('page') int page,
    @Query('pageSize') int pageSize, {
    @Query('search') String? search,
  });

  @GET('/manufacturing/workers/{id}')
  Future<ApiResponse<FactoryWorker>> getWorker(@Path('id') String id);

  @POST('/manufacturing/workers')
  Future<ApiResponse<FactoryWorker>> createWorker(@Body() FactoryWorker worker);

  @PUT('/manufacturing/workers/{id}')
  Future<ApiResponse<FactoryWorker>> updateWorker(
    @Path('id') String id,
    @Body() FactoryWorker worker,
  );
}
