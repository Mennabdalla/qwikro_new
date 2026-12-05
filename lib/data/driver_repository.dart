import 'package:flutter/foundation.dart';

import '../models/ledger_entry.dart';
import '../models/order.dart';

/// Swap [MockDriverRepository] for an API-backed implementation later;
/// screens only depend on this interface.
abstract class DriverRepository {
  /// Fires whenever orders change (created / delivered) so lists can refresh.
  Listenable get changes;

  Future<List<Order>> orders();
  Future<Order?> order(String id);
  Future<Order> addOrder({
    required String customer,
    required String phone,
    required String address,
    required int value,
    required int fee,
    required String payment,
  });
  Future<void> markDelivered(String id);
  Future<List<LedgerEntry>> ledger();
  Future<LedgerEntry?> ledgerEntry(String id);
}

class _Changes extends ChangeNotifier {
  void ping() => notifyListeners();
}

class MockDriverRepository implements DriverRepository {
  final _Changes _changes = _Changes();

  @override
  Listenable get changes => _changes;

  final List<Order> _orders = [
    const Order(
      id: 'P-2011',
      customer: 'Mona Zaki',
      phone: '+20 100 000 0000',
      address: '12 El-Nozha St, Heliopolis, Cairo',
      status: OrderStatus.outForDelivery,
      value: 480,
      fee: 45,
    ),
    const Order(
      id: 'P-2012',
      customer: 'Youssef Ahmed',
      phone: '+20 100 000 0001',
      address: '77 Golf St, New Cairo',
      status: OrderStatus.created,
      value: 300,
      fee: 30,
    ),
  ];

  static const _ledger = [
    LedgerEntry(id: '#1042', customer: 'Sara Mohamed', amount: 285, method: 'Cash', status: 'Cash With Driver'),
    LedgerEntry(id: '#1041', customer: 'Omar Khaled', amount: 420, method: 'Cash', status: 'Handed Over'),
    LedgerEntry(id: '#1040', customer: 'Laila Hassan', amount: 150, method: 'E-Pay', status: 'E-Pay'),
    LedgerEntry(id: '#1039', customer: 'Ahmed Samy', amount: 310, method: 'Cash', status: 'Cash With Driver'),
    LedgerEntry(id: '#1038', customer: 'Nour Ali', amount: 95, method: 'E-Pay', status: 'E-Pay'),
  ];

  Future<T> _delay<T>(T v) =>
      Future.delayed(const Duration(milliseconds: 900), () => v);

  @override
  Future<List<Order>> orders() => _delay(List.unmodifiable(_orders));

  @override
  Future<Order?> order(String id) async {
    for (final o in _orders) {
      if (o.id == id) return o;
    }
    return null;
  }

  @override
  Future<Order> addOrder({
    required String customer,
    required String phone,
    required String address,
    required int value,
    required int fee,
    required String payment,
  }) async {
    final o = Order(
      id: 'P-${2013 + _orders.length - 2}',
      customer: customer.isEmpty ? 'New Customer' : customer,
      phone: phone,
      address: address.isEmpty ? 'Cairo' : address,
      status: OrderStatus.created,
      value: value,
      fee: fee,
      payment: payment,
    );
    _orders.add(o);
    _changes.ping();
    return o;
  }

  @override
  Future<void> markDelivered(String id) async {
    final i = _orders.indexWhere((o) => o.id == id);
    if (i < 0) return;
    _orders[i] = _orders[i].copyWith(status: OrderStatus.delivered);
    _changes.ping();
  }

  @override
  Future<List<LedgerEntry>> ledger() => _delay(_ledger);

  @override
  Future<LedgerEntry?> ledgerEntry(String id) async {
    for (final e in _ledger) {
      if (e.id == id) return e;
    }
    return null;
  }
}

final DriverRepository driverRepo = MockDriverRepository();
