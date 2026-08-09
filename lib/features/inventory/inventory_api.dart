import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/product.dart';
part 'inventory_api.g.dart';
@RestApi()
abstract class InventoryApi {
  factory InventoryApi(Dio dio) = _InventoryApi;
  @GET('/inventory/products') Future<ApiResponse<List<Product>>> getProducts(@Query('page') int page, @Query('pageSize') int pageSize, {@Query('search') String? search});
  @GET('/inventory/products/{id}') Future<ApiResponse<Product>> getProduct(@Path('id') String id);
  @POST('/inventory/products') Future<ApiResponse<Product>> createProduct(@Body() Product product);
  @PUT('/inventory/products/{id}') Future<ApiResponse<Product>> updateProduct(@Path('id') String id, @Body() Product product);
}
