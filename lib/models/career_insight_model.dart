class CareerInsightModel {
  final String title;

  final String juniorSalary;

  final String midSalary;

  final String seniorSalary;

  final String marketDemand;

  final String futureGrowth;

  final List<String> companies;

  const CareerInsightModel({
    required this.title,
    required this.juniorSalary,
    required this.midSalary,
    required this.seniorSalary,
    required this.marketDemand,
    required this.futureGrowth,
    required this.companies,
  });

  factory CareerInsightModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return CareerInsightModel(
      title: map["title"],
      juniorSalary: map["juniorSalary"],
      midSalary: map["midSalary"],
      seniorSalary: map["seniorSalary"],
      marketDemand: map["marketDemand"],
      futureGrowth: map["futureGrowth"],
      companies: List<String>.from(
        map["companies"] ?? [],
      ),
    );
  }
}
