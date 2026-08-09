import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/expense.dart';
part 'accounting_api.g.dart';
@RestApi()
abstract class AccountingApi {
  factory AccountingApi(Dio dio) = _AccountingApi;
  @GET('/accounting/expenses') Future<ApiResponse<List<Expense>>> getExpenses(@Query('page') int page, @Query('pageSize') int pageSize, {@Query('search') String? search});
  @GET('/accounting/expenses/{id}') Future<ApiResponse<Expense>> getExpense(@Path('id') String id);
  @POST('/accounting/expenses') Future<ApiResponse<Expense>> createExpense(@Body() Expense expense);
  @PUT('/accounting/expenses/{id}') Future<ApiResponse<Expense>> updateExpense(@Path('id') String id, @Body() Expense expense);
}
