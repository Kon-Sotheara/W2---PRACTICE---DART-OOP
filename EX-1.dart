enum Skill { FLUTTER, DART, OTHER }

class Address {
  final String _street;
  final String _city;
  final String _zipCode;

  Address(this._street, this._city, this._zipCode);

  // getter : use for get the private attribute
  String get street => _street;
  String get city => _city;
  String get zipCode => _zipCode;

}

class Employee {
  final String _name;
  final double _baseSalary;
  final List<Skill> _skills;
  final Address _address;
  final int _yearsOfExperience;

  Employee(this._name, this._baseSalary, this._address, this._skills, this._yearsOfExperience);

  Employee.mobileDeveloper (String name, double baseSalary, Address address, int yearsOfExperience)
    : this._name = name,
      this._baseSalary = baseSalary,
      this._address = address,
      this._skills = [Skill.FLUTTER , Skill.DART],
      this._yearsOfExperience = yearsOfExperience;

  // getter 
  String get name => _name;
  double get baseSalary => _baseSalary;
  List<Skill> get skills => List.unmodifiable(_skills);
  Address get address => _address;
  int get yearsOfExperience => _yearsOfExperience;

  double computeSalary () {
    double total = baseSalary + (yearsOfExperience * 2000);

    for (var skill in _skills) {
      switch (skill) {
        case Skill.FLUTTER :
           total += 5000;
        case Skill.DART :
          total += 3000;
        case Skill.OTHER :
          total += 2000;
      }
    }
    return total;
  }

  void printDetails() {
    // print('Employee: $name, Base Salary: \$${baseSalary}');
    print('Employee name : $name');
    print('Base Salary: \$${baseSalary}');
    print('Year of Experience: $yearsOfExperience');
    print('Skill : ${skills.map((s) => s.name).join(" , ")}');
    print('Address : street ${address.street}, city ${address.city}, zipCode ${address.zipCode}');
    print('Compute Salary : \$${computeSalary()}\n');
  }
}

void main() {
  var address = Address('Hanna', 'Tokyo', '200');
  var emp1 = Employee('Sokea', 40000, address, [Skill.OTHER], 2);

  emp1.printDetails();

  var address1 = Address('kiko', 'Tokyo', '300');
  var emp2 = Employee.mobileDeveloper('Ronan', 45000, address1, 4);
  emp2.printDetails();
}