class LedgerEntry {
  const LedgerEntry({
    required this.id,
    required this.customer,
    required this.amount,
    required this.method,
    required this.status,
  });

  final String id, customer, method, status; // method: Cash | E-Pay
  final int amount;
}
