// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Transaction _$TransactionFromJson(Map<String, dynamic> json) => _Transaction(
  id: json['id'] as String,
  date: DateTime.parse(json['date'] as String),
  amount: (json['amount'] as num).toDouble(),
  description: json['description'] as String,
  category: $enumDecode(_$CategoryEnumMap, json['category']),
  sourceAccount: $enumDecode(_$AccountEnumMap, json['sourceAccount']),
  sourceFilename: json['sourceFilename'] as String,
  subcategory:
      $enumDecodeNullable(_$SubcategoryEnumMap, json['subcategory']) ??
      Subcategory.unknown,
  excludeFromOverview: json['excludeFromOverview'] as bool? ?? false,
  rawCsvData: json['rawCsvData'] as String?,
  projectId: json['projectId'] as String?,
);

Map<String, dynamic> _$TransactionToJson(_Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date.toIso8601String(),
      'amount': instance.amount,
      'description': instance.description,
      'category': _$CategoryEnumMap[instance.category]!,
      'sourceAccount': _$AccountEnumMap[instance.sourceAccount]!,
      'sourceFilename': instance.sourceFilename,
      'subcategory': _$SubcategoryEnumMap[instance.subcategory]!,
      'excludeFromOverview': instance.excludeFromOverview,
      'rawCsvData': instance.rawCsvData,
      'projectId': instance.projectId,
    };

const _$CategoryEnumMap = {
  Category.housing: 'housing',
  Category.food: 'food',
  Category.shopping: 'shopping',
  Category.entertainment: 'entertainment',
  Category.health: 'health',
  Category.fees: 'fees',
  Category.transport: 'transport',
  Category.income: 'income',
  Category.other: 'other',
};

const _$AccountEnumMap = {
  Account.jimPersonkonto: 'jimPersonkonto',
  Account.jimSparkonto: 'jimSparkonto',
  Account.louisePersonkonto: 'louisePersonkonto',
  Account.louiseSparkonto: 'louiseSparkonto',
  Account.louiseVardagskonto: 'louiseVardagskonto',
  Account.gemensamt: 'gemensamt',
  Account.gemensamtSpar: 'gemensamtSpar',
  Account.sasMastercard: 'sasMastercard',
  Account.carPay: 'carPay',
  Account.unknown: 'unknown',
};

const _$SubcategoryEnumMap = {
  Subcategory.brfFee: 'brfFee',
  Subcategory.mortgage: 'mortgage',
  Subcategory.electricity: 'electricity',
  Subcategory.homeInsurance: 'homeInsurance',
  Subcategory.security: 'security',
  Subcategory.broadband: 'broadband',
  Subcategory.cleaning: 'cleaning',
  Subcategory.kitchenRenovation: 'kitchenRenovation',
  Subcategory.renovation: 'renovation',
  Subcategory.groceries: 'groceries',
  Subcategory.restaurant: 'restaurant',
  Subcategory.lunch: 'lunch',
  Subcategory.takeaway: 'takeaway',
  Subcategory.alcohol: 'alcohol',
  Subcategory.coffee: 'coffee',
  Subcategory.clothes: 'clothes',
  Subcategory.electronics: 'electronics',
  Subcategory.furniture: 'furniture',
  Subcategory.gifts: 'gifts',
  Subcategory.decor: 'decor',
  Subcategory.beauty: 'beauty',
  Subcategory.tools: 'tools',
  Subcategory.baby: 'baby',
  Subcategory.travel: 'travel',
  Subcategory.hobby: 'hobby',
  Subcategory.boardGamesBooksAndToys: 'boardGamesBooksAndToys',
  Subcategory.newspapers: 'newspapers',
  Subcategory.streamingAndPrenumerations: 'streamingAndPrenumerations',
  Subcategory.snuff: 'snuff',
  Subcategory.videoGames: 'videoGames',
  Subcategory.gym: 'gym',
  Subcategory.pharmacy: 'pharmacy',
  Subcategory.doctor: 'doctor',
  Subcategory.supplements: 'supplements',
  Subcategory.bankFees: 'bankFees',
  Subcategory.tax: 'tax',
  Subcategory.csn: 'csn',
  Subcategory.jimHolding: 'jimHolding',
  Subcategory.taxi: 'taxi',
  Subcategory.publicTransport: 'publicTransport',
  Subcategory.car: 'car',
  Subcategory.fuel: 'fuel',
  Subcategory.parking: 'parking',
  Subcategory.congestionTax: 'congestionTax',
  Subcategory.salary: 'salary',
  Subcategory.interest: 'interest',
  Subcategory.loan: 'loan',
  Subcategory.childBenefit: 'childBenefit',
  Subcategory.parentalBenefit: 'parentalBenefit',
  Subcategory.personalInsurance: 'personalInsurance',
  Subcategory.godfather: 'godfather',
  Subcategory.mobileSubscription: 'mobileSubscription',
  Subcategory.unknown: 'unknown',
  Subcategory.other: 'other',
};
