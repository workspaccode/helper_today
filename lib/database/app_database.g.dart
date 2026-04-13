// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CategoriesTableTable extends CategoriesTable
    with TableInfo<$CategoriesTableTable, CategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('category'));
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
      'color', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0xFF00897B));
  static const VerificationMeta _monthlyLimitMeta =
      const VerificationMeta('monthlyLimit');
  @override
  late final GeneratedColumn<double> monthlyLimit = GeneratedColumn<double>(
      'monthly_limit', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _isDefaultMeta =
      const VerificationMeta('isDefault');
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
      'is_default', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_default" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _planTypeMeta =
      const VerificationMeta('planType');
  @override
  late final GeneratedColumn<String> planType = GeneratedColumn<String>(
      'plan_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('normal'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, icon, color, monthlyLimit, isDefault, planType];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<CategoryRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('monthly_limit')) {
      context.handle(
          _monthlyLimitMeta,
          monthlyLimit.isAcceptableOrUnknown(
              data['monthly_limit']!, _monthlyLimitMeta));
    }
    if (data.containsKey('is_default')) {
      context.handle(_isDefaultMeta,
          isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta));
    }
    if (data.containsKey('plan_type')) {
      context.handle(_planTypeMeta,
          planType.isAcceptableOrUnknown(data['plan_type']!, _planTypeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon'])!,
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color'])!,
      monthlyLimit: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}monthly_limit']),
      isDefault: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_default'])!,
      planType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plan_type'])!,
    );
  }

  @override
  $CategoriesTableTable createAlias(String alias) {
    return $CategoriesTableTable(attachedDatabase, alias);
  }
}

class CategoryRow extends DataClass implements Insertable<CategoryRow> {
  final int id;
  final String name;
  final String icon;
  final int color;
  final double? monthlyLimit;
  final bool isDefault;
  final String planType;
  const CategoryRow(
      {required this.id,
      required this.name,
      required this.icon,
      required this.color,
      this.monthlyLimit,
      required this.isDefault,
      required this.planType});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['icon'] = Variable<String>(icon);
    map['color'] = Variable<int>(color);
    if (!nullToAbsent || monthlyLimit != null) {
      map['monthly_limit'] = Variable<double>(monthlyLimit);
    }
    map['is_default'] = Variable<bool>(isDefault);
    map['plan_type'] = Variable<String>(planType);
    return map;
  }

  CategoriesTableCompanion toCompanion(bool nullToAbsent) {
    return CategoriesTableCompanion(
      id: Value(id),
      name: Value(name),
      icon: Value(icon),
      color: Value(color),
      monthlyLimit: monthlyLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(monthlyLimit),
      isDefault: Value(isDefault),
      planType: Value(planType),
    );
  }

  factory CategoryRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String>(json['icon']),
      color: serializer.fromJson<int>(json['color']),
      monthlyLimit: serializer.fromJson<double?>(json['monthlyLimit']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      planType: serializer.fromJson<String>(json['planType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String>(icon),
      'color': serializer.toJson<int>(color),
      'monthlyLimit': serializer.toJson<double?>(monthlyLimit),
      'isDefault': serializer.toJson<bool>(isDefault),
      'planType': serializer.toJson<String>(planType),
    };
  }

  CategoryRow copyWith(
          {int? id,
          String? name,
          String? icon,
          int? color,
          Value<double?> monthlyLimit = const Value.absent(),
          bool? isDefault,
          String? planType}) =>
      CategoryRow(
        id: id ?? this.id,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        color: color ?? this.color,
        monthlyLimit:
            monthlyLimit.present ? monthlyLimit.value : this.monthlyLimit,
        isDefault: isDefault ?? this.isDefault,
        planType: planType ?? this.planType,
      );
  CategoryRow copyWithCompanion(CategoriesTableCompanion data) {
    return CategoryRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      color: data.color.present ? data.color.value : this.color,
      monthlyLimit: data.monthlyLimit.present
          ? data.monthlyLimit.value
          : this.monthlyLimit,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      planType: data.planType.present ? data.planType.value : this.planType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('monthlyLimit: $monthlyLimit, ')
          ..write('isDefault: $isDefault, ')
          ..write('planType: $planType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, icon, color, monthlyLimit, isDefault, planType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.color == this.color &&
          other.monthlyLimit == this.monthlyLimit &&
          other.isDefault == this.isDefault &&
          other.planType == this.planType);
}

class CategoriesTableCompanion extends UpdateCompanion<CategoryRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> icon;
  final Value<int> color;
  final Value<double?> monthlyLimit;
  final Value<bool> isDefault;
  final Value<String> planType;
  const CategoriesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.monthlyLimit = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.planType = const Value.absent(),
  });
  CategoriesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.monthlyLimit = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.planType = const Value.absent(),
  }) : name = Value(name);
  static Insertable<CategoryRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<int>? color,
    Expression<double>? monthlyLimit,
    Expression<bool>? isDefault,
    Expression<String>? planType,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
      if (monthlyLimit != null) 'monthly_limit': monthlyLimit,
      if (isDefault != null) 'is_default': isDefault,
      if (planType != null) 'plan_type': planType,
    });
  }

  CategoriesTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? icon,
      Value<int>? color,
      Value<double?>? monthlyLimit,
      Value<bool>? isDefault,
      Value<String>? planType}) {
    return CategoriesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      monthlyLimit: monthlyLimit ?? this.monthlyLimit,
      isDefault: isDefault ?? this.isDefault,
      planType: planType ?? this.planType,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (monthlyLimit.present) {
      map['monthly_limit'] = Variable<double>(monthlyLimit.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (planType.present) {
      map['plan_type'] = Variable<String>(planType.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('monthlyLimit: $monthlyLimit, ')
          ..write('isDefault: $isDefault, ')
          ..write('planType: $planType')
          ..write(')'))
        .toString();
  }
}

class $SmsRecordsTableTable extends SmsRecordsTable
    with TableInfo<$SmsRecordsTableTable, SmsRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SmsRecordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _senderMeta = const VerificationMeta('sender');
  @override
  late final GeneratedColumn<String> sender = GeneratedColumn<String>(
      'sender', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _receivedAtMeta =
      const VerificationMeta('receivedAt');
  @override
  late final GeneratedColumn<DateTime> receivedAt = GeneratedColumn<DateTime>(
      'received_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _bankNameMeta =
      const VerificationMeta('bankName');
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
      'bank_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isLinkedMeta =
      const VerificationMeta('isLinked');
  @override
  late final GeneratedColumn<bool> isLinked = GeneratedColumn<bool>(
      'is_linked', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_linked" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('SAR'));
  static const VerificationMeta _referenceNumberMeta =
      const VerificationMeta('referenceNumber');
  @override
  late final GeneratedColumn<String> referenceNumber = GeneratedColumn<String>(
      'reference_number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rawHashMeta =
      const VerificationMeta('rawHash');
  @override
  late final GeneratedColumn<String> rawHash = GeneratedColumn<String>(
      'raw_hash', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _parseStatusMeta =
      const VerificationMeta('parseStatus');
  @override
  late final GeneratedColumn<String> parseStatus = GeneratedColumn<String>(
      'parse_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('failed'));
  static const VerificationMeta _matchedOrderIdMeta =
      const VerificationMeta('matchedOrderId');
  @override
  late final GeneratedColumn<int> matchedOrderId = GeneratedColumn<int>(
      'matched_order_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        sender,
        body,
        amount,
        receivedAt,
        bankName,
        isLinked,
        currency,
        referenceNumber,
        rawHash,
        parseStatus,
        matchedOrderId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sms_records';
  @override
  VerificationContext validateIntegrity(Insertable<SmsRecordRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sender')) {
      context.handle(_senderMeta,
          sender.isAcceptableOrUnknown(data['sender']!, _senderMeta));
    } else if (isInserting) {
      context.missing(_senderMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    }
    if (data.containsKey('received_at')) {
      context.handle(
          _receivedAtMeta,
          receivedAt.isAcceptableOrUnknown(
              data['received_at']!, _receivedAtMeta));
    } else if (isInserting) {
      context.missing(_receivedAtMeta);
    }
    if (data.containsKey('bank_name')) {
      context.handle(_bankNameMeta,
          bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta));
    }
    if (data.containsKey('is_linked')) {
      context.handle(_isLinkedMeta,
          isLinked.isAcceptableOrUnknown(data['is_linked']!, _isLinkedMeta));
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('reference_number')) {
      context.handle(
          _referenceNumberMeta,
          referenceNumber.isAcceptableOrUnknown(
              data['reference_number']!, _referenceNumberMeta));
    }
    if (data.containsKey('raw_hash')) {
      context.handle(_rawHashMeta,
          rawHash.isAcceptableOrUnknown(data['raw_hash']!, _rawHashMeta));
    } else if (isInserting) {
      context.missing(_rawHashMeta);
    }
    if (data.containsKey('parse_status')) {
      context.handle(
          _parseStatusMeta,
          parseStatus.isAcceptableOrUnknown(
              data['parse_status']!, _parseStatusMeta));
    }
    if (data.containsKey('matched_order_id')) {
      context.handle(
          _matchedOrderIdMeta,
          matchedOrderId.isAcceptableOrUnknown(
              data['matched_order_id']!, _matchedOrderIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SmsRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SmsRecordRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sender: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount']),
      receivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}received_at'])!,
      bankName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bank_name']),
      isLinked: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_linked'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      referenceNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}reference_number']),
      rawHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}raw_hash'])!,
      parseStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}parse_status'])!,
      matchedOrderId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}matched_order_id']),
    );
  }

  @override
  $SmsRecordsTableTable createAlias(String alias) {
    return $SmsRecordsTableTable(attachedDatabase, alias);
  }
}

class SmsRecordRow extends DataClass implements Insertable<SmsRecordRow> {
  final int id;
  final String sender;
  final String body;
  final double? amount;
  final DateTime receivedAt;
  final String? bankName;
  final bool isLinked;
  final String currency;
  final String? referenceNumber;
  final String rawHash;
  final String parseStatus;
  final int? matchedOrderId;
  const SmsRecordRow(
      {required this.id,
      required this.sender,
      required this.body,
      this.amount,
      required this.receivedAt,
      this.bankName,
      required this.isLinked,
      required this.currency,
      this.referenceNumber,
      required this.rawHash,
      required this.parseStatus,
      this.matchedOrderId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sender'] = Variable<String>(sender);
    map['body'] = Variable<String>(body);
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    map['received_at'] = Variable<DateTime>(receivedAt);
    if (!nullToAbsent || bankName != null) {
      map['bank_name'] = Variable<String>(bankName);
    }
    map['is_linked'] = Variable<bool>(isLinked);
    map['currency'] = Variable<String>(currency);
    if (!nullToAbsent || referenceNumber != null) {
      map['reference_number'] = Variable<String>(referenceNumber);
    }
    map['raw_hash'] = Variable<String>(rawHash);
    map['parse_status'] = Variable<String>(parseStatus);
    if (!nullToAbsent || matchedOrderId != null) {
      map['matched_order_id'] = Variable<int>(matchedOrderId);
    }
    return map;
  }

  SmsRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return SmsRecordsTableCompanion(
      id: Value(id),
      sender: Value(sender),
      body: Value(body),
      amount:
          amount == null && nullToAbsent ? const Value.absent() : Value(amount),
      receivedAt: Value(receivedAt),
      bankName: bankName == null && nullToAbsent
          ? const Value.absent()
          : Value(bankName),
      isLinked: Value(isLinked),
      currency: Value(currency),
      referenceNumber: referenceNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceNumber),
      rawHash: Value(rawHash),
      parseStatus: Value(parseStatus),
      matchedOrderId: matchedOrderId == null && nullToAbsent
          ? const Value.absent()
          : Value(matchedOrderId),
    );
  }

  factory SmsRecordRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SmsRecordRow(
      id: serializer.fromJson<int>(json['id']),
      sender: serializer.fromJson<String>(json['sender']),
      body: serializer.fromJson<String>(json['body']),
      amount: serializer.fromJson<double?>(json['amount']),
      receivedAt: serializer.fromJson<DateTime>(json['receivedAt']),
      bankName: serializer.fromJson<String?>(json['bankName']),
      isLinked: serializer.fromJson<bool>(json['isLinked']),
      currency: serializer.fromJson<String>(json['currency']),
      referenceNumber: serializer.fromJson<String?>(json['referenceNumber']),
      rawHash: serializer.fromJson<String>(json['rawHash']),
      parseStatus: serializer.fromJson<String>(json['parseStatus']),
      matchedOrderId: serializer.fromJson<int?>(json['matchedOrderId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sender': serializer.toJson<String>(sender),
      'body': serializer.toJson<String>(body),
      'amount': serializer.toJson<double?>(amount),
      'receivedAt': serializer.toJson<DateTime>(receivedAt),
      'bankName': serializer.toJson<String?>(bankName),
      'isLinked': serializer.toJson<bool>(isLinked),
      'currency': serializer.toJson<String>(currency),
      'referenceNumber': serializer.toJson<String?>(referenceNumber),
      'rawHash': serializer.toJson<String>(rawHash),
      'parseStatus': serializer.toJson<String>(parseStatus),
      'matchedOrderId': serializer.toJson<int?>(matchedOrderId),
    };
  }

  SmsRecordRow copyWith(
          {int? id,
          String? sender,
          String? body,
          Value<double?> amount = const Value.absent(),
          DateTime? receivedAt,
          Value<String?> bankName = const Value.absent(),
          bool? isLinked,
          String? currency,
          Value<String?> referenceNumber = const Value.absent(),
          String? rawHash,
          String? parseStatus,
          Value<int?> matchedOrderId = const Value.absent()}) =>
      SmsRecordRow(
        id: id ?? this.id,
        sender: sender ?? this.sender,
        body: body ?? this.body,
        amount: amount.present ? amount.value : this.amount,
        receivedAt: receivedAt ?? this.receivedAt,
        bankName: bankName.present ? bankName.value : this.bankName,
        isLinked: isLinked ?? this.isLinked,
        currency: currency ?? this.currency,
        referenceNumber: referenceNumber.present
            ? referenceNumber.value
            : this.referenceNumber,
        rawHash: rawHash ?? this.rawHash,
        parseStatus: parseStatus ?? this.parseStatus,
        matchedOrderId:
            matchedOrderId.present ? matchedOrderId.value : this.matchedOrderId,
      );
  SmsRecordRow copyWithCompanion(SmsRecordsTableCompanion data) {
    return SmsRecordRow(
      id: data.id.present ? data.id.value : this.id,
      sender: data.sender.present ? data.sender.value : this.sender,
      body: data.body.present ? data.body.value : this.body,
      amount: data.amount.present ? data.amount.value : this.amount,
      receivedAt:
          data.receivedAt.present ? data.receivedAt.value : this.receivedAt,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      isLinked: data.isLinked.present ? data.isLinked.value : this.isLinked,
      currency: data.currency.present ? data.currency.value : this.currency,
      referenceNumber: data.referenceNumber.present
          ? data.referenceNumber.value
          : this.referenceNumber,
      rawHash: data.rawHash.present ? data.rawHash.value : this.rawHash,
      parseStatus:
          data.parseStatus.present ? data.parseStatus.value : this.parseStatus,
      matchedOrderId: data.matchedOrderId.present
          ? data.matchedOrderId.value
          : this.matchedOrderId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SmsRecordRow(')
          ..write('id: $id, ')
          ..write('sender: $sender, ')
          ..write('body: $body, ')
          ..write('amount: $amount, ')
          ..write('receivedAt: $receivedAt, ')
          ..write('bankName: $bankName, ')
          ..write('isLinked: $isLinked, ')
          ..write('currency: $currency, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('rawHash: $rawHash, ')
          ..write('parseStatus: $parseStatus, ')
          ..write('matchedOrderId: $matchedOrderId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      sender,
      body,
      amount,
      receivedAt,
      bankName,
      isLinked,
      currency,
      referenceNumber,
      rawHash,
      parseStatus,
      matchedOrderId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SmsRecordRow &&
          other.id == this.id &&
          other.sender == this.sender &&
          other.body == this.body &&
          other.amount == this.amount &&
          other.receivedAt == this.receivedAt &&
          other.bankName == this.bankName &&
          other.isLinked == this.isLinked &&
          other.currency == this.currency &&
          other.referenceNumber == this.referenceNumber &&
          other.rawHash == this.rawHash &&
          other.parseStatus == this.parseStatus &&
          other.matchedOrderId == this.matchedOrderId);
}

class SmsRecordsTableCompanion extends UpdateCompanion<SmsRecordRow> {
  final Value<int> id;
  final Value<String> sender;
  final Value<String> body;
  final Value<double?> amount;
  final Value<DateTime> receivedAt;
  final Value<String?> bankName;
  final Value<bool> isLinked;
  final Value<String> currency;
  final Value<String?> referenceNumber;
  final Value<String> rawHash;
  final Value<String> parseStatus;
  final Value<int?> matchedOrderId;
  const SmsRecordsTableCompanion({
    this.id = const Value.absent(),
    this.sender = const Value.absent(),
    this.body = const Value.absent(),
    this.amount = const Value.absent(),
    this.receivedAt = const Value.absent(),
    this.bankName = const Value.absent(),
    this.isLinked = const Value.absent(),
    this.currency = const Value.absent(),
    this.referenceNumber = const Value.absent(),
    this.rawHash = const Value.absent(),
    this.parseStatus = const Value.absent(),
    this.matchedOrderId = const Value.absent(),
  });
  SmsRecordsTableCompanion.insert({
    this.id = const Value.absent(),
    required String sender,
    required String body,
    this.amount = const Value.absent(),
    required DateTime receivedAt,
    this.bankName = const Value.absent(),
    this.isLinked = const Value.absent(),
    this.currency = const Value.absent(),
    this.referenceNumber = const Value.absent(),
    required String rawHash,
    this.parseStatus = const Value.absent(),
    this.matchedOrderId = const Value.absent(),
  })  : sender = Value(sender),
        body = Value(body),
        receivedAt = Value(receivedAt),
        rawHash = Value(rawHash);
  static Insertable<SmsRecordRow> custom({
    Expression<int>? id,
    Expression<String>? sender,
    Expression<String>? body,
    Expression<double>? amount,
    Expression<DateTime>? receivedAt,
    Expression<String>? bankName,
    Expression<bool>? isLinked,
    Expression<String>? currency,
    Expression<String>? referenceNumber,
    Expression<String>? rawHash,
    Expression<String>? parseStatus,
    Expression<int>? matchedOrderId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sender != null) 'sender': sender,
      if (body != null) 'body': body,
      if (amount != null) 'amount': amount,
      if (receivedAt != null) 'received_at': receivedAt,
      if (bankName != null) 'bank_name': bankName,
      if (isLinked != null) 'is_linked': isLinked,
      if (currency != null) 'currency': currency,
      if (referenceNumber != null) 'reference_number': referenceNumber,
      if (rawHash != null) 'raw_hash': rawHash,
      if (parseStatus != null) 'parse_status': parseStatus,
      if (matchedOrderId != null) 'matched_order_id': matchedOrderId,
    });
  }

  SmsRecordsTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? sender,
      Value<String>? body,
      Value<double?>? amount,
      Value<DateTime>? receivedAt,
      Value<String?>? bankName,
      Value<bool>? isLinked,
      Value<String>? currency,
      Value<String?>? referenceNumber,
      Value<String>? rawHash,
      Value<String>? parseStatus,
      Value<int?>? matchedOrderId}) {
    return SmsRecordsTableCompanion(
      id: id ?? this.id,
      sender: sender ?? this.sender,
      body: body ?? this.body,
      amount: amount ?? this.amount,
      receivedAt: receivedAt ?? this.receivedAt,
      bankName: bankName ?? this.bankName,
      isLinked: isLinked ?? this.isLinked,
      currency: currency ?? this.currency,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      rawHash: rawHash ?? this.rawHash,
      parseStatus: parseStatus ?? this.parseStatus,
      matchedOrderId: matchedOrderId ?? this.matchedOrderId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sender.present) {
      map['sender'] = Variable<String>(sender.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (receivedAt.present) {
      map['received_at'] = Variable<DateTime>(receivedAt.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (isLinked.present) {
      map['is_linked'] = Variable<bool>(isLinked.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (referenceNumber.present) {
      map['reference_number'] = Variable<String>(referenceNumber.value);
    }
    if (rawHash.present) {
      map['raw_hash'] = Variable<String>(rawHash.value);
    }
    if (parseStatus.present) {
      map['parse_status'] = Variable<String>(parseStatus.value);
    }
    if (matchedOrderId.present) {
      map['matched_order_id'] = Variable<int>(matchedOrderId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SmsRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('sender: $sender, ')
          ..write('body: $body, ')
          ..write('amount: $amount, ')
          ..write('receivedAt: $receivedAt, ')
          ..write('bankName: $bankName, ')
          ..write('isLinked: $isLinked, ')
          ..write('currency: $currency, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('rawHash: $rawHash, ')
          ..write('parseStatus: $parseStatus, ')
          ..write('matchedOrderId: $matchedOrderId')
          ..write(')'))
        .toString();
  }
}

class $OrdersTableTable extends OrdersTable
    with TableInfo<$OrdersTableTable, OrderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('SAR'));
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES categories (id) ON DELETE SET NULL'));
  static const VerificationMeta _smsIdMeta = const VerificationMeta('smsId');
  @override
  late final GeneratedColumn<int> smsId = GeneratedColumn<int>(
      'sms_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES sms_records (id) ON DELETE SET NULL'));
  static const VerificationMeta _planTypeMeta =
      const VerificationMeta('planType');
  @override
  late final GeneratedColumn<String> planType = GeneratedColumn<String>(
      'plan_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('normal'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        amount,
        currency,
        dueDate,
        status,
        categoryId,
        smsId,
        planType,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(Insertable<OrderRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('sms_id')) {
      context.handle(
          _smsIdMeta, smsId.isAcceptableOrUnknown(data['sms_id']!, _smsIdMeta));
    }
    if (data.containsKey('plan_type')) {
      context.handle(_planTypeMeta,
          planType.isAcceptableOrUnknown(data['plan_type']!, _planTypeMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id']),
      smsId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sms_id']),
      planType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plan_type'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $OrdersTableTable createAlias(String alias) {
    return $OrdersTableTable(attachedDatabase, alias);
  }
}

class OrderRow extends DataClass implements Insertable<OrderRow> {
  final int id;
  final String title;
  final double amount;
  final String currency;
  final DateTime dueDate;
  final String status;
  final int? categoryId;
  final int? smsId;
  final String planType;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const OrderRow(
      {required this.id,
      required this.title,
      required this.amount,
      required this.currency,
      required this.dueDate,
      required this.status,
      this.categoryId,
      this.smsId,
      required this.planType,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['amount'] = Variable<double>(amount);
    map['currency'] = Variable<String>(currency);
    map['due_date'] = Variable<DateTime>(dueDate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    if (!nullToAbsent || smsId != null) {
      map['sms_id'] = Variable<int>(smsId);
    }
    map['plan_type'] = Variable<String>(planType);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  OrdersTableCompanion toCompanion(bool nullToAbsent) {
    return OrdersTableCompanion(
      id: Value(id),
      title: Value(title),
      amount: Value(amount),
      currency: Value(currency),
      dueDate: Value(dueDate),
      status: Value(status),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      smsId:
          smsId == null && nullToAbsent ? const Value.absent() : Value(smsId),
      planType: Value(planType),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory OrderRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      amount: serializer.fromJson<double>(json['amount']),
      currency: serializer.fromJson<String>(json['currency']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      status: serializer.fromJson<String>(json['status']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      smsId: serializer.fromJson<int?>(json['smsId']),
      planType: serializer.fromJson<String>(json['planType']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'amount': serializer.toJson<double>(amount),
      'currency': serializer.toJson<String>(currency),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'status': serializer.toJson<String>(status),
      'categoryId': serializer.toJson<int?>(categoryId),
      'smsId': serializer.toJson<int?>(smsId),
      'planType': serializer.toJson<String>(planType),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  OrderRow copyWith(
          {int? id,
          String? title,
          double? amount,
          String? currency,
          DateTime? dueDate,
          String? status,
          Value<int?> categoryId = const Value.absent(),
          Value<int?> smsId = const Value.absent(),
          String? planType,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      OrderRow(
        id: id ?? this.id,
        title: title ?? this.title,
        amount: amount ?? this.amount,
        currency: currency ?? this.currency,
        dueDate: dueDate ?? this.dueDate,
        status: status ?? this.status,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        smsId: smsId.present ? smsId.value : this.smsId,
        planType: planType ?? this.planType,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  OrderRow copyWithCompanion(OrdersTableCompanion data) {
    return OrderRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      amount: data.amount.present ? data.amount.value : this.amount,
      currency: data.currency.present ? data.currency.value : this.currency,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      status: data.status.present ? data.status.value : this.status,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      smsId: data.smsId.present ? data.smsId.value : this.smsId,
      planType: data.planType.present ? data.planType.value : this.planType,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('categoryId: $categoryId, ')
          ..write('smsId: $smsId, ')
          ..write('planType: $planType, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, amount, currency, dueDate, status,
      categoryId, smsId, planType, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.amount == this.amount &&
          other.currency == this.currency &&
          other.dueDate == this.dueDate &&
          other.status == this.status &&
          other.categoryId == this.categoryId &&
          other.smsId == this.smsId &&
          other.planType == this.planType &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class OrdersTableCompanion extends UpdateCompanion<OrderRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<double> amount;
  final Value<String> currency;
  final Value<DateTime> dueDate;
  final Value<String> status;
  final Value<int?> categoryId;
  final Value<int?> smsId;
  final Value<String> planType;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const OrdersTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.amount = const Value.absent(),
    this.currency = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.status = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.smsId = const Value.absent(),
    this.planType = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  OrdersTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required double amount,
    this.currency = const Value.absent(),
    required DateTime dueDate,
    this.status = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.smsId = const Value.absent(),
    this.planType = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : title = Value(title),
        amount = Value(amount),
        dueDate = Value(dueDate);
  static Insertable<OrderRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<double>? amount,
    Expression<String>? currency,
    Expression<DateTime>? dueDate,
    Expression<String>? status,
    Expression<int>? categoryId,
    Expression<int>? smsId,
    Expression<String>? planType,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (amount != null) 'amount': amount,
      if (currency != null) 'currency': currency,
      if (dueDate != null) 'due_date': dueDate,
      if (status != null) 'status': status,
      if (categoryId != null) 'category_id': categoryId,
      if (smsId != null) 'sms_id': smsId,
      if (planType != null) 'plan_type': planType,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  OrdersTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<double>? amount,
      Value<String>? currency,
      Value<DateTime>? dueDate,
      Value<String>? status,
      Value<int?>? categoryId,
      Value<int?>? smsId,
      Value<String>? planType,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return OrdersTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      categoryId: categoryId ?? this.categoryId,
      smsId: smsId ?? this.smsId,
      planType: planType ?? this.planType,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (smsId.present) {
      map['sms_id'] = Variable<int>(smsId.value);
    }
    if (planType.present) {
      map['plan_type'] = Variable<String>(planType.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdersTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('categoryId: $categoryId, ')
          ..write('smsId: $smsId, ')
          ..write('planType: $planType, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $InvoicesTableTable extends InvoicesTable
    with TableInfo<$InvoicesTableTable, InvoiceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvoicesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _orderIdMeta =
      const VerificationMeta('orderId');
  @override
  late final GeneratedColumn<int> orderId = GeneratedColumn<int>(
      'order_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES orders (id) ON DELETE CASCADE'));
  static const VerificationMeta _pdfPathMeta =
      const VerificationMeta('pdfPath');
  @override
  late final GeneratedColumn<String> pdfPath = GeneratedColumn<String>(
      'pdf_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _smsProofMeta =
      const VerificationMeta('smsProof');
  @override
  late final GeneratedColumn<String> smsProof = GeneratedColumn<String>(
      'sms_proof', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _totalAmountMeta =
      const VerificationMeta('totalAmount');
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
      'total_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('SAR'));
  static const VerificationMeta _invoiceNumberMeta =
      const VerificationMeta('invoiceNumber');
  @override
  late final GeneratedColumn<String> invoiceNumber = GeneratedColumn<String>(
      'invoice_number', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        orderId,
        pdfPath,
        createdAt,
        smsProof,
        totalAmount,
        currency,
        invoiceNumber
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invoices';
  @override
  VerificationContext validateIntegrity(Insertable<InvoiceRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('order_id')) {
      context.handle(_orderIdMeta,
          orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta));
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('pdf_path')) {
      context.handle(_pdfPathMeta,
          pdfPath.isAcceptableOrUnknown(data['pdf_path']!, _pdfPathMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('sms_proof')) {
      context.handle(_smsProofMeta,
          smsProof.isAcceptableOrUnknown(data['sms_proof']!, _smsProofMeta));
    }
    if (data.containsKey('total_amount')) {
      context.handle(
          _totalAmountMeta,
          totalAmount.isAcceptableOrUnknown(
              data['total_amount']!, _totalAmountMeta));
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('invoice_number')) {
      context.handle(
          _invoiceNumberMeta,
          invoiceNumber.isAcceptableOrUnknown(
              data['invoice_number']!, _invoiceNumberMeta));
    } else if (isInserting) {
      context.missing(_invoiceNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InvoiceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InvoiceRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      orderId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}order_id'])!,
      pdfPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pdf_path']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      smsProof: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sms_proof']),
      totalAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_amount'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      invoiceNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}invoice_number'])!,
    );
  }

  @override
  $InvoicesTableTable createAlias(String alias) {
    return $InvoicesTableTable(attachedDatabase, alias);
  }
}

class InvoiceRow extends DataClass implements Insertable<InvoiceRow> {
  final int id;
  final int orderId;
  final String? pdfPath;
  final DateTime createdAt;
  final String? smsProof;
  final double totalAmount;
  final String currency;
  final String invoiceNumber;
  const InvoiceRow(
      {required this.id,
      required this.orderId,
      this.pdfPath,
      required this.createdAt,
      this.smsProof,
      required this.totalAmount,
      required this.currency,
      required this.invoiceNumber});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['order_id'] = Variable<int>(orderId);
    if (!nullToAbsent || pdfPath != null) {
      map['pdf_path'] = Variable<String>(pdfPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || smsProof != null) {
      map['sms_proof'] = Variable<String>(smsProof);
    }
    map['total_amount'] = Variable<double>(totalAmount);
    map['currency'] = Variable<String>(currency);
    map['invoice_number'] = Variable<String>(invoiceNumber);
    return map;
  }

  InvoicesTableCompanion toCompanion(bool nullToAbsent) {
    return InvoicesTableCompanion(
      id: Value(id),
      orderId: Value(orderId),
      pdfPath: pdfPath == null && nullToAbsent
          ? const Value.absent()
          : Value(pdfPath),
      createdAt: Value(createdAt),
      smsProof: smsProof == null && nullToAbsent
          ? const Value.absent()
          : Value(smsProof),
      totalAmount: Value(totalAmount),
      currency: Value(currency),
      invoiceNumber: Value(invoiceNumber),
    );
  }

  factory InvoiceRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InvoiceRow(
      id: serializer.fromJson<int>(json['id']),
      orderId: serializer.fromJson<int>(json['orderId']),
      pdfPath: serializer.fromJson<String?>(json['pdfPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      smsProof: serializer.fromJson<String?>(json['smsProof']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      currency: serializer.fromJson<String>(json['currency']),
      invoiceNumber: serializer.fromJson<String>(json['invoiceNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'orderId': serializer.toJson<int>(orderId),
      'pdfPath': serializer.toJson<String?>(pdfPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'smsProof': serializer.toJson<String?>(smsProof),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'currency': serializer.toJson<String>(currency),
      'invoiceNumber': serializer.toJson<String>(invoiceNumber),
    };
  }

  InvoiceRow copyWith(
          {int? id,
          int? orderId,
          Value<String?> pdfPath = const Value.absent(),
          DateTime? createdAt,
          Value<String?> smsProof = const Value.absent(),
          double? totalAmount,
          String? currency,
          String? invoiceNumber}) =>
      InvoiceRow(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        pdfPath: pdfPath.present ? pdfPath.value : this.pdfPath,
        createdAt: createdAt ?? this.createdAt,
        smsProof: smsProof.present ? smsProof.value : this.smsProof,
        totalAmount: totalAmount ?? this.totalAmount,
        currency: currency ?? this.currency,
        invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      );
  InvoiceRow copyWithCompanion(InvoicesTableCompanion data) {
    return InvoiceRow(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      pdfPath: data.pdfPath.present ? data.pdfPath.value : this.pdfPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      smsProof: data.smsProof.present ? data.smsProof.value : this.smsProof,
      totalAmount:
          data.totalAmount.present ? data.totalAmount.value : this.totalAmount,
      currency: data.currency.present ? data.currency.value : this.currency,
      invoiceNumber: data.invoiceNumber.present
          ? data.invoiceNumber.value
          : this.invoiceNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InvoiceRow(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('pdfPath: $pdfPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('smsProof: $smsProof, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('currency: $currency, ')
          ..write('invoiceNumber: $invoiceNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, orderId, pdfPath, createdAt, smsProof,
      totalAmount, currency, invoiceNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InvoiceRow &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.pdfPath == this.pdfPath &&
          other.createdAt == this.createdAt &&
          other.smsProof == this.smsProof &&
          other.totalAmount == this.totalAmount &&
          other.currency == this.currency &&
          other.invoiceNumber == this.invoiceNumber);
}

class InvoicesTableCompanion extends UpdateCompanion<InvoiceRow> {
  final Value<int> id;
  final Value<int> orderId;
  final Value<String?> pdfPath;
  final Value<DateTime> createdAt;
  final Value<String?> smsProof;
  final Value<double> totalAmount;
  final Value<String> currency;
  final Value<String> invoiceNumber;
  const InvoicesTableCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.pdfPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.smsProof = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.currency = const Value.absent(),
    this.invoiceNumber = const Value.absent(),
  });
  InvoicesTableCompanion.insert({
    this.id = const Value.absent(),
    required int orderId,
    this.pdfPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.smsProof = const Value.absent(),
    required double totalAmount,
    this.currency = const Value.absent(),
    required String invoiceNumber,
  })  : orderId = Value(orderId),
        totalAmount = Value(totalAmount),
        invoiceNumber = Value(invoiceNumber);
  static Insertable<InvoiceRow> custom({
    Expression<int>? id,
    Expression<int>? orderId,
    Expression<String>? pdfPath,
    Expression<DateTime>? createdAt,
    Expression<String>? smsProof,
    Expression<double>? totalAmount,
    Expression<String>? currency,
    Expression<String>? invoiceNumber,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (pdfPath != null) 'pdf_path': pdfPath,
      if (createdAt != null) 'created_at': createdAt,
      if (smsProof != null) 'sms_proof': smsProof,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (currency != null) 'currency': currency,
      if (invoiceNumber != null) 'invoice_number': invoiceNumber,
    });
  }

  InvoicesTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? orderId,
      Value<String?>? pdfPath,
      Value<DateTime>? createdAt,
      Value<String?>? smsProof,
      Value<double>? totalAmount,
      Value<String>? currency,
      Value<String>? invoiceNumber}) {
    return InvoicesTableCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      pdfPath: pdfPath ?? this.pdfPath,
      createdAt: createdAt ?? this.createdAt,
      smsProof: smsProof ?? this.smsProof,
      totalAmount: totalAmount ?? this.totalAmount,
      currency: currency ?? this.currency,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<int>(orderId.value);
    }
    if (pdfPath.present) {
      map['pdf_path'] = Variable<String>(pdfPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (smsProof.present) {
      map['sms_proof'] = Variable<String>(smsProof.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (invoiceNumber.present) {
      map['invoice_number'] = Variable<String>(invoiceNumber.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvoicesTableCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('pdfPath: $pdfPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('smsProof: $smsProof, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('currency: $currency, ')
          ..write('invoiceNumber: $invoiceNumber')
          ..write(')'))
        .toString();
  }
}

class $UserPlansTableTable extends UserPlansTable
    with TableInfo<$UserPlansTableTable, UserPlanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPlansTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _planTypeMeta =
      const VerificationMeta('planType');
  @override
  late final GeneratedColumn<String> planType = GeneratedColumn<String>(
      'plan_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _monthlyBudgetMeta =
      const VerificationMeta('monthlyBudget');
  @override
  late final GeneratedColumn<double> monthlyBudget = GeneratedColumn<double>(
      'monthly_budget', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('SAR'));
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, planType, monthlyBudget, currency, startDate, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_plans';
  @override
  VerificationContext validateIntegrity(Insertable<UserPlanRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plan_type')) {
      context.handle(_planTypeMeta,
          planType.isAcceptableOrUnknown(data['plan_type']!, _planTypeMeta));
    } else if (isInserting) {
      context.missing(_planTypeMeta);
    }
    if (data.containsKey('monthly_budget')) {
      context.handle(
          _monthlyBudgetMeta,
          monthlyBudget.isAcceptableOrUnknown(
              data['monthly_budget']!, _monthlyBudgetMeta));
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserPlanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPlanRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      planType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}plan_type'])!,
      monthlyBudget: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}monthly_budget'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
    );
  }

  @override
  $UserPlansTableTable createAlias(String alias) {
    return $UserPlansTableTable(attachedDatabase, alias);
  }
}

class UserPlanRow extends DataClass implements Insertable<UserPlanRow> {
  final int id;
  final String planType;
  final double monthlyBudget;
  final String currency;
  final DateTime startDate;
  final bool isActive;
  const UserPlanRow(
      {required this.id,
      required this.planType,
      required this.monthlyBudget,
      required this.currency,
      required this.startDate,
      required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plan_type'] = Variable<String>(planType);
    map['monthly_budget'] = Variable<double>(monthlyBudget);
    map['currency'] = Variable<String>(currency);
    map['start_date'] = Variable<DateTime>(startDate);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  UserPlansTableCompanion toCompanion(bool nullToAbsent) {
    return UserPlansTableCompanion(
      id: Value(id),
      planType: Value(planType),
      monthlyBudget: Value(monthlyBudget),
      currency: Value(currency),
      startDate: Value(startDate),
      isActive: Value(isActive),
    );
  }

  factory UserPlanRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPlanRow(
      id: serializer.fromJson<int>(json['id']),
      planType: serializer.fromJson<String>(json['planType']),
      monthlyBudget: serializer.fromJson<double>(json['monthlyBudget']),
      currency: serializer.fromJson<String>(json['currency']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'planType': serializer.toJson<String>(planType),
      'monthlyBudget': serializer.toJson<double>(monthlyBudget),
      'currency': serializer.toJson<String>(currency),
      'startDate': serializer.toJson<DateTime>(startDate),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  UserPlanRow copyWith(
          {int? id,
          String? planType,
          double? monthlyBudget,
          String? currency,
          DateTime? startDate,
          bool? isActive}) =>
      UserPlanRow(
        id: id ?? this.id,
        planType: planType ?? this.planType,
        monthlyBudget: monthlyBudget ?? this.monthlyBudget,
        currency: currency ?? this.currency,
        startDate: startDate ?? this.startDate,
        isActive: isActive ?? this.isActive,
      );
  UserPlanRow copyWithCompanion(UserPlansTableCompanion data) {
    return UserPlanRow(
      id: data.id.present ? data.id.value : this.id,
      planType: data.planType.present ? data.planType.value : this.planType,
      monthlyBudget: data.monthlyBudget.present
          ? data.monthlyBudget.value
          : this.monthlyBudget,
      currency: data.currency.present ? data.currency.value : this.currency,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPlanRow(')
          ..write('id: $id, ')
          ..write('planType: $planType, ')
          ..write('monthlyBudget: $monthlyBudget, ')
          ..write('currency: $currency, ')
          ..write('startDate: $startDate, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, planType, monthlyBudget, currency, startDate, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPlanRow &&
          other.id == this.id &&
          other.planType == this.planType &&
          other.monthlyBudget == this.monthlyBudget &&
          other.currency == this.currency &&
          other.startDate == this.startDate &&
          other.isActive == this.isActive);
}

class UserPlansTableCompanion extends UpdateCompanion<UserPlanRow> {
  final Value<int> id;
  final Value<String> planType;
  final Value<double> monthlyBudget;
  final Value<String> currency;
  final Value<DateTime> startDate;
  final Value<bool> isActive;
  const UserPlansTableCompanion({
    this.id = const Value.absent(),
    this.planType = const Value.absent(),
    this.monthlyBudget = const Value.absent(),
    this.currency = const Value.absent(),
    this.startDate = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  UserPlansTableCompanion.insert({
    this.id = const Value.absent(),
    required String planType,
    this.monthlyBudget = const Value.absent(),
    this.currency = const Value.absent(),
    required DateTime startDate,
    this.isActive = const Value.absent(),
  })  : planType = Value(planType),
        startDate = Value(startDate);
  static Insertable<UserPlanRow> custom({
    Expression<int>? id,
    Expression<String>? planType,
    Expression<double>? monthlyBudget,
    Expression<String>? currency,
    Expression<DateTime>? startDate,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planType != null) 'plan_type': planType,
      if (monthlyBudget != null) 'monthly_budget': monthlyBudget,
      if (currency != null) 'currency': currency,
      if (startDate != null) 'start_date': startDate,
      if (isActive != null) 'is_active': isActive,
    });
  }

  UserPlansTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? planType,
      Value<double>? monthlyBudget,
      Value<String>? currency,
      Value<DateTime>? startDate,
      Value<bool>? isActive}) {
    return UserPlansTableCompanion(
      id: id ?? this.id,
      planType: planType ?? this.planType,
      monthlyBudget: monthlyBudget ?? this.monthlyBudget,
      currency: currency ?? this.currency,
      startDate: startDate ?? this.startDate,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (planType.present) {
      map['plan_type'] = Variable<String>(planType.value);
    }
    if (monthlyBudget.present) {
      map['monthly_budget'] = Variable<double>(monthlyBudget.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPlansTableCompanion(')
          ..write('id: $id, ')
          ..write('planType: $planType, ')
          ..write('monthlyBudget: $monthlyBudget, ')
          ..write('currency: $currency, ')
          ..write('startDate: $startDate, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $RecurringCommitmentsTableTable extends RecurringCommitmentsTable
    with TableInfo<$RecurringCommitmentsTableTable, RecurringCommitmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurringCommitmentsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('SAR'));
  @override
  late final GeneratedColumnWithTypeConverter<RecurrenceType, int>
      recurrenceType = GeneratedColumn<int>(
              'recurrence_type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<RecurrenceType>(
              $RecurringCommitmentsTableTable.$converterrecurrenceType);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _nextDueDateMeta =
      const VerificationMeta('nextDueDate');
  @override
  late final GeneratedColumn<DateTime> nextDueDate = GeneratedColumn<DateTime>(
      'next_due_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notifyBeforeMeta =
      const VerificationMeta('notifyBefore');
  @override
  late final GeneratedColumn<bool> notifyBefore = GeneratedColumn<bool>(
      'notify_before', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notify_before" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _notifyDaysBeforeMeta =
      const VerificationMeta('notifyDaysBefore');
  @override
  late final GeneratedColumn<int> notifyDaysBefore = GeneratedColumn<int>(
      'notify_days_before', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(2));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        amount,
        currency,
        recurrenceType,
        startDate,
        nextDueDate,
        status,
        categoryId,
        notes,
        notifyBefore,
        notifyDaysBefore,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_commitments';
  @override
  VerificationContext validateIntegrity(
      Insertable<RecurringCommitmentRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('next_due_date')) {
      context.handle(
          _nextDueDateMeta,
          nextDueDate.isAcceptableOrUnknown(
              data['next_due_date']!, _nextDueDateMeta));
    } else if (isInserting) {
      context.missing(_nextDueDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('notify_before')) {
      context.handle(
          _notifyBeforeMeta,
          notifyBefore.isAcceptableOrUnknown(
              data['notify_before']!, _notifyBeforeMeta));
    }
    if (data.containsKey('notify_days_before')) {
      context.handle(
          _notifyDaysBeforeMeta,
          notifyDaysBefore.isAcceptableOrUnknown(
              data['notify_days_before']!, _notifyDaysBeforeMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurringCommitmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringCommitmentRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      recurrenceType: $RecurringCommitmentsTableTable.$converterrecurrenceType
          .fromSql(attachedDatabase.typeMapping.read(
              DriftSqlType.int, data['${effectivePrefix}recurrence_type'])!),
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      nextDueDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}next_due_date'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      notifyBefore: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}notify_before'])!,
      notifyDaysBefore: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}notify_days_before'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $RecurringCommitmentsTableTable createAlias(String alias) {
    return $RecurringCommitmentsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RecurrenceType, int, int> $converterrecurrenceType =
      const EnumIndexConverter<RecurrenceType>(RecurrenceType.values);
}

class RecurringCommitmentRow extends DataClass
    implements Insertable<RecurringCommitmentRow> {
  final int id;
  final String title;
  final double amount;
  final String currency;
  final RecurrenceType recurrenceType;
  final DateTime startDate;
  final DateTime nextDueDate;
  final String status;
  final int? categoryId;
  final String? notes;
  final bool notifyBefore;
  final int notifyDaysBefore;
  final DateTime createdAt;
  final DateTime updatedAt;
  const RecurringCommitmentRow(
      {required this.id,
      required this.title,
      required this.amount,
      required this.currency,
      required this.recurrenceType,
      required this.startDate,
      required this.nextDueDate,
      required this.status,
      this.categoryId,
      this.notes,
      required this.notifyBefore,
      required this.notifyDaysBefore,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['amount'] = Variable<double>(amount);
    map['currency'] = Variable<String>(currency);
    {
      map['recurrence_type'] = Variable<int>($RecurringCommitmentsTableTable
          .$converterrecurrenceType
          .toSql(recurrenceType));
    }
    map['start_date'] = Variable<DateTime>(startDate);
    map['next_due_date'] = Variable<DateTime>(nextDueDate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['notify_before'] = Variable<bool>(notifyBefore);
    map['notify_days_before'] = Variable<int>(notifyDaysBefore);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RecurringCommitmentsTableCompanion toCompanion(bool nullToAbsent) {
    return RecurringCommitmentsTableCompanion(
      id: Value(id),
      title: Value(title),
      amount: Value(amount),
      currency: Value(currency),
      recurrenceType: Value(recurrenceType),
      startDate: Value(startDate),
      nextDueDate: Value(nextDueDate),
      status: Value(status),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      notifyBefore: Value(notifyBefore),
      notifyDaysBefore: Value(notifyDaysBefore),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory RecurringCommitmentRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringCommitmentRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      amount: serializer.fromJson<double>(json['amount']),
      currency: serializer.fromJson<String>(json['currency']),
      recurrenceType: $RecurringCommitmentsTableTable.$converterrecurrenceType
          .fromJson(serializer.fromJson<int>(json['recurrenceType'])),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      nextDueDate: serializer.fromJson<DateTime>(json['nextDueDate']),
      status: serializer.fromJson<String>(json['status']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      notes: serializer.fromJson<String?>(json['notes']),
      notifyBefore: serializer.fromJson<bool>(json['notifyBefore']),
      notifyDaysBefore: serializer.fromJson<int>(json['notifyDaysBefore']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'amount': serializer.toJson<double>(amount),
      'currency': serializer.toJson<String>(currency),
      'recurrenceType': serializer.toJson<int>($RecurringCommitmentsTableTable
          .$converterrecurrenceType
          .toJson(recurrenceType)),
      'startDate': serializer.toJson<DateTime>(startDate),
      'nextDueDate': serializer.toJson<DateTime>(nextDueDate),
      'status': serializer.toJson<String>(status),
      'categoryId': serializer.toJson<int?>(categoryId),
      'notes': serializer.toJson<String?>(notes),
      'notifyBefore': serializer.toJson<bool>(notifyBefore),
      'notifyDaysBefore': serializer.toJson<int>(notifyDaysBefore),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  RecurringCommitmentRow copyWith(
          {int? id,
          String? title,
          double? amount,
          String? currency,
          RecurrenceType? recurrenceType,
          DateTime? startDate,
          DateTime? nextDueDate,
          String? status,
          Value<int?> categoryId = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          bool? notifyBefore,
          int? notifyDaysBefore,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      RecurringCommitmentRow(
        id: id ?? this.id,
        title: title ?? this.title,
        amount: amount ?? this.amount,
        currency: currency ?? this.currency,
        recurrenceType: recurrenceType ?? this.recurrenceType,
        startDate: startDate ?? this.startDate,
        nextDueDate: nextDueDate ?? this.nextDueDate,
        status: status ?? this.status,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        notes: notes.present ? notes.value : this.notes,
        notifyBefore: notifyBefore ?? this.notifyBefore,
        notifyDaysBefore: notifyDaysBefore ?? this.notifyDaysBefore,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  RecurringCommitmentRow copyWithCompanion(
      RecurringCommitmentsTableCompanion data) {
    return RecurringCommitmentRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      amount: data.amount.present ? data.amount.value : this.amount,
      currency: data.currency.present ? data.currency.value : this.currency,
      recurrenceType: data.recurrenceType.present
          ? data.recurrenceType.value
          : this.recurrenceType,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      nextDueDate:
          data.nextDueDate.present ? data.nextDueDate.value : this.nextDueDate,
      status: data.status.present ? data.status.value : this.status,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      notes: data.notes.present ? data.notes.value : this.notes,
      notifyBefore: data.notifyBefore.present
          ? data.notifyBefore.value
          : this.notifyBefore,
      notifyDaysBefore: data.notifyDaysBefore.present
          ? data.notifyDaysBefore.value
          : this.notifyDaysBefore,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringCommitmentRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('recurrenceType: $recurrenceType, ')
          ..write('startDate: $startDate, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('status: $status, ')
          ..write('categoryId: $categoryId, ')
          ..write('notes: $notes, ')
          ..write('notifyBefore: $notifyBefore, ')
          ..write('notifyDaysBefore: $notifyDaysBefore, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      title,
      amount,
      currency,
      recurrenceType,
      startDate,
      nextDueDate,
      status,
      categoryId,
      notes,
      notifyBefore,
      notifyDaysBefore,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringCommitmentRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.amount == this.amount &&
          other.currency == this.currency &&
          other.recurrenceType == this.recurrenceType &&
          other.startDate == this.startDate &&
          other.nextDueDate == this.nextDueDate &&
          other.status == this.status &&
          other.categoryId == this.categoryId &&
          other.notes == this.notes &&
          other.notifyBefore == this.notifyBefore &&
          other.notifyDaysBefore == this.notifyDaysBefore &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RecurringCommitmentsTableCompanion
    extends UpdateCompanion<RecurringCommitmentRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<double> amount;
  final Value<String> currency;
  final Value<RecurrenceType> recurrenceType;
  final Value<DateTime> startDate;
  final Value<DateTime> nextDueDate;
  final Value<String> status;
  final Value<int?> categoryId;
  final Value<String?> notes;
  final Value<bool> notifyBefore;
  final Value<int> notifyDaysBefore;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const RecurringCommitmentsTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.amount = const Value.absent(),
    this.currency = const Value.absent(),
    this.recurrenceType = const Value.absent(),
    this.startDate = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.status = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.notes = const Value.absent(),
    this.notifyBefore = const Value.absent(),
    this.notifyDaysBefore = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RecurringCommitmentsTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required double amount,
    this.currency = const Value.absent(),
    required RecurrenceType recurrenceType,
    required DateTime startDate,
    required DateTime nextDueDate,
    this.status = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.notes = const Value.absent(),
    this.notifyBefore = const Value.absent(),
    this.notifyDaysBefore = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : title = Value(title),
        amount = Value(amount),
        recurrenceType = Value(recurrenceType),
        startDate = Value(startDate),
        nextDueDate = Value(nextDueDate);
  static Insertable<RecurringCommitmentRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<double>? amount,
    Expression<String>? currency,
    Expression<int>? recurrenceType,
    Expression<DateTime>? startDate,
    Expression<DateTime>? nextDueDate,
    Expression<String>? status,
    Expression<int>? categoryId,
    Expression<String>? notes,
    Expression<bool>? notifyBefore,
    Expression<int>? notifyDaysBefore,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (amount != null) 'amount': amount,
      if (currency != null) 'currency': currency,
      if (recurrenceType != null) 'recurrence_type': recurrenceType,
      if (startDate != null) 'start_date': startDate,
      if (nextDueDate != null) 'next_due_date': nextDueDate,
      if (status != null) 'status': status,
      if (categoryId != null) 'category_id': categoryId,
      if (notes != null) 'notes': notes,
      if (notifyBefore != null) 'notify_before': notifyBefore,
      if (notifyDaysBefore != null) 'notify_days_before': notifyDaysBefore,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RecurringCommitmentsTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<double>? amount,
      Value<String>? currency,
      Value<RecurrenceType>? recurrenceType,
      Value<DateTime>? startDate,
      Value<DateTime>? nextDueDate,
      Value<String>? status,
      Value<int?>? categoryId,
      Value<String?>? notes,
      Value<bool>? notifyBefore,
      Value<int>? notifyDaysBefore,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return RecurringCommitmentsTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      recurrenceType: recurrenceType ?? this.recurrenceType,
      startDate: startDate ?? this.startDate,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      status: status ?? this.status,
      categoryId: categoryId ?? this.categoryId,
      notes: notes ?? this.notes,
      notifyBefore: notifyBefore ?? this.notifyBefore,
      notifyDaysBefore: notifyDaysBefore ?? this.notifyDaysBefore,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (recurrenceType.present) {
      map['recurrence_type'] = Variable<int>($RecurringCommitmentsTableTable
          .$converterrecurrenceType
          .toSql(recurrenceType.value));
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (nextDueDate.present) {
      map['next_due_date'] = Variable<DateTime>(nextDueDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (notifyBefore.present) {
      map['notify_before'] = Variable<bool>(notifyBefore.value);
    }
    if (notifyDaysBefore.present) {
      map['notify_days_before'] = Variable<int>(notifyDaysBefore.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringCommitmentsTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('recurrenceType: $recurrenceType, ')
          ..write('startDate: $startDate, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('status: $status, ')
          ..write('categoryId: $categoryId, ')
          ..write('notes: $notes, ')
          ..write('notifyBefore: $notifyBefore, ')
          ..write('notifyDaysBefore: $notifyDaysBefore, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $FamilyTransfersTableTable extends FamilyTransfersTable
    with TableInfo<$FamilyTransfersTableTable, FamilyTransferRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FamilyTransfersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _recipientNameMeta =
      const VerificationMeta('recipientName');
  @override
  late final GeneratedColumn<String> recipientName = GeneratedColumn<String>(
      'recipient_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _relationshipMeta =
      const VerificationMeta('relationship');
  @override
  late final GeneratedColumn<String> relationship = GeneratedColumn<String>(
      'relationship', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('family'));
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('SAR'));
  static const VerificationMeta _amountInBaseCurrencyMeta =
      const VerificationMeta('amountInBaseCurrency');
  @override
  late final GeneratedColumn<double> amountInBaseCurrency =
      GeneratedColumn<double>('amount_in_base_currency', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _transferDateMeta =
      const VerificationMeta('transferDate');
  @override
  late final GeneratedColumn<DateTime> transferDate = GeneratedColumn<DateTime>(
      'transfer_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('completed'));
  static const VerificationMeta _smsProofIdMeta =
      const VerificationMeta('smsProofId');
  @override
  late final GeneratedColumn<int> smsProofId = GeneratedColumn<int>(
      'sms_proof_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES sms_records (id) ON DELETE SET NULL'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        recipientName,
        relationship,
        amount,
        currency,
        amountInBaseCurrency,
        transferDate,
        notes,
        status,
        smsProofId,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'family_transfers';
  @override
  VerificationContext validateIntegrity(Insertable<FamilyTransferRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipient_name')) {
      context.handle(
          _recipientNameMeta,
          recipientName.isAcceptableOrUnknown(
              data['recipient_name']!, _recipientNameMeta));
    } else if (isInserting) {
      context.missing(_recipientNameMeta);
    }
    if (data.containsKey('relationship')) {
      context.handle(
          _relationshipMeta,
          relationship.isAcceptableOrUnknown(
              data['relationship']!, _relationshipMeta));
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('amount_in_base_currency')) {
      context.handle(
          _amountInBaseCurrencyMeta,
          amountInBaseCurrency.isAcceptableOrUnknown(
              data['amount_in_base_currency']!, _amountInBaseCurrencyMeta));
    }
    if (data.containsKey('transfer_date')) {
      context.handle(
          _transferDateMeta,
          transferDate.isAcceptableOrUnknown(
              data['transfer_date']!, _transferDateMeta));
    } else if (isInserting) {
      context.missing(_transferDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('sms_proof_id')) {
      context.handle(
          _smsProofIdMeta,
          smsProofId.isAcceptableOrUnknown(
              data['sms_proof_id']!, _smsProofIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FamilyTransferRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FamilyTransferRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      recipientName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recipient_name'])!,
      relationship: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}relationship'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      amountInBaseCurrency: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}amount_in_base_currency']),
      transferDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}transfer_date'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      smsProofId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sms_proof_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $FamilyTransfersTableTable createAlias(String alias) {
    return $FamilyTransfersTableTable(attachedDatabase, alias);
  }
}

class FamilyTransferRow extends DataClass
    implements Insertable<FamilyTransferRow> {
  final int id;
  final String recipientName;
  final String relationship;
  final double amount;
  final String currency;
  final double? amountInBaseCurrency;
  final DateTime transferDate;
  final String? notes;
  final String status;
  final int? smsProofId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const FamilyTransferRow(
      {required this.id,
      required this.recipientName,
      required this.relationship,
      required this.amount,
      required this.currency,
      this.amountInBaseCurrency,
      required this.transferDate,
      this.notes,
      required this.status,
      this.smsProofId,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipient_name'] = Variable<String>(recipientName);
    map['relationship'] = Variable<String>(relationship);
    map['amount'] = Variable<double>(amount);
    map['currency'] = Variable<String>(currency);
    if (!nullToAbsent || amountInBaseCurrency != null) {
      map['amount_in_base_currency'] = Variable<double>(amountInBaseCurrency);
    }
    map['transfer_date'] = Variable<DateTime>(transferDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || smsProofId != null) {
      map['sms_proof_id'] = Variable<int>(smsProofId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FamilyTransfersTableCompanion toCompanion(bool nullToAbsent) {
    return FamilyTransfersTableCompanion(
      id: Value(id),
      recipientName: Value(recipientName),
      relationship: Value(relationship),
      amount: Value(amount),
      currency: Value(currency),
      amountInBaseCurrency: amountInBaseCurrency == null && nullToAbsent
          ? const Value.absent()
          : Value(amountInBaseCurrency),
      transferDate: Value(transferDate),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      status: Value(status),
      smsProofId: smsProofId == null && nullToAbsent
          ? const Value.absent()
          : Value(smsProofId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FamilyTransferRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FamilyTransferRow(
      id: serializer.fromJson<int>(json['id']),
      recipientName: serializer.fromJson<String>(json['recipientName']),
      relationship: serializer.fromJson<String>(json['relationship']),
      amount: serializer.fromJson<double>(json['amount']),
      currency: serializer.fromJson<String>(json['currency']),
      amountInBaseCurrency:
          serializer.fromJson<double?>(json['amountInBaseCurrency']),
      transferDate: serializer.fromJson<DateTime>(json['transferDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      status: serializer.fromJson<String>(json['status']),
      smsProofId: serializer.fromJson<int?>(json['smsProofId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipientName': serializer.toJson<String>(recipientName),
      'relationship': serializer.toJson<String>(relationship),
      'amount': serializer.toJson<double>(amount),
      'currency': serializer.toJson<String>(currency),
      'amountInBaseCurrency': serializer.toJson<double?>(amountInBaseCurrency),
      'transferDate': serializer.toJson<DateTime>(transferDate),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer.toJson<String>(status),
      'smsProofId': serializer.toJson<int?>(smsProofId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FamilyTransferRow copyWith(
          {int? id,
          String? recipientName,
          String? relationship,
          double? amount,
          String? currency,
          Value<double?> amountInBaseCurrency = const Value.absent(),
          DateTime? transferDate,
          Value<String?> notes = const Value.absent(),
          String? status,
          Value<int?> smsProofId = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      FamilyTransferRow(
        id: id ?? this.id,
        recipientName: recipientName ?? this.recipientName,
        relationship: relationship ?? this.relationship,
        amount: amount ?? this.amount,
        currency: currency ?? this.currency,
        amountInBaseCurrency: amountInBaseCurrency.present
            ? amountInBaseCurrency.value
            : this.amountInBaseCurrency,
        transferDate: transferDate ?? this.transferDate,
        notes: notes.present ? notes.value : this.notes,
        status: status ?? this.status,
        smsProofId: smsProofId.present ? smsProofId.value : this.smsProofId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  FamilyTransferRow copyWithCompanion(FamilyTransfersTableCompanion data) {
    return FamilyTransferRow(
      id: data.id.present ? data.id.value : this.id,
      recipientName: data.recipientName.present
          ? data.recipientName.value
          : this.recipientName,
      relationship: data.relationship.present
          ? data.relationship.value
          : this.relationship,
      amount: data.amount.present ? data.amount.value : this.amount,
      currency: data.currency.present ? data.currency.value : this.currency,
      amountInBaseCurrency: data.amountInBaseCurrency.present
          ? data.amountInBaseCurrency.value
          : this.amountInBaseCurrency,
      transferDate: data.transferDate.present
          ? data.transferDate.value
          : this.transferDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      status: data.status.present ? data.status.value : this.status,
      smsProofId:
          data.smsProofId.present ? data.smsProofId.value : this.smsProofId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FamilyTransferRow(')
          ..write('id: $id, ')
          ..write('recipientName: $recipientName, ')
          ..write('relationship: $relationship, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('amountInBaseCurrency: $amountInBaseCurrency, ')
          ..write('transferDate: $transferDate, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('smsProofId: $smsProofId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      recipientName,
      relationship,
      amount,
      currency,
      amountInBaseCurrency,
      transferDate,
      notes,
      status,
      smsProofId,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FamilyTransferRow &&
          other.id == this.id &&
          other.recipientName == this.recipientName &&
          other.relationship == this.relationship &&
          other.amount == this.amount &&
          other.currency == this.currency &&
          other.amountInBaseCurrency == this.amountInBaseCurrency &&
          other.transferDate == this.transferDate &&
          other.notes == this.notes &&
          other.status == this.status &&
          other.smsProofId == this.smsProofId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FamilyTransfersTableCompanion extends UpdateCompanion<FamilyTransferRow> {
  final Value<int> id;
  final Value<String> recipientName;
  final Value<String> relationship;
  final Value<double> amount;
  final Value<String> currency;
  final Value<double?> amountInBaseCurrency;
  final Value<DateTime> transferDate;
  final Value<String?> notes;
  final Value<String> status;
  final Value<int?> smsProofId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const FamilyTransfersTableCompanion({
    this.id = const Value.absent(),
    this.recipientName = const Value.absent(),
    this.relationship = const Value.absent(),
    this.amount = const Value.absent(),
    this.currency = const Value.absent(),
    this.amountInBaseCurrency = const Value.absent(),
    this.transferDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.smsProofId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FamilyTransfersTableCompanion.insert({
    this.id = const Value.absent(),
    required String recipientName,
    this.relationship = const Value.absent(),
    required double amount,
    this.currency = const Value.absent(),
    this.amountInBaseCurrency = const Value.absent(),
    required DateTime transferDate,
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.smsProofId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : recipientName = Value(recipientName),
        amount = Value(amount),
        transferDate = Value(transferDate);
  static Insertable<FamilyTransferRow> custom({
    Expression<int>? id,
    Expression<String>? recipientName,
    Expression<String>? relationship,
    Expression<double>? amount,
    Expression<String>? currency,
    Expression<double>? amountInBaseCurrency,
    Expression<DateTime>? transferDate,
    Expression<String>? notes,
    Expression<String>? status,
    Expression<int>? smsProofId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipientName != null) 'recipient_name': recipientName,
      if (relationship != null) 'relationship': relationship,
      if (amount != null) 'amount': amount,
      if (currency != null) 'currency': currency,
      if (amountInBaseCurrency != null)
        'amount_in_base_currency': amountInBaseCurrency,
      if (transferDate != null) 'transfer_date': transferDate,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (smsProofId != null) 'sms_proof_id': smsProofId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FamilyTransfersTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? recipientName,
      Value<String>? relationship,
      Value<double>? amount,
      Value<String>? currency,
      Value<double?>? amountInBaseCurrency,
      Value<DateTime>? transferDate,
      Value<String?>? notes,
      Value<String>? status,
      Value<int?>? smsProofId,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return FamilyTransfersTableCompanion(
      id: id ?? this.id,
      recipientName: recipientName ?? this.recipientName,
      relationship: relationship ?? this.relationship,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      amountInBaseCurrency: amountInBaseCurrency ?? this.amountInBaseCurrency,
      transferDate: transferDate ?? this.transferDate,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      smsProofId: smsProofId ?? this.smsProofId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipientName.present) {
      map['recipient_name'] = Variable<String>(recipientName.value);
    }
    if (relationship.present) {
      map['relationship'] = Variable<String>(relationship.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (amountInBaseCurrency.present) {
      map['amount_in_base_currency'] =
          Variable<double>(amountInBaseCurrency.value);
    }
    if (transferDate.present) {
      map['transfer_date'] = Variable<DateTime>(transferDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (smsProofId.present) {
      map['sms_proof_id'] = Variable<int>(smsProofId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FamilyTransfersTableCompanion(')
          ..write('id: $id, ')
          ..write('recipientName: $recipientName, ')
          ..write('relationship: $relationship, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('amountInBaseCurrency: $amountInBaseCurrency, ')
          ..write('transferDate: $transferDate, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('smsProofId: $smsProofId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SavingsGoalsTableTable extends SavingsGoalsTable
    with TableInfo<$SavingsGoalsTableTable, SavingsGoalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavingsGoalsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _targetAmountMeta =
      const VerificationMeta('targetAmount');
  @override
  late final GeneratedColumn<double> targetAmount = GeneratedColumn<double>(
      'target_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _currentAmountMeta =
      const VerificationMeta('currentAmount');
  @override
  late final GeneratedColumn<double> currentAmount = GeneratedColumn<double>(
      'current_amount', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('SAR'));
  static const VerificationMeta _targetDateMeta =
      const VerificationMeta('targetDate');
  @override
  late final GeneratedColumn<DateTime> targetDate = GeneratedColumn<DateTime>(
      'target_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _notifyOnProgressMeta =
      const VerificationMeta('notifyOnProgress');
  @override
  late final GeneratedColumn<bool> notifyOnProgress = GeneratedColumn<bool>(
      'notify_on_progress', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notify_on_progress" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _notifyPercentageMeta =
      const VerificationMeta('notifyPercentage');
  @override
  late final GeneratedColumn<int> notifyPercentage = GeneratedColumn<int>(
      'notify_percentage', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(50));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        description,
        targetAmount,
        currentAmount,
        currency,
        targetDate,
        categoryId,
        status,
        notifyOnProgress,
        notifyPercentage,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'savings_goals';
  @override
  VerificationContext validateIntegrity(Insertable<SavingsGoalRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('target_amount')) {
      context.handle(
          _targetAmountMeta,
          targetAmount.isAcceptableOrUnknown(
              data['target_amount']!, _targetAmountMeta));
    } else if (isInserting) {
      context.missing(_targetAmountMeta);
    }
    if (data.containsKey('current_amount')) {
      context.handle(
          _currentAmountMeta,
          currentAmount.isAcceptableOrUnknown(
              data['current_amount']!, _currentAmountMeta));
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('target_date')) {
      context.handle(
          _targetDateMeta,
          targetDate.isAcceptableOrUnknown(
              data['target_date']!, _targetDateMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('notify_on_progress')) {
      context.handle(
          _notifyOnProgressMeta,
          notifyOnProgress.isAcceptableOrUnknown(
              data['notify_on_progress']!, _notifyOnProgressMeta));
    }
    if (data.containsKey('notify_percentage')) {
      context.handle(
          _notifyPercentageMeta,
          notifyPercentage.isAcceptableOrUnknown(
              data['notify_percentage']!, _notifyPercentageMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavingsGoalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavingsGoalRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      targetAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}target_amount'])!,
      currentAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}current_amount'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      targetDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}target_date']),
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      notifyOnProgress: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}notify_on_progress'])!,
      notifyPercentage: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}notify_percentage'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SavingsGoalsTableTable createAlias(String alias) {
    return $SavingsGoalsTableTable(attachedDatabase, alias);
  }
}

class SavingsGoalRow extends DataClass implements Insertable<SavingsGoalRow> {
  final int id;
  final String title;
  final String? description;
  final double targetAmount;
  final double currentAmount;
  final String currency;
  final DateTime? targetDate;
  final int? categoryId;
  final String status;
  final bool notifyOnProgress;
  final int notifyPercentage;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SavingsGoalRow(
      {required this.id,
      required this.title,
      this.description,
      required this.targetAmount,
      required this.currentAmount,
      required this.currency,
      this.targetDate,
      this.categoryId,
      required this.status,
      required this.notifyOnProgress,
      required this.notifyPercentage,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['target_amount'] = Variable<double>(targetAmount);
    map['current_amount'] = Variable<double>(currentAmount);
    map['currency'] = Variable<String>(currency);
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<DateTime>(targetDate);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['status'] = Variable<String>(status);
    map['notify_on_progress'] = Variable<bool>(notifyOnProgress);
    map['notify_percentage'] = Variable<int>(notifyPercentage);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SavingsGoalsTableCompanion toCompanion(bool nullToAbsent) {
    return SavingsGoalsTableCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      targetAmount: Value(targetAmount),
      currentAmount: Value(currentAmount),
      currency: Value(currency),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      status: Value(status),
      notifyOnProgress: Value(notifyOnProgress),
      notifyPercentage: Value(notifyPercentage),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SavingsGoalRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavingsGoalRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      targetAmount: serializer.fromJson<double>(json['targetAmount']),
      currentAmount: serializer.fromJson<double>(json['currentAmount']),
      currency: serializer.fromJson<String>(json['currency']),
      targetDate: serializer.fromJson<DateTime?>(json['targetDate']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      status: serializer.fromJson<String>(json['status']),
      notifyOnProgress: serializer.fromJson<bool>(json['notifyOnProgress']),
      notifyPercentage: serializer.fromJson<int>(json['notifyPercentage']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'targetAmount': serializer.toJson<double>(targetAmount),
      'currentAmount': serializer.toJson<double>(currentAmount),
      'currency': serializer.toJson<String>(currency),
      'targetDate': serializer.toJson<DateTime?>(targetDate),
      'categoryId': serializer.toJson<int?>(categoryId),
      'status': serializer.toJson<String>(status),
      'notifyOnProgress': serializer.toJson<bool>(notifyOnProgress),
      'notifyPercentage': serializer.toJson<int>(notifyPercentage),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SavingsGoalRow copyWith(
          {int? id,
          String? title,
          Value<String?> description = const Value.absent(),
          double? targetAmount,
          double? currentAmount,
          String? currency,
          Value<DateTime?> targetDate = const Value.absent(),
          Value<int?> categoryId = const Value.absent(),
          String? status,
          bool? notifyOnProgress,
          int? notifyPercentage,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      SavingsGoalRow(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description.present ? description.value : this.description,
        targetAmount: targetAmount ?? this.targetAmount,
        currentAmount: currentAmount ?? this.currentAmount,
        currency: currency ?? this.currency,
        targetDate: targetDate.present ? targetDate.value : this.targetDate,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        status: status ?? this.status,
        notifyOnProgress: notifyOnProgress ?? this.notifyOnProgress,
        notifyPercentage: notifyPercentage ?? this.notifyPercentage,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SavingsGoalRow copyWithCompanion(SavingsGoalsTableCompanion data) {
    return SavingsGoalRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      targetAmount: data.targetAmount.present
          ? data.targetAmount.value
          : this.targetAmount,
      currentAmount: data.currentAmount.present
          ? data.currentAmount.value
          : this.currentAmount,
      currency: data.currency.present ? data.currency.value : this.currency,
      targetDate:
          data.targetDate.present ? data.targetDate.value : this.targetDate,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      status: data.status.present ? data.status.value : this.status,
      notifyOnProgress: data.notifyOnProgress.present
          ? data.notifyOnProgress.value
          : this.notifyOnProgress,
      notifyPercentage: data.notifyPercentage.present
          ? data.notifyPercentage.value
          : this.notifyPercentage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavingsGoalRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('targetAmount: $targetAmount, ')
          ..write('currentAmount: $currentAmount, ')
          ..write('currency: $currency, ')
          ..write('targetDate: $targetDate, ')
          ..write('categoryId: $categoryId, ')
          ..write('status: $status, ')
          ..write('notifyOnProgress: $notifyOnProgress, ')
          ..write('notifyPercentage: $notifyPercentage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      title,
      description,
      targetAmount,
      currentAmount,
      currency,
      targetDate,
      categoryId,
      status,
      notifyOnProgress,
      notifyPercentage,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavingsGoalRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.targetAmount == this.targetAmount &&
          other.currentAmount == this.currentAmount &&
          other.currency == this.currency &&
          other.targetDate == this.targetDate &&
          other.categoryId == this.categoryId &&
          other.status == this.status &&
          other.notifyOnProgress == this.notifyOnProgress &&
          other.notifyPercentage == this.notifyPercentage &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SavingsGoalsTableCompanion extends UpdateCompanion<SavingsGoalRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<double> targetAmount;
  final Value<double> currentAmount;
  final Value<String> currency;
  final Value<DateTime?> targetDate;
  final Value<int?> categoryId;
  final Value<String> status;
  final Value<bool> notifyOnProgress;
  final Value<int> notifyPercentage;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SavingsGoalsTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.targetAmount = const Value.absent(),
    this.currentAmount = const Value.absent(),
    this.currency = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.status = const Value.absent(),
    this.notifyOnProgress = const Value.absent(),
    this.notifyPercentage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SavingsGoalsTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    required double targetAmount,
    this.currentAmount = const Value.absent(),
    this.currency = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.status = const Value.absent(),
    this.notifyOnProgress = const Value.absent(),
    this.notifyPercentage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : title = Value(title),
        targetAmount = Value(targetAmount);
  static Insertable<SavingsGoalRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<double>? targetAmount,
    Expression<double>? currentAmount,
    Expression<String>? currency,
    Expression<DateTime>? targetDate,
    Expression<int>? categoryId,
    Expression<String>? status,
    Expression<bool>? notifyOnProgress,
    Expression<int>? notifyPercentage,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (targetAmount != null) 'target_amount': targetAmount,
      if (currentAmount != null) 'current_amount': currentAmount,
      if (currency != null) 'currency': currency,
      if (targetDate != null) 'target_date': targetDate,
      if (categoryId != null) 'category_id': categoryId,
      if (status != null) 'status': status,
      if (notifyOnProgress != null) 'notify_on_progress': notifyOnProgress,
      if (notifyPercentage != null) 'notify_percentage': notifyPercentage,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SavingsGoalsTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<String?>? description,
      Value<double>? targetAmount,
      Value<double>? currentAmount,
      Value<String>? currency,
      Value<DateTime?>? targetDate,
      Value<int?>? categoryId,
      Value<String>? status,
      Value<bool>? notifyOnProgress,
      Value<int>? notifyPercentage,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return SavingsGoalsTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      currency: currency ?? this.currency,
      targetDate: targetDate ?? this.targetDate,
      categoryId: categoryId ?? this.categoryId,
      status: status ?? this.status,
      notifyOnProgress: notifyOnProgress ?? this.notifyOnProgress,
      notifyPercentage: notifyPercentage ?? this.notifyPercentage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (targetAmount.present) {
      map['target_amount'] = Variable<double>(targetAmount.value);
    }
    if (currentAmount.present) {
      map['current_amount'] = Variable<double>(currentAmount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (targetDate.present) {
      map['target_date'] = Variable<DateTime>(targetDate.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notifyOnProgress.present) {
      map['notify_on_progress'] = Variable<bool>(notifyOnProgress.value);
    }
    if (notifyPercentage.present) {
      map['notify_percentage'] = Variable<int>(notifyPercentage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavingsGoalsTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('targetAmount: $targetAmount, ')
          ..write('currentAmount: $currentAmount, ')
          ..write('currency: $currency, ')
          ..write('targetDate: $targetDate, ')
          ..write('categoryId: $categoryId, ')
          ..write('status: $status, ')
          ..write('notifyOnProgress: $notifyOnProgress, ')
          ..write('notifyPercentage: $notifyPercentage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTableTable categoriesTable =
      $CategoriesTableTable(this);
  late final $SmsRecordsTableTable smsRecordsTable =
      $SmsRecordsTableTable(this);
  late final $OrdersTableTable ordersTable = $OrdersTableTable(this);
  late final $InvoicesTableTable invoicesTable = $InvoicesTableTable(this);
  late final $UserPlansTableTable userPlansTable = $UserPlansTableTable(this);
  late final $RecurringCommitmentsTableTable recurringCommitmentsTable =
      $RecurringCommitmentsTableTable(this);
  late final $FamilyTransfersTableTable familyTransfersTable =
      $FamilyTransfersTableTable(this);
  late final $SavingsGoalsTableTable savingsGoalsTable =
      $SavingsGoalsTableTable(this);
  late final OrdersDao ordersDao = OrdersDao(this as AppDatabase);
  late final InvoicesDao invoicesDao = InvoicesDao(this as AppDatabase);
  late final SmsDao smsDao = SmsDao(this as AppDatabase);
  late final CategoriesDao categoriesDao = CategoriesDao(this as AppDatabase);
  late final PlansDao plansDao = PlansDao(this as AppDatabase);
  late final ReportDao reportDao = ReportDao(this as AppDatabase);
  late final RecurringCommitmentsDao recurringCommitmentsDao =
      RecurringCommitmentsDao(this as AppDatabase);
  late final FamilyTransfersDao familyTransfersDao =
      FamilyTransfersDao(this as AppDatabase);
  late final SavingsGoalsDao savingsGoalsDao =
      SavingsGoalsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        categoriesTable,
        smsRecordsTable,
        ordersTable,
        invoicesTable,
        userPlansTable,
        recurringCommitmentsTable,
        familyTransfersTable,
        savingsGoalsTable
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('categories',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('orders', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('sms_records',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('orders', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('orders',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('invoices', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('sms_records',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('family_transfers', kind: UpdateKind.update),
            ],
          ),
        ],
      );
}

typedef $$CategoriesTableTableCreateCompanionBuilder = CategoriesTableCompanion
    Function({
  Value<int> id,
  required String name,
  Value<String> icon,
  Value<int> color,
  Value<double?> monthlyLimit,
  Value<bool> isDefault,
  Value<String> planType,
});
typedef $$CategoriesTableTableUpdateCompanionBuilder = CategoriesTableCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<String> icon,
  Value<int> color,
  Value<double?> monthlyLimit,
  Value<bool> isDefault,
  Value<String> planType,
});

final class $$CategoriesTableTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTableTable, CategoryRow> {
  $$CategoriesTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrdersTableTable, List<OrderRow>>
      _ordersTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.ordersTable,
              aliasName: $_aliasNameGenerator(
                  db.categoriesTable.id, db.ordersTable.categoryId));

  $$OrdersTableTableProcessedTableManager get ordersTableRefs {
    final manager = $$OrdersTableTableTableManager($_db, $_db.ordersTable)
        .filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordersTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CategoriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTableTable> {
  $$CategoriesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get monthlyLimit => $composableBuilder(
      column: $table.monthlyLimit, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get planType => $composableBuilder(
      column: $table.planType, builder: (column) => ColumnFilters(column));

  Expression<bool> ordersTableRefs(
      Expression<bool> Function($$OrdersTableTableFilterComposer f) f) {
    final $$OrdersTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ordersTable,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableTableFilterComposer(
              $db: $db,
              $table: $db.ordersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CategoriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTableTable> {
  $$CategoriesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get monthlyLimit => $composableBuilder(
      column: $table.monthlyLimit,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get planType => $composableBuilder(
      column: $table.planType, builder: (column) => ColumnOrderings(column));
}

class $$CategoriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTableTable> {
  $$CategoriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<double> get monthlyLimit => $composableBuilder(
      column: $table.monthlyLimit, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<String> get planType =>
      $composableBuilder(column: $table.planType, builder: (column) => column);

  Expression<T> ordersTableRefs<T extends Object>(
      Expression<T> Function($$OrdersTableTableAnnotationComposer a) f) {
    final $$OrdersTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ordersTable,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableTableAnnotationComposer(
              $db: $db,
              $table: $db.ordersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CategoriesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriesTableTable,
    CategoryRow,
    $$CategoriesTableTableFilterComposer,
    $$CategoriesTableTableOrderingComposer,
    $$CategoriesTableTableAnnotationComposer,
    $$CategoriesTableTableCreateCompanionBuilder,
    $$CategoriesTableTableUpdateCompanionBuilder,
    (CategoryRow, $$CategoriesTableTableReferences),
    CategoryRow,
    PrefetchHooks Function({bool ordersTableRefs})> {
  $$CategoriesTableTableTableManager(
      _$AppDatabase db, $CategoriesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> icon = const Value.absent(),
            Value<int> color = const Value.absent(),
            Value<double?> monthlyLimit = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
            Value<String> planType = const Value.absent(),
          }) =>
              CategoriesTableCompanion(
            id: id,
            name: name,
            icon: icon,
            color: color,
            monthlyLimit: monthlyLimit,
            isDefault: isDefault,
            planType: planType,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String> icon = const Value.absent(),
            Value<int> color = const Value.absent(),
            Value<double?> monthlyLimit = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
            Value<String> planType = const Value.absent(),
          }) =>
              CategoriesTableCompanion.insert(
            id: id,
            name: name,
            icon: icon,
            color: color,
            monthlyLimit: monthlyLimit,
            isDefault: isDefault,
            planType: planType,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CategoriesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({ordersTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (ordersTableRefs) db.ordersTable],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ordersTableRefs)
                    await $_getPrefetchedData<CategoryRow,
                            $CategoriesTableTable, OrderRow>(
                        currentTable: table,
                        referencedTable: $$CategoriesTableTableReferences
                            ._ordersTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CategoriesTableTableReferences(db, table, p0)
                                .ordersTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.categoryId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CategoriesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoriesTableTable,
    CategoryRow,
    $$CategoriesTableTableFilterComposer,
    $$CategoriesTableTableOrderingComposer,
    $$CategoriesTableTableAnnotationComposer,
    $$CategoriesTableTableCreateCompanionBuilder,
    $$CategoriesTableTableUpdateCompanionBuilder,
    (CategoryRow, $$CategoriesTableTableReferences),
    CategoryRow,
    PrefetchHooks Function({bool ordersTableRefs})>;
typedef $$SmsRecordsTableTableCreateCompanionBuilder = SmsRecordsTableCompanion
    Function({
  Value<int> id,
  required String sender,
  required String body,
  Value<double?> amount,
  required DateTime receivedAt,
  Value<String?> bankName,
  Value<bool> isLinked,
  Value<String> currency,
  Value<String?> referenceNumber,
  required String rawHash,
  Value<String> parseStatus,
  Value<int?> matchedOrderId,
});
typedef $$SmsRecordsTableTableUpdateCompanionBuilder = SmsRecordsTableCompanion
    Function({
  Value<int> id,
  Value<String> sender,
  Value<String> body,
  Value<double?> amount,
  Value<DateTime> receivedAt,
  Value<String?> bankName,
  Value<bool> isLinked,
  Value<String> currency,
  Value<String?> referenceNumber,
  Value<String> rawHash,
  Value<String> parseStatus,
  Value<int?> matchedOrderId,
});

final class $$SmsRecordsTableTableReferences
    extends BaseReferences<_$AppDatabase, $SmsRecordsTableTable, SmsRecordRow> {
  $$SmsRecordsTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrdersTableTable, List<OrderRow>>
      _ordersTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.ordersTable,
              aliasName: $_aliasNameGenerator(
                  db.smsRecordsTable.id, db.ordersTable.smsId));

  $$OrdersTableTableProcessedTableManager get ordersTableRefs {
    final manager = $$OrdersTableTableTableManager($_db, $_db.ordersTable)
        .filter((f) => f.smsId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordersTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FamilyTransfersTableTable,
      List<FamilyTransferRow>> _familyTransfersTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.familyTransfersTable,
          aliasName: $_aliasNameGenerator(
              db.smsRecordsTable.id, db.familyTransfersTable.smsProofId));

  $$FamilyTransfersTableTableProcessedTableManager
      get familyTransfersTableRefs {
    final manager =
        $$FamilyTransfersTableTableTableManager($_db, $_db.familyTransfersTable)
            .filter((f) => f.smsProofId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_familyTransfersTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SmsRecordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SmsRecordsTableTable> {
  $$SmsRecordsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sender => $composableBuilder(
      column: $table.sender, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get receivedAt => $composableBuilder(
      column: $table.receivedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankName => $composableBuilder(
      column: $table.bankName, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isLinked => $composableBuilder(
      column: $table.isLinked, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get referenceNumber => $composableBuilder(
      column: $table.referenceNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rawHash => $composableBuilder(
      column: $table.rawHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get parseStatus => $composableBuilder(
      column: $table.parseStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get matchedOrderId => $composableBuilder(
      column: $table.matchedOrderId,
      builder: (column) => ColumnFilters(column));

  Expression<bool> ordersTableRefs(
      Expression<bool> Function($$OrdersTableTableFilterComposer f) f) {
    final $$OrdersTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ordersTable,
        getReferencedColumn: (t) => t.smsId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableTableFilterComposer(
              $db: $db,
              $table: $db.ordersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> familyTransfersTableRefs(
      Expression<bool> Function($$FamilyTransfersTableTableFilterComposer f)
          f) {
    final $$FamilyTransfersTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.familyTransfersTable,
        getReferencedColumn: (t) => t.smsProofId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FamilyTransfersTableTableFilterComposer(
              $db: $db,
              $table: $db.familyTransfersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SmsRecordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SmsRecordsTableTable> {
  $$SmsRecordsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sender => $composableBuilder(
      column: $table.sender, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get receivedAt => $composableBuilder(
      column: $table.receivedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankName => $composableBuilder(
      column: $table.bankName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isLinked => $composableBuilder(
      column: $table.isLinked, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get referenceNumber => $composableBuilder(
      column: $table.referenceNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rawHash => $composableBuilder(
      column: $table.rawHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parseStatus => $composableBuilder(
      column: $table.parseStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get matchedOrderId => $composableBuilder(
      column: $table.matchedOrderId,
      builder: (column) => ColumnOrderings(column));
}

class $$SmsRecordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SmsRecordsTableTable> {
  $$SmsRecordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sender =>
      $composableBuilder(column: $table.sender, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get receivedAt => $composableBuilder(
      column: $table.receivedAt, builder: (column) => column);

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<bool> get isLinked =>
      $composableBuilder(column: $table.isLinked, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get referenceNumber => $composableBuilder(
      column: $table.referenceNumber, builder: (column) => column);

  GeneratedColumn<String> get rawHash =>
      $composableBuilder(column: $table.rawHash, builder: (column) => column);

  GeneratedColumn<String> get parseStatus => $composableBuilder(
      column: $table.parseStatus, builder: (column) => column);

  GeneratedColumn<int> get matchedOrderId => $composableBuilder(
      column: $table.matchedOrderId, builder: (column) => column);

  Expression<T> ordersTableRefs<T extends Object>(
      Expression<T> Function($$OrdersTableTableAnnotationComposer a) f) {
    final $$OrdersTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ordersTable,
        getReferencedColumn: (t) => t.smsId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableTableAnnotationComposer(
              $db: $db,
              $table: $db.ordersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> familyTransfersTableRefs<T extends Object>(
      Expression<T> Function($$FamilyTransfersTableTableAnnotationComposer a)
          f) {
    final $$FamilyTransfersTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.familyTransfersTable,
            getReferencedColumn: (t) => t.smsProofId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FamilyTransfersTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.familyTransfersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$SmsRecordsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SmsRecordsTableTable,
    SmsRecordRow,
    $$SmsRecordsTableTableFilterComposer,
    $$SmsRecordsTableTableOrderingComposer,
    $$SmsRecordsTableTableAnnotationComposer,
    $$SmsRecordsTableTableCreateCompanionBuilder,
    $$SmsRecordsTableTableUpdateCompanionBuilder,
    (SmsRecordRow, $$SmsRecordsTableTableReferences),
    SmsRecordRow,
    PrefetchHooks Function(
        {bool ordersTableRefs, bool familyTransfersTableRefs})> {
  $$SmsRecordsTableTableTableManager(
      _$AppDatabase db, $SmsRecordsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SmsRecordsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SmsRecordsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SmsRecordsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> sender = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<double?> amount = const Value.absent(),
            Value<DateTime> receivedAt = const Value.absent(),
            Value<String?> bankName = const Value.absent(),
            Value<bool> isLinked = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<String?> referenceNumber = const Value.absent(),
            Value<String> rawHash = const Value.absent(),
            Value<String> parseStatus = const Value.absent(),
            Value<int?> matchedOrderId = const Value.absent(),
          }) =>
              SmsRecordsTableCompanion(
            id: id,
            sender: sender,
            body: body,
            amount: amount,
            receivedAt: receivedAt,
            bankName: bankName,
            isLinked: isLinked,
            currency: currency,
            referenceNumber: referenceNumber,
            rawHash: rawHash,
            parseStatus: parseStatus,
            matchedOrderId: matchedOrderId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String sender,
            required String body,
            Value<double?> amount = const Value.absent(),
            required DateTime receivedAt,
            Value<String?> bankName = const Value.absent(),
            Value<bool> isLinked = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<String?> referenceNumber = const Value.absent(),
            required String rawHash,
            Value<String> parseStatus = const Value.absent(),
            Value<int?> matchedOrderId = const Value.absent(),
          }) =>
              SmsRecordsTableCompanion.insert(
            id: id,
            sender: sender,
            body: body,
            amount: amount,
            receivedAt: receivedAt,
            bankName: bankName,
            isLinked: isLinked,
            currency: currency,
            referenceNumber: referenceNumber,
            rawHash: rawHash,
            parseStatus: parseStatus,
            matchedOrderId: matchedOrderId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SmsRecordsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {ordersTableRefs = false, familyTransfersTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (ordersTableRefs) db.ordersTable,
                if (familyTransfersTableRefs) db.familyTransfersTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ordersTableRefs)
                    await $_getPrefetchedData<SmsRecordRow,
                            $SmsRecordsTableTable, OrderRow>(
                        currentTable: table,
                        referencedTable: $$SmsRecordsTableTableReferences
                            ._ordersTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SmsRecordsTableTableReferences(db, table, p0)
                                .ordersTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.smsId == item.id),
                        typedResults: items),
                  if (familyTransfersTableRefs)
                    await $_getPrefetchedData<SmsRecordRow,
                            $SmsRecordsTableTable, FamilyTransferRow>(
                        currentTable: table,
                        referencedTable: $$SmsRecordsTableTableReferences
                            ._familyTransfersTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SmsRecordsTableTableReferences(db, table, p0)
                                .familyTransfersTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.smsProofId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SmsRecordsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SmsRecordsTableTable,
    SmsRecordRow,
    $$SmsRecordsTableTableFilterComposer,
    $$SmsRecordsTableTableOrderingComposer,
    $$SmsRecordsTableTableAnnotationComposer,
    $$SmsRecordsTableTableCreateCompanionBuilder,
    $$SmsRecordsTableTableUpdateCompanionBuilder,
    (SmsRecordRow, $$SmsRecordsTableTableReferences),
    SmsRecordRow,
    PrefetchHooks Function(
        {bool ordersTableRefs, bool familyTransfersTableRefs})>;
typedef $$OrdersTableTableCreateCompanionBuilder = OrdersTableCompanion
    Function({
  Value<int> id,
  required String title,
  required double amount,
  Value<String> currency,
  required DateTime dueDate,
  Value<String> status,
  Value<int?> categoryId,
  Value<int?> smsId,
  Value<String> planType,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$OrdersTableTableUpdateCompanionBuilder = OrdersTableCompanion
    Function({
  Value<int> id,
  Value<String> title,
  Value<double> amount,
  Value<String> currency,
  Value<DateTime> dueDate,
  Value<String> status,
  Value<int?> categoryId,
  Value<int?> smsId,
  Value<String> planType,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$OrdersTableTableReferences
    extends BaseReferences<_$AppDatabase, $OrdersTableTable, OrderRow> {
  $$OrdersTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTableTable _categoryIdTable(_$AppDatabase db) =>
      db.categoriesTable.createAlias($_aliasNameGenerator(
          db.ordersTable.categoryId, db.categoriesTable.id));

  $$CategoriesTableTableProcessedTableManager? get categoryId {
    final $_column = $_itemColumn<int>('category_id');
    if ($_column == null) return null;
    final manager =
        $$CategoriesTableTableTableManager($_db, $_db.categoriesTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SmsRecordsTableTable _smsIdTable(_$AppDatabase db) =>
      db.smsRecordsTable.createAlias(
          $_aliasNameGenerator(db.ordersTable.smsId, db.smsRecordsTable.id));

  $$SmsRecordsTableTableProcessedTableManager? get smsId {
    final $_column = $_itemColumn<int>('sms_id');
    if ($_column == null) return null;
    final manager =
        $$SmsRecordsTableTableTableManager($_db, $_db.smsRecordsTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_smsIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$InvoicesTableTable, List<InvoiceRow>>
      _invoicesTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.invoicesTable,
              aliasName: $_aliasNameGenerator(
                  db.ordersTable.id, db.invoicesTable.orderId));

  $$InvoicesTableTableProcessedTableManager get invoicesTableRefs {
    final manager = $$InvoicesTableTableTableManager($_db, $_db.invoicesTable)
        .filter((f) => f.orderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_invoicesTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$OrdersTableTableFilterComposer
    extends Composer<_$AppDatabase, $OrdersTableTable> {
  $$OrdersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get planType => $composableBuilder(
      column: $table.planType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$CategoriesTableTableFilterComposer get categoryId {
    final $$CategoriesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categoriesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableTableFilterComposer(
              $db: $db,
              $table: $db.categoriesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SmsRecordsTableTableFilterComposer get smsId {
    final $$SmsRecordsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.smsId,
        referencedTable: $db.smsRecordsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SmsRecordsTableTableFilterComposer(
              $db: $db,
              $table: $db.smsRecordsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> invoicesTableRefs(
      Expression<bool> Function($$InvoicesTableTableFilterComposer f) f) {
    final $$InvoicesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.invoicesTable,
        getReferencedColumn: (t) => t.orderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoicesTableTableFilterComposer(
              $db: $db,
              $table: $db.invoicesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$OrdersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdersTableTable> {
  $$OrdersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get planType => $composableBuilder(
      column: $table.planType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$CategoriesTableTableOrderingComposer get categoryId {
    final $$CategoriesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categoriesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableTableOrderingComposer(
              $db: $db,
              $table: $db.categoriesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SmsRecordsTableTableOrderingComposer get smsId {
    final $$SmsRecordsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.smsId,
        referencedTable: $db.smsRecordsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SmsRecordsTableTableOrderingComposer(
              $db: $db,
              $table: $db.smsRecordsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$OrdersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdersTableTable> {
  $$OrdersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get planType =>
      $composableBuilder(column: $table.planType, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CategoriesTableTableAnnotationComposer get categoryId {
    final $$CategoriesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categoriesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.categoriesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SmsRecordsTableTableAnnotationComposer get smsId {
    final $$SmsRecordsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.smsId,
        referencedTable: $db.smsRecordsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SmsRecordsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.smsRecordsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> invoicesTableRefs<T extends Object>(
      Expression<T> Function($$InvoicesTableTableAnnotationComposer a) f) {
    final $$InvoicesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.invoicesTable,
        getReferencedColumn: (t) => t.orderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InvoicesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.invoicesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$OrdersTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OrdersTableTable,
    OrderRow,
    $$OrdersTableTableFilterComposer,
    $$OrdersTableTableOrderingComposer,
    $$OrdersTableTableAnnotationComposer,
    $$OrdersTableTableCreateCompanionBuilder,
    $$OrdersTableTableUpdateCompanionBuilder,
    (OrderRow, $$OrdersTableTableReferences),
    OrderRow,
    PrefetchHooks Function(
        {bool categoryId, bool smsId, bool invoicesTableRefs})> {
  $$OrdersTableTableTableManager(_$AppDatabase db, $OrdersTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<DateTime> dueDate = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<int?> smsId = const Value.absent(),
            Value<String> planType = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              OrdersTableCompanion(
            id: id,
            title: title,
            amount: amount,
            currency: currency,
            dueDate: dueDate,
            status: status,
            categoryId: categoryId,
            smsId: smsId,
            planType: planType,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            required double amount,
            Value<String> currency = const Value.absent(),
            required DateTime dueDate,
            Value<String> status = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<int?> smsId = const Value.absent(),
            Value<String> planType = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              OrdersTableCompanion.insert(
            id: id,
            title: title,
            amount: amount,
            currency: currency,
            dueDate: dueDate,
            status: status,
            categoryId: categoryId,
            smsId: smsId,
            planType: planType,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$OrdersTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {categoryId = false, smsId = false, invoicesTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (invoicesTableRefs) db.invoicesTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (categoryId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoryId,
                    referencedTable:
                        $$OrdersTableTableReferences._categoryIdTable(db),
                    referencedColumn:
                        $$OrdersTableTableReferences._categoryIdTable(db).id,
                  ) as T;
                }
                if (smsId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.smsId,
                    referencedTable:
                        $$OrdersTableTableReferences._smsIdTable(db),
                    referencedColumn:
                        $$OrdersTableTableReferences._smsIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (invoicesTableRefs)
                    await $_getPrefetchedData<OrderRow, $OrdersTableTable,
                            InvoiceRow>(
                        currentTable: table,
                        referencedTable: $$OrdersTableTableReferences
                            ._invoicesTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$OrdersTableTableReferences(db, table, p0)
                                .invoicesTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.orderId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$OrdersTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OrdersTableTable,
    OrderRow,
    $$OrdersTableTableFilterComposer,
    $$OrdersTableTableOrderingComposer,
    $$OrdersTableTableAnnotationComposer,
    $$OrdersTableTableCreateCompanionBuilder,
    $$OrdersTableTableUpdateCompanionBuilder,
    (OrderRow, $$OrdersTableTableReferences),
    OrderRow,
    PrefetchHooks Function(
        {bool categoryId, bool smsId, bool invoicesTableRefs})>;
typedef $$InvoicesTableTableCreateCompanionBuilder = InvoicesTableCompanion
    Function({
  Value<int> id,
  required int orderId,
  Value<String?> pdfPath,
  Value<DateTime> createdAt,
  Value<String?> smsProof,
  required double totalAmount,
  Value<String> currency,
  required String invoiceNumber,
});
typedef $$InvoicesTableTableUpdateCompanionBuilder = InvoicesTableCompanion
    Function({
  Value<int> id,
  Value<int> orderId,
  Value<String?> pdfPath,
  Value<DateTime> createdAt,
  Value<String?> smsProof,
  Value<double> totalAmount,
  Value<String> currency,
  Value<String> invoiceNumber,
});

final class $$InvoicesTableTableReferences
    extends BaseReferences<_$AppDatabase, $InvoicesTableTable, InvoiceRow> {
  $$InvoicesTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $OrdersTableTable _orderIdTable(_$AppDatabase db) =>
      db.ordersTable.createAlias(
          $_aliasNameGenerator(db.invoicesTable.orderId, db.ordersTable.id));

  $$OrdersTableTableProcessedTableManager get orderId {
    final $_column = $_itemColumn<int>('order_id')!;

    final manager = $$OrdersTableTableTableManager($_db, $_db.ordersTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$InvoicesTableTableFilterComposer
    extends Composer<_$AppDatabase, $InvoicesTableTable> {
  $$InvoicesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pdfPath => $composableBuilder(
      column: $table.pdfPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get smsProof => $composableBuilder(
      column: $table.smsProof, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get invoiceNumber => $composableBuilder(
      column: $table.invoiceNumber, builder: (column) => ColumnFilters(column));

  $$OrdersTableTableFilterComposer get orderId {
    final $$OrdersTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.ordersTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableTableFilterComposer(
              $db: $db,
              $table: $db.ordersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InvoicesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InvoicesTableTable> {
  $$InvoicesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pdfPath => $composableBuilder(
      column: $table.pdfPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get smsProof => $composableBuilder(
      column: $table.smsProof, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get invoiceNumber => $composableBuilder(
      column: $table.invoiceNumber,
      builder: (column) => ColumnOrderings(column));

  $$OrdersTableTableOrderingComposer get orderId {
    final $$OrdersTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.ordersTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableTableOrderingComposer(
              $db: $db,
              $table: $db.ordersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InvoicesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvoicesTableTable> {
  $$InvoicesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pdfPath =>
      $composableBuilder(column: $table.pdfPath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get smsProof =>
      $composableBuilder(column: $table.smsProof, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get invoiceNumber => $composableBuilder(
      column: $table.invoiceNumber, builder: (column) => column);

  $$OrdersTableTableAnnotationComposer get orderId {
    final $$OrdersTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.orderId,
        referencedTable: $db.ordersTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableTableAnnotationComposer(
              $db: $db,
              $table: $db.ordersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InvoicesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InvoicesTableTable,
    InvoiceRow,
    $$InvoicesTableTableFilterComposer,
    $$InvoicesTableTableOrderingComposer,
    $$InvoicesTableTableAnnotationComposer,
    $$InvoicesTableTableCreateCompanionBuilder,
    $$InvoicesTableTableUpdateCompanionBuilder,
    (InvoiceRow, $$InvoicesTableTableReferences),
    InvoiceRow,
    PrefetchHooks Function({bool orderId})> {
  $$InvoicesTableTableTableManager(_$AppDatabase db, $InvoicesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvoicesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvoicesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InvoicesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> orderId = const Value.absent(),
            Value<String?> pdfPath = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String?> smsProof = const Value.absent(),
            Value<double> totalAmount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<String> invoiceNumber = const Value.absent(),
          }) =>
              InvoicesTableCompanion(
            id: id,
            orderId: orderId,
            pdfPath: pdfPath,
            createdAt: createdAt,
            smsProof: smsProof,
            totalAmount: totalAmount,
            currency: currency,
            invoiceNumber: invoiceNumber,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int orderId,
            Value<String?> pdfPath = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String?> smsProof = const Value.absent(),
            required double totalAmount,
            Value<String> currency = const Value.absent(),
            required String invoiceNumber,
          }) =>
              InvoicesTableCompanion.insert(
            id: id,
            orderId: orderId,
            pdfPath: pdfPath,
            createdAt: createdAt,
            smsProof: smsProof,
            totalAmount: totalAmount,
            currency: currency,
            invoiceNumber: invoiceNumber,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InvoicesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({orderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (orderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.orderId,
                    referencedTable:
                        $$InvoicesTableTableReferences._orderIdTable(db),
                    referencedColumn:
                        $$InvoicesTableTableReferences._orderIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$InvoicesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InvoicesTableTable,
    InvoiceRow,
    $$InvoicesTableTableFilterComposer,
    $$InvoicesTableTableOrderingComposer,
    $$InvoicesTableTableAnnotationComposer,
    $$InvoicesTableTableCreateCompanionBuilder,
    $$InvoicesTableTableUpdateCompanionBuilder,
    (InvoiceRow, $$InvoicesTableTableReferences),
    InvoiceRow,
    PrefetchHooks Function({bool orderId})>;
typedef $$UserPlansTableTableCreateCompanionBuilder = UserPlansTableCompanion
    Function({
  Value<int> id,
  required String planType,
  Value<double> monthlyBudget,
  Value<String> currency,
  required DateTime startDate,
  Value<bool> isActive,
});
typedef $$UserPlansTableTableUpdateCompanionBuilder = UserPlansTableCompanion
    Function({
  Value<int> id,
  Value<String> planType,
  Value<double> monthlyBudget,
  Value<String> currency,
  Value<DateTime> startDate,
  Value<bool> isActive,
});

class $$UserPlansTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserPlansTableTable> {
  $$UserPlansTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get planType => $composableBuilder(
      column: $table.planType, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get monthlyBudget => $composableBuilder(
      column: $table.monthlyBudget, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));
}

class $$UserPlansTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserPlansTableTable> {
  $$UserPlansTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get planType => $composableBuilder(
      column: $table.planType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get monthlyBudget => $composableBuilder(
      column: $table.monthlyBudget,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));
}

class $$UserPlansTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserPlansTableTable> {
  $$UserPlansTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get planType =>
      $composableBuilder(column: $table.planType, builder: (column) => column);

  GeneratedColumn<double> get monthlyBudget => $composableBuilder(
      column: $table.monthlyBudget, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$UserPlansTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserPlansTableTable,
    UserPlanRow,
    $$UserPlansTableTableFilterComposer,
    $$UserPlansTableTableOrderingComposer,
    $$UserPlansTableTableAnnotationComposer,
    $$UserPlansTableTableCreateCompanionBuilder,
    $$UserPlansTableTableUpdateCompanionBuilder,
    (
      UserPlanRow,
      BaseReferences<_$AppDatabase, $UserPlansTableTable, UserPlanRow>
    ),
    UserPlanRow,
    PrefetchHooks Function()> {
  $$UserPlansTableTableTableManager(
      _$AppDatabase db, $UserPlansTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPlansTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPlansTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserPlansTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> planType = const Value.absent(),
            Value<double> monthlyBudget = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) =>
              UserPlansTableCompanion(
            id: id,
            planType: planType,
            monthlyBudget: monthlyBudget,
            currency: currency,
            startDate: startDate,
            isActive: isActive,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String planType,
            Value<double> monthlyBudget = const Value.absent(),
            Value<String> currency = const Value.absent(),
            required DateTime startDate,
            Value<bool> isActive = const Value.absent(),
          }) =>
              UserPlansTableCompanion.insert(
            id: id,
            planType: planType,
            monthlyBudget: monthlyBudget,
            currency: currency,
            startDate: startDate,
            isActive: isActive,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserPlansTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserPlansTableTable,
    UserPlanRow,
    $$UserPlansTableTableFilterComposer,
    $$UserPlansTableTableOrderingComposer,
    $$UserPlansTableTableAnnotationComposer,
    $$UserPlansTableTableCreateCompanionBuilder,
    $$UserPlansTableTableUpdateCompanionBuilder,
    (
      UserPlanRow,
      BaseReferences<_$AppDatabase, $UserPlansTableTable, UserPlanRow>
    ),
    UserPlanRow,
    PrefetchHooks Function()>;
typedef $$RecurringCommitmentsTableTableCreateCompanionBuilder
    = RecurringCommitmentsTableCompanion Function({
  Value<int> id,
  required String title,
  required double amount,
  Value<String> currency,
  required RecurrenceType recurrenceType,
  required DateTime startDate,
  required DateTime nextDueDate,
  Value<String> status,
  Value<int?> categoryId,
  Value<String?> notes,
  Value<bool> notifyBefore,
  Value<int> notifyDaysBefore,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$RecurringCommitmentsTableTableUpdateCompanionBuilder
    = RecurringCommitmentsTableCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<double> amount,
  Value<String> currency,
  Value<RecurrenceType> recurrenceType,
  Value<DateTime> startDate,
  Value<DateTime> nextDueDate,
  Value<String> status,
  Value<int?> categoryId,
  Value<String?> notes,
  Value<bool> notifyBefore,
  Value<int> notifyDaysBefore,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$RecurringCommitmentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecurringCommitmentsTableTable> {
  $$RecurringCommitmentsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecurrenceType, RecurrenceType, int>
      get recurrenceType => $composableBuilder(
          column: $table.recurrenceType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get nextDueDate => $composableBuilder(
      column: $table.nextDueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get notifyBefore => $composableBuilder(
      column: $table.notifyBefore, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get notifyDaysBefore => $composableBuilder(
      column: $table.notifyDaysBefore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$RecurringCommitmentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurringCommitmentsTableTable> {
  $$RecurringCommitmentsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get recurrenceType => $composableBuilder(
      column: $table.recurrenceType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get nextDueDate => $composableBuilder(
      column: $table.nextDueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get notifyBefore => $composableBuilder(
      column: $table.notifyBefore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get notifyDaysBefore => $composableBuilder(
      column: $table.notifyDaysBefore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$RecurringCommitmentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurringCommitmentsTableTable> {
  $$RecurringCommitmentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecurrenceType, int> get recurrenceType =>
      $composableBuilder(
          column: $table.recurrenceType, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get nextDueDate => $composableBuilder(
      column: $table.nextDueDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get notifyBefore => $composableBuilder(
      column: $table.notifyBefore, builder: (column) => column);

  GeneratedColumn<int> get notifyDaysBefore => $composableBuilder(
      column: $table.notifyDaysBefore, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$RecurringCommitmentsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecurringCommitmentsTableTable,
    RecurringCommitmentRow,
    $$RecurringCommitmentsTableTableFilterComposer,
    $$RecurringCommitmentsTableTableOrderingComposer,
    $$RecurringCommitmentsTableTableAnnotationComposer,
    $$RecurringCommitmentsTableTableCreateCompanionBuilder,
    $$RecurringCommitmentsTableTableUpdateCompanionBuilder,
    (
      RecurringCommitmentRow,
      BaseReferences<_$AppDatabase, $RecurringCommitmentsTableTable,
          RecurringCommitmentRow>
    ),
    RecurringCommitmentRow,
    PrefetchHooks Function()> {
  $$RecurringCommitmentsTableTableTableManager(
      _$AppDatabase db, $RecurringCommitmentsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurringCommitmentsTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$RecurringCommitmentsTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecurringCommitmentsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<RecurrenceType> recurrenceType = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<DateTime> nextDueDate = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> notifyBefore = const Value.absent(),
            Value<int> notifyDaysBefore = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              RecurringCommitmentsTableCompanion(
            id: id,
            title: title,
            amount: amount,
            currency: currency,
            recurrenceType: recurrenceType,
            startDate: startDate,
            nextDueDate: nextDueDate,
            status: status,
            categoryId: categoryId,
            notes: notes,
            notifyBefore: notifyBefore,
            notifyDaysBefore: notifyDaysBefore,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            required double amount,
            Value<String> currency = const Value.absent(),
            required RecurrenceType recurrenceType,
            required DateTime startDate,
            required DateTime nextDueDate,
            Value<String> status = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> notifyBefore = const Value.absent(),
            Value<int> notifyDaysBefore = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              RecurringCommitmentsTableCompanion.insert(
            id: id,
            title: title,
            amount: amount,
            currency: currency,
            recurrenceType: recurrenceType,
            startDate: startDate,
            nextDueDate: nextDueDate,
            status: status,
            categoryId: categoryId,
            notes: notes,
            notifyBefore: notifyBefore,
            notifyDaysBefore: notifyDaysBefore,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RecurringCommitmentsTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $RecurringCommitmentsTableTable,
        RecurringCommitmentRow,
        $$RecurringCommitmentsTableTableFilterComposer,
        $$RecurringCommitmentsTableTableOrderingComposer,
        $$RecurringCommitmentsTableTableAnnotationComposer,
        $$RecurringCommitmentsTableTableCreateCompanionBuilder,
        $$RecurringCommitmentsTableTableUpdateCompanionBuilder,
        (
          RecurringCommitmentRow,
          BaseReferences<_$AppDatabase, $RecurringCommitmentsTableTable,
              RecurringCommitmentRow>
        ),
        RecurringCommitmentRow,
        PrefetchHooks Function()>;
typedef $$FamilyTransfersTableTableCreateCompanionBuilder
    = FamilyTransfersTableCompanion Function({
  Value<int> id,
  required String recipientName,
  Value<String> relationship,
  required double amount,
  Value<String> currency,
  Value<double?> amountInBaseCurrency,
  required DateTime transferDate,
  Value<String?> notes,
  Value<String> status,
  Value<int?> smsProofId,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$FamilyTransfersTableTableUpdateCompanionBuilder
    = FamilyTransfersTableCompanion Function({
  Value<int> id,
  Value<String> recipientName,
  Value<String> relationship,
  Value<double> amount,
  Value<String> currency,
  Value<double?> amountInBaseCurrency,
  Value<DateTime> transferDate,
  Value<String?> notes,
  Value<String> status,
  Value<int?> smsProofId,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$FamilyTransfersTableTableReferences extends BaseReferences<
    _$AppDatabase, $FamilyTransfersTableTable, FamilyTransferRow> {
  $$FamilyTransfersTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $SmsRecordsTableTable _smsProofIdTable(_$AppDatabase db) =>
      db.smsRecordsTable.createAlias($_aliasNameGenerator(
          db.familyTransfersTable.smsProofId, db.smsRecordsTable.id));

  $$SmsRecordsTableTableProcessedTableManager? get smsProofId {
    final $_column = $_itemColumn<int>('sms_proof_id');
    if ($_column == null) return null;
    final manager =
        $$SmsRecordsTableTableTableManager($_db, $_db.smsRecordsTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_smsProofIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FamilyTransfersTableTableFilterComposer
    extends Composer<_$AppDatabase, $FamilyTransfersTableTable> {
  $$FamilyTransfersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recipientName => $composableBuilder(
      column: $table.recipientName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get relationship => $composableBuilder(
      column: $table.relationship, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amountInBaseCurrency => $composableBuilder(
      column: $table.amountInBaseCurrency,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get transferDate => $composableBuilder(
      column: $table.transferDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$SmsRecordsTableTableFilterComposer get smsProofId {
    final $$SmsRecordsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.smsProofId,
        referencedTable: $db.smsRecordsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SmsRecordsTableTableFilterComposer(
              $db: $db,
              $table: $db.smsRecordsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FamilyTransfersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FamilyTransfersTableTable> {
  $$FamilyTransfersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recipientName => $composableBuilder(
      column: $table.recipientName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get relationship => $composableBuilder(
      column: $table.relationship,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amountInBaseCurrency => $composableBuilder(
      column: $table.amountInBaseCurrency,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get transferDate => $composableBuilder(
      column: $table.transferDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$SmsRecordsTableTableOrderingComposer get smsProofId {
    final $$SmsRecordsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.smsProofId,
        referencedTable: $db.smsRecordsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SmsRecordsTableTableOrderingComposer(
              $db: $db,
              $table: $db.smsRecordsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FamilyTransfersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FamilyTransfersTableTable> {
  $$FamilyTransfersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get recipientName => $composableBuilder(
      column: $table.recipientName, builder: (column) => column);

  GeneratedColumn<String> get relationship => $composableBuilder(
      column: $table.relationship, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<double> get amountInBaseCurrency => $composableBuilder(
      column: $table.amountInBaseCurrency, builder: (column) => column);

  GeneratedColumn<DateTime> get transferDate => $composableBuilder(
      column: $table.transferDate, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SmsRecordsTableTableAnnotationComposer get smsProofId {
    final $$SmsRecordsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.smsProofId,
        referencedTable: $db.smsRecordsTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SmsRecordsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.smsRecordsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FamilyTransfersTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FamilyTransfersTableTable,
    FamilyTransferRow,
    $$FamilyTransfersTableTableFilterComposer,
    $$FamilyTransfersTableTableOrderingComposer,
    $$FamilyTransfersTableTableAnnotationComposer,
    $$FamilyTransfersTableTableCreateCompanionBuilder,
    $$FamilyTransfersTableTableUpdateCompanionBuilder,
    (FamilyTransferRow, $$FamilyTransfersTableTableReferences),
    FamilyTransferRow,
    PrefetchHooks Function({bool smsProofId})> {
  $$FamilyTransfersTableTableTableManager(
      _$AppDatabase db, $FamilyTransfersTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FamilyTransfersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FamilyTransfersTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FamilyTransfersTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> recipientName = const Value.absent(),
            Value<String> relationship = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<double?> amountInBaseCurrency = const Value.absent(),
            Value<DateTime> transferDate = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int?> smsProofId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              FamilyTransfersTableCompanion(
            id: id,
            recipientName: recipientName,
            relationship: relationship,
            amount: amount,
            currency: currency,
            amountInBaseCurrency: amountInBaseCurrency,
            transferDate: transferDate,
            notes: notes,
            status: status,
            smsProofId: smsProofId,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String recipientName,
            Value<String> relationship = const Value.absent(),
            required double amount,
            Value<String> currency = const Value.absent(),
            Value<double?> amountInBaseCurrency = const Value.absent(),
            required DateTime transferDate,
            Value<String?> notes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int?> smsProofId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              FamilyTransfersTableCompanion.insert(
            id: id,
            recipientName: recipientName,
            relationship: relationship,
            amount: amount,
            currency: currency,
            amountInBaseCurrency: amountInBaseCurrency,
            transferDate: transferDate,
            notes: notes,
            status: status,
            smsProofId: smsProofId,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FamilyTransfersTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({smsProofId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (smsProofId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.smsProofId,
                    referencedTable: $$FamilyTransfersTableTableReferences
                        ._smsProofIdTable(db),
                    referencedColumn: $$FamilyTransfersTableTableReferences
                        ._smsProofIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FamilyTransfersTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $FamilyTransfersTableTable,
        FamilyTransferRow,
        $$FamilyTransfersTableTableFilterComposer,
        $$FamilyTransfersTableTableOrderingComposer,
        $$FamilyTransfersTableTableAnnotationComposer,
        $$FamilyTransfersTableTableCreateCompanionBuilder,
        $$FamilyTransfersTableTableUpdateCompanionBuilder,
        (FamilyTransferRow, $$FamilyTransfersTableTableReferences),
        FamilyTransferRow,
        PrefetchHooks Function({bool smsProofId})>;
typedef $$SavingsGoalsTableTableCreateCompanionBuilder
    = SavingsGoalsTableCompanion Function({
  Value<int> id,
  required String title,
  Value<String?> description,
  required double targetAmount,
  Value<double> currentAmount,
  Value<String> currency,
  Value<DateTime?> targetDate,
  Value<int?> categoryId,
  Value<String> status,
  Value<bool> notifyOnProgress,
  Value<int> notifyPercentage,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$SavingsGoalsTableTableUpdateCompanionBuilder
    = SavingsGoalsTableCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String?> description,
  Value<double> targetAmount,
  Value<double> currentAmount,
  Value<String> currency,
  Value<DateTime?> targetDate,
  Value<int?> categoryId,
  Value<String> status,
  Value<bool> notifyOnProgress,
  Value<int> notifyPercentage,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$SavingsGoalsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTableTable> {
  $$SavingsGoalsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get targetAmount => $composableBuilder(
      column: $table.targetAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get currentAmount => $composableBuilder(
      column: $table.currentAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get notifyOnProgress => $composableBuilder(
      column: $table.notifyOnProgress,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get notifyPercentage => $composableBuilder(
      column: $table.notifyPercentage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$SavingsGoalsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTableTable> {
  $$SavingsGoalsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get targetAmount => $composableBuilder(
      column: $table.targetAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get currentAmount => $composableBuilder(
      column: $table.currentAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get notifyOnProgress => $composableBuilder(
      column: $table.notifyOnProgress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get notifyPercentage => $composableBuilder(
      column: $table.notifyPercentage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$SavingsGoalsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTableTable> {
  $$SavingsGoalsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<double> get targetAmount => $composableBuilder(
      column: $table.targetAmount, builder: (column) => column);

  GeneratedColumn<double> get currentAmount => $composableBuilder(
      column: $table.currentAmount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<DateTime> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get notifyOnProgress => $composableBuilder(
      column: $table.notifyOnProgress, builder: (column) => column);

  GeneratedColumn<int> get notifyPercentage => $composableBuilder(
      column: $table.notifyPercentage, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SavingsGoalsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SavingsGoalsTableTable,
    SavingsGoalRow,
    $$SavingsGoalsTableTableFilterComposer,
    $$SavingsGoalsTableTableOrderingComposer,
    $$SavingsGoalsTableTableAnnotationComposer,
    $$SavingsGoalsTableTableCreateCompanionBuilder,
    $$SavingsGoalsTableTableUpdateCompanionBuilder,
    (
      SavingsGoalRow,
      BaseReferences<_$AppDatabase, $SavingsGoalsTableTable, SavingsGoalRow>
    ),
    SavingsGoalRow,
    PrefetchHooks Function()> {
  $$SavingsGoalsTableTableTableManager(
      _$AppDatabase db, $SavingsGoalsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavingsGoalsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavingsGoalsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavingsGoalsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<double> targetAmount = const Value.absent(),
            Value<double> currentAmount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<DateTime?> targetDate = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<bool> notifyOnProgress = const Value.absent(),
            Value<int> notifyPercentage = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              SavingsGoalsTableCompanion(
            id: id,
            title: title,
            description: description,
            targetAmount: targetAmount,
            currentAmount: currentAmount,
            currency: currency,
            targetDate: targetDate,
            categoryId: categoryId,
            status: status,
            notifyOnProgress: notifyOnProgress,
            notifyPercentage: notifyPercentage,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            Value<String?> description = const Value.absent(),
            required double targetAmount,
            Value<double> currentAmount = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<DateTime?> targetDate = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<bool> notifyOnProgress = const Value.absent(),
            Value<int> notifyPercentage = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              SavingsGoalsTableCompanion.insert(
            id: id,
            title: title,
            description: description,
            targetAmount: targetAmount,
            currentAmount: currentAmount,
            currency: currency,
            targetDate: targetDate,
            categoryId: categoryId,
            status: status,
            notifyOnProgress: notifyOnProgress,
            notifyPercentage: notifyPercentage,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SavingsGoalsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SavingsGoalsTableTable,
    SavingsGoalRow,
    $$SavingsGoalsTableTableFilterComposer,
    $$SavingsGoalsTableTableOrderingComposer,
    $$SavingsGoalsTableTableAnnotationComposer,
    $$SavingsGoalsTableTableCreateCompanionBuilder,
    $$SavingsGoalsTableTableUpdateCompanionBuilder,
    (
      SavingsGoalRow,
      BaseReferences<_$AppDatabase, $SavingsGoalsTableTable, SavingsGoalRow>
    ),
    SavingsGoalRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableTableManager get categoriesTable =>
      $$CategoriesTableTableTableManager(_db, _db.categoriesTable);
  $$SmsRecordsTableTableTableManager get smsRecordsTable =>
      $$SmsRecordsTableTableTableManager(_db, _db.smsRecordsTable);
  $$OrdersTableTableTableManager get ordersTable =>
      $$OrdersTableTableTableManager(_db, _db.ordersTable);
  $$InvoicesTableTableTableManager get invoicesTable =>
      $$InvoicesTableTableTableManager(_db, _db.invoicesTable);
  $$UserPlansTableTableTableManager get userPlansTable =>
      $$UserPlansTableTableTableManager(_db, _db.userPlansTable);
  $$RecurringCommitmentsTableTableTableManager get recurringCommitmentsTable =>
      $$RecurringCommitmentsTableTableTableManager(
          _db, _db.recurringCommitmentsTable);
  $$FamilyTransfersTableTableTableManager get familyTransfersTable =>
      $$FamilyTransfersTableTableTableManager(_db, _db.familyTransfersTable);
  $$SavingsGoalsTableTableTableManager get savingsGoalsTable =>
      $$SavingsGoalsTableTableTableManager(_db, _db.savingsGoalsTable);
}
