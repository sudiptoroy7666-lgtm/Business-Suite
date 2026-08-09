import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/invoice.dart';
part 'billing_api.g.dart';
@RestApi()
abstract class BillingApi {
  factory BillingApi(Dio dio) = _BillingApi;
  @GET('/billing/invoices') Future<ApiResponse<List<Invoice>>> getInvoices(@Query('page') int page, @Query('pageSize') int pageSize, {@Query('search') String? search});
  @GET('/billing/invoices/{id}') Future<ApiResponse<Invoice>> getInvoice(@Path('id') String id);
  @POST('/billing/invoices') Future<ApiResponse<Invoice>> createInvoice(@Body() Invoice invoice);
  @PUT('/billing/invoices/{id}') Future<ApiResponse<Invoice>> updateInvoice(@Path('id') String id, @Body() Invoice invoice);
}
