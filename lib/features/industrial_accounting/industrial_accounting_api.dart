import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/industrial_expense.dart';

part 'industrial_accounting_api.g.dart';

@RestApi()
abstract class IndustrialAccountingApi {
  factory IndustrialAccountingApi(Dio dio) = _IndustrialAccountingApi;

  @GET('/industrial/expenses')
  Future<ApiResponse<List<IndustrialExpense>>> getExpenses(
    @Query('page') int page,
    @Query('pageSize') int pageSize, {
    @Query('search') String? search,
  });

  @GET('/industrial/expenses/{id}')
  Future<ApiResponse<IndustrialExpense>> getExpense(@Path('id') String id);

  @POST('/industrial/expenses')
  Future<ApiResponse<IndustrialExpense>> createExpense(@Body() IndustrialExpense expense);

  @PUT('/industrial/expenses/{id}')
  Future<ApiResponse<IndustrialExpense>> updateExpense(
    @Path('id') String id,
    @Body() IndustrialExpense expense,
  );
}
