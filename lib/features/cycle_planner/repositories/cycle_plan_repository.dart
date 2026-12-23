import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/cycle_plan.dart';

enum CycleRepositoryError { notAuthenticated, loadFailed, saveFailed, deleteFailed }

class CycleRepositoryException implements Exception {
  const CycleRepositoryException(this.error, [this.details]);

  final CycleRepositoryError error;
  final String? details;

  @override
  String toString() => 'CycleRepositoryException($error, $details)';
}

/// CRUD de planejamentos no Supabase. O isolamento por usuário é garantido
/// pelas políticas RLS (auth.uid() = user_id).
class CyclePlanRepository {
  CyclePlanRepository({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  static const String _plansTable = 'planejamentos_ciclo';
  static const String _itemsTable = 'planejamento_itens';

  String _requireUserId() {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw const CycleRepositoryException(CycleRepositoryError.notAuthenticated);
    }
    return userId;
  }

  /// Lista os planejamentos do usuário (mais recentes primeiro), com itens.
  Future<List<CyclePlan>> list() async {
    _requireUserId();
    try {
      final rows = await _client
          .from(_plansTable)
          .select('*, $_itemsTable(*)')
          .order('created_at', ascending: false);
      return rows
          .map<CyclePlan>((row) => CyclePlan.fromJson(row))
          .toList(growable: false);
    } on PostgrestException catch (e) {
      throw CycleRepositoryException(CycleRepositoryError.loadFailed, e.message);
    }
  }

  /// Cria (id nulo) ou atualiza (id presente) o plano e substitui seus itens.
  /// Obs.: não é transacional; para atomicidade total use uma função RPC.
  Future<CyclePlan> save(CyclePlan plan) async {
    final userId = _requireUserId();
    try {
      final planRow = await _client
          .from(_plansTable)
          .upsert(plan.toJson(userId: userId))
          .select()
          .single();
      final planId = planRow['id'] as String;

      await _client.from(_itemsTable).delete().eq('planejamento_id', planId);

      final rows = <Map<String, dynamic>>[
        for (var i = 0; i < plan.items.length; i++)
          plan.items[i].toJson(planId: planId, userId: userId, order: i),
      ];
      if (rows.isNotEmpty) {
        await _client.from(_itemsTable).insert(rows);
      }

      final saved = await _client
          .from(_plansTable)
          .select('*, $_itemsTable(*)')
          .eq('id', planId)
          .single();
      return CyclePlan.fromJson(saved);
    } on PostgrestException catch (e) {
      throw CycleRepositoryException(CycleRepositoryError.saveFailed, e.message);
    }
  }

  /// Exclui o plano (os itens saem por ON DELETE CASCADE).
  Future<void> delete(String planId) async {
    _requireUserId();
    try {
      await _client.from(_plansTable).delete().eq('id', planId);
    } on PostgrestException catch (e) {
      throw CycleRepositoryException(CycleRepositoryError.deleteFailed, e.message);
    }
  }
}
