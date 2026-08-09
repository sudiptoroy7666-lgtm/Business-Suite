import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/employee.dart';
part 'hrm_api.g.dart';

@RestApi()
abstract class HrmApi {
  factory HrmApi(Dio dio) = _HrmApi;
  @GET('/hrm/employees')
  Future<ApiResponse<List<Employee>>> getEmployees(@Query('page') int page, @Query('pageSize') int pageSize, {@Query('search') String? search});
  @GET('/hrm/employees/{id}')
  Future<ApiResponse<Employee>> getEmployee(@Path('id') String id);
  @POST('/hrm/employees')
  Future<ApiResponse<Employee>> createEmployee(@Body() Employee employee);
  @PUT('/hrm/employees/{id}')
  Future<ApiResponse<Employee>> updateEmployee(@Path('id') String id, @Body() Employee employee);
}
