class PaymentService {
  static Future<bool> pay(double amount) async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      return true;
    } catch (_) {
      return false;
    }
  }
}
