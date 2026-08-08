class PayrollEntry {
  final String id;
  final String name;
  final String salary;
  final String subtitle;
  final String status;

  const PayrollEntry({
    required this.id,
    required this.name,
    required this.salary,
    required this.subtitle,
    required this.status,
  });

  factory PayrollEntry.fromJson(Map<String, dynamic> json) {
    return PayrollEntry(
      id: json['id'] as String,
      name: json['name'] as String,
      salary: json['salary'] as String,
      subtitle: json['subtitle'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'salary': salary,
    'subtitle': subtitle,
    'status': status,
  };

  PayrollEntry copyWith({
    String? id,
    String? name,
    String? salary,
    String? subtitle,
    String? status,
  }) {
    return PayrollEntry(
      id: id ?? this.id,
      name: name ?? this.name,
      salary: salary ?? this.salary,
      subtitle: subtitle ?? this.subtitle,
      status: status ?? this.status,
    );
  }
}
