class BankAccount {
  // Todo
    final int _accountId;
    final String _accountOwner;
    double _balance = 0;

    BankAccount(this._accountId , this._accountOwner);

    // getter : getting the current amount
    double get balance => _balance;

    void withdraw (double amount) {
      if (amount <= 0) {
        throw Exception('The withdraw amount must be positive!');
      } else if ( _balance < amount) {
        throw Exception('Insufficient balance for withdrawal!');
      } else {
        _balance -= amount;
      }
    }

    void credit (double amount) {
      if (amount <= 0) {
        throw Exception('The Credit amount must be positive!');
      } else {
        _balance += amount;
      }
    }

    // use for bug
    @override
    String toString() => 'Account ID: $_accountId, Owner: $_accountOwner, Balance: \$$_balance';
}

class Bank {
  // Todo
    final String _name;
    final Map<int, BankAccount> _accounts = {};

    Bank({required String name}) : _name = name;

    // getter 
    String get name => _name;

    BankAccount createAccount (int accountId, String accountOwner) {
      if (_accounts.containsKey(accountId)) {
        throw Exception('Account with ID ${accountId} already exists!');
      } else  {
        var newAccount = BankAccount( accountId, accountOwner);
        _accounts[accountId] = newAccount;
        return newAccount;
      }
    }
    
}
 
void main() {

  Bank myBank = Bank(name: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(90, 'Ronan');

  print(ronanAccount.balance); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }

}
