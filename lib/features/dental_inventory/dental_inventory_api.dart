import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/dental_supply.dart';

part 'dental_inventory_api.g.dart';

@RestApi()
abstract class DentalInventoryApi {
  factory DentalInventoryApi(Dio dio) = _DentalInventoryApi;

  @GET('/dental/supplies')
  Future<ApiResponse<List<DentalSupply>>> getSupplies(
    @Query('page') int page,
    @Query('pageSize') int pageSize, {
    @Query('search') String? search,
  });

  @GET('/dental/supplies/{id}')
  Future<ApiResponse<DentalSupply>> getSupply(@Path('id') String id);

  @POST('/dental/supplies')
  Future<ApiResponse<DentalSupply>> createSupply(@Body() DentalSupply supply);

  @PUT('/dental/supplies/{id}')
  Future<ApiResponse<DentalSupply>> updateSupply(
    @Path('id') String id,
    @Body() DentalSupply supply,
  );
}
