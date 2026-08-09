import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/lead.dart';

part 'crm_api.g.dart';

@RestApi()
abstract class CrmApi {
  factory CrmApi(Dio dio) = _CrmApi;

  @GET('/crm/leads')
  Future<ApiResponse<List<Lead>>> getLeads(
      @Query('page') int page,
      @Query('pageSize') int pageSize,
      {@Query('search') String? search}
      );

  @GET('/crm/leads/{id}')
  Future<ApiResponse<Lead>> getLead(@Path('id') String id);

  @POST('/crm/leads')
  Future<ApiResponse<Lead>> createLead(@Body() Lead lead);

  @PUT('/crm/leads/{id}')
  Future<ApiResponse<Lead>> updateLead(@Path('id') String id, @Body() Lead lead);

  @DELETE('/crm/leads/{id}')
  Future<void> deleteLead(@Path('id') String id);
}