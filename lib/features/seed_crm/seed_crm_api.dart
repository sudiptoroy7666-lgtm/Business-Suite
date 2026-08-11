import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/distributor_lead.dart';

part 'seed_crm_api.g.dart';

@RestApi()
abstract class SeedCrmApi {
  factory SeedCrmApi(Dio dio) = _SeedCrmApi;

  @GET('/seed-crm/distributors')
  Future<ApiResponse<List<DistributorLead>>> getDistributorLeads(
    @Query('page') int page,
    @Query('pageSize') int pageSize, {
    @Query('search') String? search,
  });

  @GET('/seed-crm/distributors/{id}')
  Future<ApiResponse<DistributorLead>> getDistributorLead(@Path('id') String id);

  @POST('/seed-crm/distributors')
  Future<ApiResponse<DistributorLead>> createDistributorLead(@Body() DistributorLead lead);

  @PUT('/seed-crm/distributors/{id}')
  Future<ApiResponse<DistributorLead>> updateDistributorLead(
    @Path('id') String id,
    @Body() DistributorLead lead,
  );
}
