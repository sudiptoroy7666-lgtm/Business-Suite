import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/garment_models.dart';

part 'garment_pos_api.g.dart';

@RestApi()
abstract class GarmentPosApi {
  factory GarmentPosApi(Dio dio) = _GarmentPosApi;

  @GET('/garment-pos/products')
  Future<ApiResponse<List<GarmentProduct>>> getProducts();

  @GET('/garment-pos/sales')
  Future<ApiResponse<List<SaleOrder>>> getSales(
    @Query('page') int page,
    @Query('pageSize') int pageSize, {
    @Query('search') String? search,
  });

  @POST('/garment-pos/checkout')
  Future<ApiResponse<SaleOrder>> checkout(@Body() CheckoutRequest request);
}