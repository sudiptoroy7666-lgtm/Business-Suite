import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../core/network/api_response.dart';
import 'models/pos_models.dart';

part 'pos_api.g.dart';

@RestApi()
abstract class PosApi {
  factory PosApi(Dio dio) = _PosApi;

  @GET('/pos/products')
  Future<ApiResponse<List<PosProduct>>> getProducts();

  @GET('/pos/orders')
  Future<ApiResponse<List<PosOrder>>> getOrders(
    @Query('page') int page,
    @Query('pageSize') int pageSize, {
    @Query('search') String? search,
  });

  @POST('/pos/checkout')
  Future<ApiResponse<PosOrder>> checkout(
    @Body() CheckoutRequest request,
  );
}
