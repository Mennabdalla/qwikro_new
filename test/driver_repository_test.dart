import 'package:flutter_test/flutter_test.dart';
import 'package:qwikro/data/driver_repository.dart';
import 'package:qwikro/models/order.dart';

void main() {
  group('MockDriverRepository', () {
    test('starts with two seeded orders', () async {
      final repo = MockDriverRepository();
      final orders = await repo.orders();
      expect(orders.map((o) => o.id), ['P-2011', 'P-2012']);
    });

    test('addOrder appends a Created order, assigns the next id and notifies', () async {
      final repo = MockDriverRepository();
      var pings = 0;
      repo.changes.addListener(() => pings++);

      final o = await repo.addOrder(
        customer: '',
        phone: '',
        address: '',
        value: 100,
        fee: 10,
        payment: 'Card',
      );

      expect(o.id, 'P-2013');
      expect(o.customer, 'New Customer');
      expect(o.address, 'Cairo');
      expect(o.status, OrderStatus.created);
      expect(o.total, 110);
      expect(pings, 1);
      expect((await repo.orders()).length, 3);
    });

    test('markDelivered updates the status and notifies', () async {
      final repo = MockDriverRepository();
      var pings = 0;
      repo.changes.addListener(() => pings++);

      await repo.markDelivered('P-2011');

      expect((await repo.order('P-2011'))!.status, OrderStatus.delivered);
      expect(pings, 1);
    });

    test('markDelivered on an unknown id does nothing', () async {
      final repo = MockDriverRepository();
      var pings = 0;
      repo.changes.addListener(() => pings++);

      await repo.markDelivered('nope');

      expect(pings, 0);
    });

    test('order() returns null for an unknown id', () async {
      expect(await MockDriverRepository().order('nope'), isNull);
    });

    test('ledgerEntry finds entries by id', () async {
      final repo = MockDriverRepository();
      final e = await repo.ledgerEntry('#1042');
      expect(e?.customer, 'Sara Mohamed');
      expect(await repo.ledgerEntry('#0000'), isNull);
    });
  });

  group('Order', () {
    test('total = value + fee and copyWith keeps other fields', () {
      const o = Order(
        id: 'X',
        customer: 'c',
        phone: 'p',
        address: 'a',
        status: OrderStatus.created,
        value: 300,
        fee: 30,
      );
      final d = o.copyWith(status: OrderStatus.delivered);
      expect(o.total, 330);
      expect(d.status, OrderStatus.delivered);
      expect(d.customer, 'c');
      expect(d.total, 330);
    });
  });
}
