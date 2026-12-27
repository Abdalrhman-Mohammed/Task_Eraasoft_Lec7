class BankAccount {
  String _accountHolder;
  String _accountNumber;
  double _balance;

  BankAccount(this._accountHolder, this._accountNumber, this._balance);

  String get accountHolder => _accountHolder;
  String get accountNumber => _accountNumber;
  double get balance => _balance;

  set accountHolder(String newName) {
    if (newName.trim().isNotEmpty) {
      _accountHolder = newName;
    } else {
      print('Error: Account holder name cannot be empty.');
    }
  }

  void deposit(double amount) {
    if (amount <= 0) {
      print('Error: Deposit amount must be greater than zero.');
      return;
    }
    _balance += amount;
    print('Deposited $amount. New balance: $_balance');
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print('Error: Withdrawal amount must be greater than zero.');
      return;
    }
    if (amount > _balance) {
      print('Error: Insufficient balance. Current balance: $_balance');
      return;
    }
    _balance -= amount;
    print('Withdrew $amount. Remaining balance: $_balance');
  }
}

void main() {
  BankAccount account = BankAccount(
    'Abdelrahman',
    'ACC-1001',
    1000.0,
  );

  print('Account Holder: ${account.accountHolder}');
  print('Balance: ${account.balance}');

  account.deposit(500);
  account.deposit(-100);

  account.withdraw(300);
  account.withdraw(2000);
  account.withdraw(0);

  account.accountHolder = 'Abdelrahman Mohammed';
  print('Updated Holder: ${account.accountHolder}');
}