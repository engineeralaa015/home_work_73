// Create a class BankAccount with a private field _balance.
// - Add a getter balance that returns the balance.
// - Add a setter balance that prevents setting it to a negative value (print 'Invalid balance' if attempted).
// - In main(), demonstrate creating an account, updating the balance, and trying to set a negative
// balance.
class BankAccount {
  double _balance = 0;

  double get balance => _balance;

  set balance(double value) {
    if (value < 0) {
      print('Invalid balance');
    } else {
      _balance = value;
    }
  }
}

void main() {
  BankAccount account = BankAccount();

  print('Initial balance: ${account.balance}');

  account.balance = 1000;
  print('Updated balance: ${account.balance}');

  account.balance = -100;
  print('Final balance: ${account.balance}');
}
