import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'dental_inventory_api.dart';
import 'models/dental_supply.dart';

part 'dental_inventory_repository.g.dart';

abstract class DentalInventoryRepository {
  Future<Result<PagedResult<DentalSupply>, AppException>> getSupplies({
    required int page,
    String? search,
  });
  Future<Result<DentalSupply, AppException>> getSupply(String id);
  Future<Result<DentalSupply, AppException>> saveSupply(DentalSupply supply);
}

class RealDentalInventoryRepository implements DentalInventoryRepository {
  final DentalInventoryApi _api;
  RealDentalInventoryRepository(Dio dio) : _api = DentalInventoryApi(dio);

  @override
  Future<Result<PagedResult<DentalSupply>, AppException>> getSupplies({
    required int page,
    String? search,
  }) async {
    try {
      final response = await _api.getSupplies(page, 20, search: search);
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
  Future<Result<DentalSupply, AppException>> getSupply(String id) async {
    try {
      final response = await _api.getSupply(id);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<DentalSupply, AppException>> saveSupply(DentalSupply supply) async {
    try {
      final response = supply.id.isEmpty
          ? await _api.createSupply(supply)
          : await _api.updateSupply(supply.id, supply);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }
}

class MockDentalInventoryRepository implements DentalInventoryRepository {
  final List<DentalSupply> _supplies = [
    DentalSupply(id: '1', name: 'Composite Resin', sku: 'DEN-001', category: 'Restorative', unitType: 'Syringe', stockQuantity: 100, reorderLevel: 20, unitPriceMinor: 2500, currency: 'USD', batchNumber: 'BTH-2024-001', expiryDate: DateTime(2026, 12, 31), manufacturer: 'DentalMat Co', storageCondition: 'Room Temp'),
    DentalSupply(id: '2', name: 'Dental Anesthetic', sku: 'DEN-002', category: 'Anesthesia', unitType: 'Cartridge', stockQuantity: 200, reorderLevel: 50, unitPriceMinor: 1500, currency: 'USD', batchNumber: 'BTH-2024-002', expiryDate: DateTime(2025, 6, 30), manufacturer: 'SafeDent', storageCondition: 'Refrigerated'),
    DentalSupply(id: '3', name: 'Orthodontic Brackets', sku: 'DEN-003', category: 'Orthodontics', unitType: 'Box', stockQuantity: 50, reorderLevel: 10, unitPriceMinor: 4500, currency: 'USD', batchNumber: 'BTH-2024-003', expiryDate: DateTime(2027, 1, 1), manufacturer: 'BracketPro', storageCondition: 'Room Temp'),
    DentalSupply(id: '4', name: 'Dental X-Ray Film', sku: 'DEN-004', category: 'Radiology', unitType: 'Pack', stockQuantity: 80, reorderLevel: 15, unitPriceMinor: 1200, currency: 'USD', batchNumber: 'BTH-2024-004', expiryDate: DateTime(2025, 9, 30), manufacturer: 'RayTech', storageCondition: 'Cool Dry Place'),
    DentalSupply(id: '5', name: 'Dental Gloves (M)', sku: 'DEN-005', category: 'Consumables', unitType: 'Box', stockQuantity: 500, reorderLevel: 100, unitPriceMinor: 800, currency: 'USD', batchNumber: 'BTH-2024-005', expiryDate: DateTime(2026, 8, 31), manufacturer: 'SafeFirst', storageCondition: 'Room Temp'),
    DentalSupply(id: '6', name: 'Endodontic Files', sku: 'DEN-006', category: 'Endodontics', unitType: 'Kit', stockQuantity: 30, reorderLevel: 5, unitPriceMinor: 3500, currency: 'USD', batchNumber: 'BTH-2024-006', expiryDate: DateTime(2028, 3, 15), manufacturer: 'RootPro', storageCondition: 'Room Temp'),
    DentalSupply(id: '7', name: 'Dental Cements', sku: 'DEN-007', category: 'Restorative', unitType: 'Bottle', stockQuantity: 60, reorderLevel: 10, unitPriceMinor: 1800, currency: 'USD', batchNumber: 'BTH-2024-007', expiryDate: DateTime(2025, 12, 31), manufacturer: 'DentalMat Co', storageCondition: 'Room Temp'),
    DentalSupply(id: '8', name: 'Surgical Suction Tips', sku: 'DEN-008', category: 'Surgical', unitType: 'Pack', stockQuantity: 150, reorderLevel: 30, unitPriceMinor: 2200, currency: 'USD', batchNumber: 'BTH-2024-008', expiryDate: DateTime(2026, 5, 31), manufacturer: 'SurgiDent', storageCondition: 'Sterile'),
    DentalSupply(id: '9', name: 'Impression Material', sku: 'DEN-009', category: 'Prosthodontics', unitType: 'Jar', stockQuantity: 40, reorderLevel: 8, unitPriceMinor: 3200, currency: 'USD', batchNumber: 'BTH-2024-009', expiryDate: DateTime(2025, 11, 30), manufacturer: 'ImpressPro', storageCondition: 'Room Temp'),
    DentalSupply(id: '10', name: 'Dental Burs Set', sku: 'DEN-010', category: 'Instruments', unitType: 'Set', stockQuantity: 25, reorderLevel: 5, unitPriceMinor: 5500, currency: 'USD', batchNumber: 'BTH-2024-010', expiryDate: DateTime(2029, 1, 1), manufacturer: 'BurstPro', storageCondition: 'Sterile'),
  ];

  @override
  Future<Result<PagedResult<DentalSupply>, AppException>> getSupplies({
    required int page,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    var filtered = _supplies;
    if (search != null && search.trim().isNotEmpty) {
      final query = search.trim().toLowerCase();
      filtered = _supplies.where((s) =>
        s.name.toLowerCase().contains(query) ||
        s.sku.toLowerCase().contains(query) ||
        s.category.toLowerCase().contains(query)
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
  Future<Result<DentalSupply, AppException>> getSupply(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _supplies.indexWhere((s) => s.id == id);
    if (index == -1) return const Failure(AppException.notFound());
    return Success(_supplies[index]);
  }

  @override
  Future<Result<DentalSupply, AppException>> saveSupply(DentalSupply supply) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (supply.id.isEmpty) {
      final newSupply = supply.copyWith(id: '${_supplies.length + 1}');
      _supplies.insert(0, newSupply);
      return Success(newSupply);
    }
    final index = _supplies.indexWhere((s) => s.id == supply.id);
    if (index == -1) return const Failure(AppException.notFound());
    _supplies[index] = supply;
    return Success(supply);
  }
}

@Riverpod(keepAlive: true)
DentalInventoryRepository dentalInventoryRepository(DentalInventoryRepositoryRef ref) {
  if (Env.isMock) return MockDentalInventoryRepository();
  return RealDentalInventoryRepository(ref.read(dioProvider));
}

