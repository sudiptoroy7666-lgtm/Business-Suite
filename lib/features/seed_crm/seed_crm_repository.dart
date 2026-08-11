import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'models/distributor_lead.dart';
import 'seed_crm_api.dart';

part 'seed_crm_repository.g.dart';

abstract class SeedCrmRepository {
  Future<Result<PagedResult<DistributorLead>, AppException>> getDistributorLeads({
    required int page,
    String? search,
  });
  Future<Result<DistributorLead, AppException>> getDistributorLead(String id);
  Future<Result<DistributorLead, AppException>> saveDistributorLead(DistributorLead lead);
}

class RealSeedCrmRepository implements SeedCrmRepository {
  final SeedCrmApi _api;
  RealSeedCrmRepository(Dio dio) : _api = SeedCrmApi(dio);

  @override
  Future<Result<PagedResult<DistributorLead>, AppException>> getDistributorLeads({
    required int page,
    String? search,
  }) async {
    try {
      final response = await _api.getDistributorLeads(page, 20, search: search);
      final meta = response.meta!;
      return Success(PagedResult(
        items: response.data,
        page: meta.page,
        pageSize: meta.pageSize,
        total: meta.total,
        hasMore: meta.hasMore,
      ));
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<DistributorLead, AppException>> getDistributorLead(String id) async {
    try {
      final response = await _api.getDistributorLead(id);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<DistributorLead, AppException>> saveDistributorLead(DistributorLead lead) async {
    try {
      final response = lead.id.isEmpty
          ? await _api.createDistributorLead(lead)
          : await _api.updateDistributorLead(lead.id, lead);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }
}

class MockSeedCrmRepository implements SeedCrmRepository {
  final List<DistributorLead> _leads = [
    const DistributorLead(id: '1', businessName: 'AgriGrow Distributors', contactPerson: 'Rajesh Kumar', phone: '+91-9876543210', email: 'rajesh@agrigrow.com', region: 'North Zone', seedCategory: 'Hybrid Maize', estimatedVolumeKg: 25000, status: 'Qualified'),
    const DistributorLead(id: '2', businessName: 'GreenValley Seeds Co', contactPerson: 'Priya Sharma', phone: '+91-9876543211', email: 'priya@greenvalley.com', region: 'South Zone', seedCategory: 'OPV Rice', estimatedVolumeKg: 15000, status: 'Negotiating'),
    const DistributorLead(id: '3', businessName: 'FarmLink Trading', contactPerson: 'Amit Patel', phone: '+91-9876543212', email: 'amit@farmlink.com', region: 'West Zone', seedCategory: 'Cereal Wheat', estimatedVolumeKg: 40000, status: 'New'),
    const DistributorLead(id: '4', businessName: 'HarvestPro Supplies', contactPerson: 'Sunita Devi', phone: '+91-9876543213', email: 'sunita@harvestpro.com', region: 'East Zone', seedCategory: 'Vegetable Tomato', estimatedVolumeKg: 8000, status: 'Contacted'),
    const DistributorLead(id: '5', businessName: 'TerraSeed Ltd', contactPerson: 'Vikram Singh', phone: '+91-9876543214', email: 'vikram@terraseed.com', region: 'Central', seedCategory: 'Hybrid Sunflower', estimatedVolumeKg: 50000, status: 'Closed'),
    const DistributorLead(id: '6', businessName: 'CropYield Partners', contactPerson: 'Meena Gupta', phone: '+91-9876543215', email: 'meena@cropyield.com', region: 'North Zone', seedCategory: 'Hybrid Maize', estimatedVolumeKg: 30000, status: 'Qualified'),
    const DistributorLead(id: '7', businessName: 'SeedBridge Agro', contactPerson: 'Arjun Reddy', phone: '+91-9876543216', email: 'arjun@seedbridge.com', region: 'South Zone', seedCategory: 'OPV Rice', estimatedVolumeKg: 20000, status: 'New'),
    const DistributorLead(id: '8', businessName: 'AgroMax Distribution', contactPerson: 'Kavita Joshi', phone: '+91-9876543217', email: 'kavita@agromax.com', region: 'West Zone', seedCategory: 'Cereal Wheat', estimatedVolumeKg: 35000, status: 'Negotiating'),
    const DistributorLead(id: '9', businessName: 'FieldFirst Seeds', contactPerson: 'Ramesh Yadav', phone: '+91-9876543218', email: 'ramesh@fieldfirst.com', region: 'East Zone', seedCategory: 'Vegetable Tomato', estimatedVolumeKg: 12000, status: 'Contacted'),
    const DistributorLead(id: '10', businessName: 'PureHarvest Co', contactPerson: 'Anita Desai', phone: '+91-9876543219', email: 'anita@pureharvest.com', region: 'Central', seedCategory: 'Hybrid Sunflower', estimatedVolumeKg: 45000, status: 'Qualified'),
    const DistributorLead(id: '11', businessName: 'SeedWay Traders', contactPerson: 'Suresh Nair', phone: '+91-9876543220', email: 'suresh@seedway.com', region: 'North Zone', seedCategory: 'Hybrid Maize', estimatedVolumeKg: 18000, status: 'New'),
    const DistributorLead(id: '12', businessName: 'GrowMore Agro', contactPerson: 'Lakshmi Iyer', phone: '+91-9876543221', email: 'lakshmi@growmore.com', region: 'South Zone', seedCategory: 'OPV Rice', estimatedVolumeKg: 22000, status: 'Closed'),
    const DistributorLead(id: '13', businessName: 'AgriNova Supplies', contactPerson: 'Deepak Verma', phone: '+91-9876543222', email: 'deepak@agrinova.com', region: 'West Zone', seedCategory: 'Cereal Wheat', estimatedVolumeKg: 28000, status: 'Contacted'),
    const DistributorLead(id: '14', businessName: 'CropCircle Trading', contactPerson: 'Pooja Mehta', phone: '+91-9876543223', email: 'pooja@cropsircle.com', region: 'East Zone', seedCategory: 'Vegetable Tomato', estimatedVolumeKg: 10000, status: 'Qualified'),
    const DistributorLead(id: '15', businessName: 'HarvestKing Ltd', contactPerson: 'Sanjay Chauhan', phone: '+91-9876543224', email: 'sanjay@harvestking.com', region: 'Central', seedCategory: 'Hybrid Sunflower', estimatedVolumeKg: 55000, status: 'Negotiating'),
    const DistributorLead(id: '16', businessName: 'AgroStar Distributors', contactPerson: 'Nisha Pandey', phone: '+91-9876543225', email: 'nisha@agrostar.com', region: 'North Zone', seedCategory: 'Hybrid Maize', estimatedVolumeKg: 32000, status: 'New'),
    const DistributorLead(id: '17', businessName: 'SeedPrime Co', contactPerson: 'Manoj Tiwari', phone: '+91-9876543226', email: 'manoj@seedprime.com', region: 'South Zone', seedCategory: 'OPV Rice', estimatedVolumeKg: 16000, status: 'Contacted'),
    const DistributorLead(id: '18', businessName: 'FarmFresh Agro', contactPerson: 'Rekha Saxena', phone: '+91-9876543227', email: 'rekha@farmfresh.com', region: 'West Zone', seedCategory: 'Cereal Wheat', estimatedVolumeKg: 42000, status: 'Qualified'),
    const DistributorLead(id: '19', businessName: 'YieldMax Seeds', contactPerson: 'Ashok Mishra', phone: '+91-9876543228', email: 'ashok@yieldmax.com', region: 'East Zone', seedCategory: 'Vegetable Tomato', estimatedVolumeKg: 9000, status: 'Negotiating'),
    const DistributorLead(id: '20', businessName: 'AgroLink Partners', contactPerson: 'Sunita Rao', phone: '+91-9876543229', email: 'sunita@agrolink.com', region: 'Central', seedCategory: 'Hybrid Sunflower', estimatedVolumeKg: 38000, status: 'Closed'),
  ];

  @override
  Future<Result<PagedResult<DistributorLead>, AppException>> getDistributorLeads({
    required int page,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    var filtered = _leads;
    if (search != null && search.trim().isNotEmpty) {
      final query = search.trim().toLowerCase();
      filtered = _leads.where((l) =>
        l.businessName.toLowerCase().contains(query) ||
        l.contactPerson.toLowerCase().contains(query) ||
        l.region.toLowerCase().contains(query) ||
        l.seedCategory.toLowerCase().contains(query)
      ).toList();
    }

    const pageSize = 10;
    final start = (page - 1) * pageSize;
    final end = start + pageSize;
    final safeStart = start.clamp(0, filtered.length);
    final safeEnd = end.clamp(safeStart, filtered.length);
    final items = filtered.sublist(safeStart, safeEnd);

    return Success(PagedResult(
      items: items,
      page: page,
      pageSize: pageSize,
      total: filtered.length,
      hasMore: safeEnd < filtered.length,
    ));
  }

  @override
  Future<Result<DistributorLead, AppException>> getDistributorLead(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _leads.indexWhere((l) => l.id == id);
    if (index == -1) return const Failure(AppException.notFound());
    return Success(_leads[index]);
  }

  @override
  Future<Result<DistributorLead, AppException>> saveDistributorLead(DistributorLead lead) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (lead.id.isEmpty) {
      final newLead = lead.copyWith(id: '${_leads.length + 1}');
      _leads.insert(0, newLead);
      return Success(newLead);
    }
    final index = _leads.indexWhere((l) => l.id == lead.id);
    if (index == -1) return const Failure(AppException.notFound());
    _leads[index] = lead;
    return Success(lead);
  }
}

@Riverpod(keepAlive: true)
SeedCrmRepository seedCrmRepository(SeedCrmRepositoryRef ref) {
  if (Env.isMock) return MockSeedCrmRepository();
  return RealSeedCrmRepository(ref.read(dioProvider));
}

