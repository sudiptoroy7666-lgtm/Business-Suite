import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/api_response.dart';
import 'models/patient_bill.dart';

part 'hospital_billing_api.g.dart';

@RestApi()
abstract class HospitalBillingApi {
  factory HospitalBillingApi(Dio dio) = _HospitalBillingApi;

  @GET('/hospital/patient-bills')
  Future<ApiResponse<List<PatientBill>>> getPatientBills(
    @Query('page') int page,
    @Query('pageSize') int pageSize, {
    @Query('search') String? search,
  });

  @GET('/hospital/patient-bills/{id}')
  Future<ApiResponse<PatientBill>> getPatientBill(@Path('id') String id);

  @POST('/hospital/patient-bills')
  Future<ApiResponse<PatientBill>> createPatientBill(@Body() PatientBill bill);

  @PUT('/hospital/patient-bills/{id}')
  Future<ApiResponse<PatientBill>> updatePatientBill(
    @Path('id') String id,
    @Body() PatientBill bill,
  );
}
