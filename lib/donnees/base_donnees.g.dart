// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_donnees.dart';

// ignore_for_file: type=lint
class $ProfilsTable extends Profils with TableInfo<$ProfilsTable, Profil> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomCompletMeta =
      const VerificationMeta('nomComplet');
  @override
  late final GeneratedColumn<String> nomComplet = GeneratedColumn<String>(
      'nom_complet', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _titreMeta = const VerificationMeta('titre');
  @override
  late final GeneratedColumn<String> titre = GeneratedColumn<String>(
      'titre', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _organisationMeta =
      const VerificationMeta('organisation');
  @override
  late final GeneratedColumn<String> organisation = GeneratedColumn<String>(
      'organisation', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _telephoneMeta =
      const VerificationMeta('telephone');
  @override
  late final GeneratedColumn<String> telephone = GeneratedColumn<String>(
      'telephone', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _localisationMeta =
      const VerificationMeta('localisation');
  @override
  late final GeneratedColumn<String> localisation = GeneratedColumn<String>(
      'localisation', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  @override
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
      'bio', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _avatarPathMeta =
      const VerificationMeta('avatarPath');
  @override
  late final GeneratedColumn<String> avatarPath = GeneratedColumn<String>(
      'avatar_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _onboardingTermineMeta =
      const VerificationMeta('onboardingTermine');
  @override
  late final GeneratedColumn<bool> onboardingTermine = GeneratedColumn<bool>(
      'onboarding_termine', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("onboarding_termine" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _creeLeMeta = const VerificationMeta('creeLe');
  @override
  late final GeneratedColumn<DateTime> creeLe = GeneratedColumn<DateTime>(
      'cree_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _modifieLeMeta =
      const VerificationMeta('modifieLe');
  @override
  late final GeneratedColumn<DateTime> modifieLe = GeneratedColumn<DateTime>(
      'modifie_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        nomComplet,
        titre,
        organisation,
        email,
        telephone,
        localisation,
        bio,
        avatarPath,
        onboardingTermine,
        creeLe,
        modifieLe
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profils';
  @override
  VerificationContext validateIntegrity(Insertable<Profil> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom_complet')) {
      context.handle(
          _nomCompletMeta,
          nomComplet.isAcceptableOrUnknown(
              data['nom_complet']!, _nomCompletMeta));
    }
    if (data.containsKey('titre')) {
      context.handle(
          _titreMeta, titre.isAcceptableOrUnknown(data['titre']!, _titreMeta));
    }
    if (data.containsKey('organisation')) {
      context.handle(
          _organisationMeta,
          organisation.isAcceptableOrUnknown(
              data['organisation']!, _organisationMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('telephone')) {
      context.handle(_telephoneMeta,
          telephone.isAcceptableOrUnknown(data['telephone']!, _telephoneMeta));
    }
    if (data.containsKey('localisation')) {
      context.handle(
          _localisationMeta,
          localisation.isAcceptableOrUnknown(
              data['localisation']!, _localisationMeta));
    }
    if (data.containsKey('bio')) {
      context.handle(
          _bioMeta, bio.isAcceptableOrUnknown(data['bio']!, _bioMeta));
    }
    if (data.containsKey('avatar_path')) {
      context.handle(
          _avatarPathMeta,
          avatarPath.isAcceptableOrUnknown(
              data['avatar_path']!, _avatarPathMeta));
    }
    if (data.containsKey('onboarding_termine')) {
      context.handle(
          _onboardingTermineMeta,
          onboardingTermine.isAcceptableOrUnknown(
              data['onboarding_termine']!, _onboardingTermineMeta));
    }
    if (data.containsKey('cree_le')) {
      context.handle(_creeLeMeta,
          creeLe.isAcceptableOrUnknown(data['cree_le']!, _creeLeMeta));
    }
    if (data.containsKey('modifie_le')) {
      context.handle(_modifieLeMeta,
          modifieLe.isAcceptableOrUnknown(data['modifie_le']!, _modifieLeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profil map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profil(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nomComplet: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nom_complet'])!,
      titre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}titre'])!,
      organisation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}organisation'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email'])!,
      telephone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}telephone'])!,
      localisation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}localisation'])!,
      bio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bio'])!,
      avatarPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_path']),
      onboardingTermine: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}onboarding_termine'])!,
      creeLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cree_le'])!,
      modifieLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}modifie_le'])!,
    );
  }

  @override
  $ProfilsTable createAlias(String alias) {
    return $ProfilsTable(attachedDatabase, alias);
  }
}

class Profil extends DataClass implements Insertable<Profil> {
  final int id;
  final String nomComplet;
  final String titre;
  final String organisation;
  final String email;
  final String telephone;
  final String localisation;
  final String bio;
  final String? avatarPath;
  final bool onboardingTermine;
  final DateTime creeLe;
  final DateTime modifieLe;
  const Profil(
      {required this.id,
      required this.nomComplet,
      required this.titre,
      required this.organisation,
      required this.email,
      required this.telephone,
      required this.localisation,
      required this.bio,
      this.avatarPath,
      required this.onboardingTermine,
      required this.creeLe,
      required this.modifieLe});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom_complet'] = Variable<String>(nomComplet);
    map['titre'] = Variable<String>(titre);
    map['organisation'] = Variable<String>(organisation);
    map['email'] = Variable<String>(email);
    map['telephone'] = Variable<String>(telephone);
    map['localisation'] = Variable<String>(localisation);
    map['bio'] = Variable<String>(bio);
    if (!nullToAbsent || avatarPath != null) {
      map['avatar_path'] = Variable<String>(avatarPath);
    }
    map['onboarding_termine'] = Variable<bool>(onboardingTermine);
    map['cree_le'] = Variable<DateTime>(creeLe);
    map['modifie_le'] = Variable<DateTime>(modifieLe);
    return map;
  }

  ProfilsCompanion toCompanion(bool nullToAbsent) {
    return ProfilsCompanion(
      id: Value(id),
      nomComplet: Value(nomComplet),
      titre: Value(titre),
      organisation: Value(organisation),
      email: Value(email),
      telephone: Value(telephone),
      localisation: Value(localisation),
      bio: Value(bio),
      avatarPath: avatarPath == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarPath),
      onboardingTermine: Value(onboardingTermine),
      creeLe: Value(creeLe),
      modifieLe: Value(modifieLe),
    );
  }

  factory Profil.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profil(
      id: serializer.fromJson<int>(json['id']),
      nomComplet: serializer.fromJson<String>(json['nomComplet']),
      titre: serializer.fromJson<String>(json['titre']),
      organisation: serializer.fromJson<String>(json['organisation']),
      email: serializer.fromJson<String>(json['email']),
      telephone: serializer.fromJson<String>(json['telephone']),
      localisation: serializer.fromJson<String>(json['localisation']),
      bio: serializer.fromJson<String>(json['bio']),
      avatarPath: serializer.fromJson<String?>(json['avatarPath']),
      onboardingTermine: serializer.fromJson<bool>(json['onboardingTermine']),
      creeLe: serializer.fromJson<DateTime>(json['creeLe']),
      modifieLe: serializer.fromJson<DateTime>(json['modifieLe']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nomComplet': serializer.toJson<String>(nomComplet),
      'titre': serializer.toJson<String>(titre),
      'organisation': serializer.toJson<String>(organisation),
      'email': serializer.toJson<String>(email),
      'telephone': serializer.toJson<String>(telephone),
      'localisation': serializer.toJson<String>(localisation),
      'bio': serializer.toJson<String>(bio),
      'avatarPath': serializer.toJson<String?>(avatarPath),
      'onboardingTermine': serializer.toJson<bool>(onboardingTermine),
      'creeLe': serializer.toJson<DateTime>(creeLe),
      'modifieLe': serializer.toJson<DateTime>(modifieLe),
    };
  }

  Profil copyWith(
          {int? id,
          String? nomComplet,
          String? titre,
          String? organisation,
          String? email,
          String? telephone,
          String? localisation,
          String? bio,
          Value<String?> avatarPath = const Value.absent(),
          bool? onboardingTermine,
          DateTime? creeLe,
          DateTime? modifieLe}) =>
      Profil(
        id: id ?? this.id,
        nomComplet: nomComplet ?? this.nomComplet,
        titre: titre ?? this.titre,
        organisation: organisation ?? this.organisation,
        email: email ?? this.email,
        telephone: telephone ?? this.telephone,
        localisation: localisation ?? this.localisation,
        bio: bio ?? this.bio,
        avatarPath: avatarPath.present ? avatarPath.value : this.avatarPath,
        onboardingTermine: onboardingTermine ?? this.onboardingTermine,
        creeLe: creeLe ?? this.creeLe,
        modifieLe: modifieLe ?? this.modifieLe,
      );
  Profil copyWithCompanion(ProfilsCompanion data) {
    return Profil(
      id: data.id.present ? data.id.value : this.id,
      nomComplet:
          data.nomComplet.present ? data.nomComplet.value : this.nomComplet,
      titre: data.titre.present ? data.titre.value : this.titre,
      organisation: data.organisation.present
          ? data.organisation.value
          : this.organisation,
      email: data.email.present ? data.email.value : this.email,
      telephone: data.telephone.present ? data.telephone.value : this.telephone,
      localisation: data.localisation.present
          ? data.localisation.value
          : this.localisation,
      bio: data.bio.present ? data.bio.value : this.bio,
      avatarPath:
          data.avatarPath.present ? data.avatarPath.value : this.avatarPath,
      onboardingTermine: data.onboardingTermine.present
          ? data.onboardingTermine.value
          : this.onboardingTermine,
      creeLe: data.creeLe.present ? data.creeLe.value : this.creeLe,
      modifieLe: data.modifieLe.present ? data.modifieLe.value : this.modifieLe,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profil(')
          ..write('id: $id, ')
          ..write('nomComplet: $nomComplet, ')
          ..write('titre: $titre, ')
          ..write('organisation: $organisation, ')
          ..write('email: $email, ')
          ..write('telephone: $telephone, ')
          ..write('localisation: $localisation, ')
          ..write('bio: $bio, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('onboardingTermine: $onboardingTermine, ')
          ..write('creeLe: $creeLe, ')
          ..write('modifieLe: $modifieLe')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      nomComplet,
      titre,
      organisation,
      email,
      telephone,
      localisation,
      bio,
      avatarPath,
      onboardingTermine,
      creeLe,
      modifieLe);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profil &&
          other.id == this.id &&
          other.nomComplet == this.nomComplet &&
          other.titre == this.titre &&
          other.organisation == this.organisation &&
          other.email == this.email &&
          other.telephone == this.telephone &&
          other.localisation == this.localisation &&
          other.bio == this.bio &&
          other.avatarPath == this.avatarPath &&
          other.onboardingTermine == this.onboardingTermine &&
          other.creeLe == this.creeLe &&
          other.modifieLe == this.modifieLe);
}

class ProfilsCompanion extends UpdateCompanion<Profil> {
  final Value<int> id;
  final Value<String> nomComplet;
  final Value<String> titre;
  final Value<String> organisation;
  final Value<String> email;
  final Value<String> telephone;
  final Value<String> localisation;
  final Value<String> bio;
  final Value<String?> avatarPath;
  final Value<bool> onboardingTermine;
  final Value<DateTime> creeLe;
  final Value<DateTime> modifieLe;
  const ProfilsCompanion({
    this.id = const Value.absent(),
    this.nomComplet = const Value.absent(),
    this.titre = const Value.absent(),
    this.organisation = const Value.absent(),
    this.email = const Value.absent(),
    this.telephone = const Value.absent(),
    this.localisation = const Value.absent(),
    this.bio = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.onboardingTermine = const Value.absent(),
    this.creeLe = const Value.absent(),
    this.modifieLe = const Value.absent(),
  });
  ProfilsCompanion.insert({
    this.id = const Value.absent(),
    this.nomComplet = const Value.absent(),
    this.titre = const Value.absent(),
    this.organisation = const Value.absent(),
    this.email = const Value.absent(),
    this.telephone = const Value.absent(),
    this.localisation = const Value.absent(),
    this.bio = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.onboardingTermine = const Value.absent(),
    this.creeLe = const Value.absent(),
    this.modifieLe = const Value.absent(),
  });
  static Insertable<Profil> custom({
    Expression<int>? id,
    Expression<String>? nomComplet,
    Expression<String>? titre,
    Expression<String>? organisation,
    Expression<String>? email,
    Expression<String>? telephone,
    Expression<String>? localisation,
    Expression<String>? bio,
    Expression<String>? avatarPath,
    Expression<bool>? onboardingTermine,
    Expression<DateTime>? creeLe,
    Expression<DateTime>? modifieLe,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nomComplet != null) 'nom_complet': nomComplet,
      if (titre != null) 'titre': titre,
      if (organisation != null) 'organisation': organisation,
      if (email != null) 'email': email,
      if (telephone != null) 'telephone': telephone,
      if (localisation != null) 'localisation': localisation,
      if (bio != null) 'bio': bio,
      if (avatarPath != null) 'avatar_path': avatarPath,
      if (onboardingTermine != null) 'onboarding_termine': onboardingTermine,
      if (creeLe != null) 'cree_le': creeLe,
      if (modifieLe != null) 'modifie_le': modifieLe,
    });
  }

  ProfilsCompanion copyWith(
      {Value<int>? id,
      Value<String>? nomComplet,
      Value<String>? titre,
      Value<String>? organisation,
      Value<String>? email,
      Value<String>? telephone,
      Value<String>? localisation,
      Value<String>? bio,
      Value<String?>? avatarPath,
      Value<bool>? onboardingTermine,
      Value<DateTime>? creeLe,
      Value<DateTime>? modifieLe}) {
    return ProfilsCompanion(
      id: id ?? this.id,
      nomComplet: nomComplet ?? this.nomComplet,
      titre: titre ?? this.titre,
      organisation: organisation ?? this.organisation,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      localisation: localisation ?? this.localisation,
      bio: bio ?? this.bio,
      avatarPath: avatarPath ?? this.avatarPath,
      onboardingTermine: onboardingTermine ?? this.onboardingTermine,
      creeLe: creeLe ?? this.creeLe,
      modifieLe: modifieLe ?? this.modifieLe,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nomComplet.present) {
      map['nom_complet'] = Variable<String>(nomComplet.value);
    }
    if (titre.present) {
      map['titre'] = Variable<String>(titre.value);
    }
    if (organisation.present) {
      map['organisation'] = Variable<String>(organisation.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (telephone.present) {
      map['telephone'] = Variable<String>(telephone.value);
    }
    if (localisation.present) {
      map['localisation'] = Variable<String>(localisation.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (avatarPath.present) {
      map['avatar_path'] = Variable<String>(avatarPath.value);
    }
    if (onboardingTermine.present) {
      map['onboarding_termine'] = Variable<bool>(onboardingTermine.value);
    }
    if (creeLe.present) {
      map['cree_le'] = Variable<DateTime>(creeLe.value);
    }
    if (modifieLe.present) {
      map['modifie_le'] = Variable<DateTime>(modifieLe.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilsCompanion(')
          ..write('id: $id, ')
          ..write('nomComplet: $nomComplet, ')
          ..write('titre: $titre, ')
          ..write('organisation: $organisation, ')
          ..write('email: $email, ')
          ..write('telephone: $telephone, ')
          ..write('localisation: $localisation, ')
          ..write('bio: $bio, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('onboardingTermine: $onboardingTermine, ')
          ..write('creeLe: $creeLe, ')
          ..write('modifieLe: $modifieLe')
          ..write(')'))
        .toString();
  }
}

class $RessourcesTable extends Ressources
    with TableInfo<$RessourcesTable, Ressource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RessourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _profilIdMeta =
      const VerificationMeta('profilId');
  @override
  late final GeneratedColumn<int> profilId = GeneratedColumn<int>(
      'profil_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _titreMeta = const VerificationMeta('titre');
  @override
  late final GeneratedColumn<String> titre = GeneratedColumn<String>(
      'titre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cheminFichierMeta =
      const VerificationMeta('cheminFichier');
  @override
  late final GeneratedColumn<String> cheminFichier = GeneratedColumn<String>(
      'chemin_fichier', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
      'url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ajouteLeMeta =
      const VerificationMeta('ajouteLe');
  @override
  late final GeneratedColumn<DateTime> ajouteLe = GeneratedColumn<DateTime>(
      'ajoute_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, profilId, titre, description, type, cheminFichier, url, ajouteLe];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ressources';
  @override
  VerificationContext validateIntegrity(Insertable<Ressource> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profil_id')) {
      context.handle(_profilIdMeta,
          profilId.isAcceptableOrUnknown(data['profil_id']!, _profilIdMeta));
    } else if (isInserting) {
      context.missing(_profilIdMeta);
    }
    if (data.containsKey('titre')) {
      context.handle(
          _titreMeta, titre.isAcceptableOrUnknown(data['titre']!, _titreMeta));
    } else if (isInserting) {
      context.missing(_titreMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('chemin_fichier')) {
      context.handle(
          _cheminFichierMeta,
          cheminFichier.isAcceptableOrUnknown(
              data['chemin_fichier']!, _cheminFichierMeta));
    }
    if (data.containsKey('url')) {
      context.handle(
          _urlMeta, url.isAcceptableOrUnknown(data['url']!, _urlMeta));
    }
    if (data.containsKey('ajoute_le')) {
      context.handle(_ajouteLeMeta,
          ajouteLe.isAcceptableOrUnknown(data['ajoute_le']!, _ajouteLeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ressource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ressource(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      profilId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}profil_id'])!,
      titre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}titre'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      cheminFichier: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}chemin_fichier']),
      url: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}url']),
      ajouteLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}ajoute_le'])!,
    );
  }

  @override
  $RessourcesTable createAlias(String alias) {
    return $RessourcesTable(attachedDatabase, alias);
  }
}

class Ressource extends DataClass implements Insertable<Ressource> {
  final int id;
  final int profilId;
  final String titre;
  final String description;
  final String type;
  final String? cheminFichier;
  final String? url;
  final DateTime ajouteLe;
  const Ressource(
      {required this.id,
      required this.profilId,
      required this.titre,
      required this.description,
      required this.type,
      this.cheminFichier,
      this.url,
      required this.ajouteLe});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profil_id'] = Variable<int>(profilId);
    map['titre'] = Variable<String>(titre);
    map['description'] = Variable<String>(description);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || cheminFichier != null) {
      map['chemin_fichier'] = Variable<String>(cheminFichier);
    }
    if (!nullToAbsent || url != null) {
      map['url'] = Variable<String>(url);
    }
    map['ajoute_le'] = Variable<DateTime>(ajouteLe);
    return map;
  }

  RessourcesCompanion toCompanion(bool nullToAbsent) {
    return RessourcesCompanion(
      id: Value(id),
      profilId: Value(profilId),
      titre: Value(titre),
      description: Value(description),
      type: Value(type),
      cheminFichier: cheminFichier == null && nullToAbsent
          ? const Value.absent()
          : Value(cheminFichier),
      url: url == null && nullToAbsent ? const Value.absent() : Value(url),
      ajouteLe: Value(ajouteLe),
    );
  }

  factory Ressource.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ressource(
      id: serializer.fromJson<int>(json['id']),
      profilId: serializer.fromJson<int>(json['profilId']),
      titre: serializer.fromJson<String>(json['titre']),
      description: serializer.fromJson<String>(json['description']),
      type: serializer.fromJson<String>(json['type']),
      cheminFichier: serializer.fromJson<String?>(json['cheminFichier']),
      url: serializer.fromJson<String?>(json['url']),
      ajouteLe: serializer.fromJson<DateTime>(json['ajouteLe']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profilId': serializer.toJson<int>(profilId),
      'titre': serializer.toJson<String>(titre),
      'description': serializer.toJson<String>(description),
      'type': serializer.toJson<String>(type),
      'cheminFichier': serializer.toJson<String?>(cheminFichier),
      'url': serializer.toJson<String?>(url),
      'ajouteLe': serializer.toJson<DateTime>(ajouteLe),
    };
  }

  Ressource copyWith(
          {int? id,
          int? profilId,
          String? titre,
          String? description,
          String? type,
          Value<String?> cheminFichier = const Value.absent(),
          Value<String?> url = const Value.absent(),
          DateTime? ajouteLe}) =>
      Ressource(
        id: id ?? this.id,
        profilId: profilId ?? this.profilId,
        titre: titre ?? this.titre,
        description: description ?? this.description,
        type: type ?? this.type,
        cheminFichier:
            cheminFichier.present ? cheminFichier.value : this.cheminFichier,
        url: url.present ? url.value : this.url,
        ajouteLe: ajouteLe ?? this.ajouteLe,
      );
  Ressource copyWithCompanion(RessourcesCompanion data) {
    return Ressource(
      id: data.id.present ? data.id.value : this.id,
      profilId: data.profilId.present ? data.profilId.value : this.profilId,
      titre: data.titre.present ? data.titre.value : this.titre,
      description:
          data.description.present ? data.description.value : this.description,
      type: data.type.present ? data.type.value : this.type,
      cheminFichier: data.cheminFichier.present
          ? data.cheminFichier.value
          : this.cheminFichier,
      url: data.url.present ? data.url.value : this.url,
      ajouteLe: data.ajouteLe.present ? data.ajouteLe.value : this.ajouteLe,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ressource(')
          ..write('id: $id, ')
          ..write('profilId: $profilId, ')
          ..write('titre: $titre, ')
          ..write('description: $description, ')
          ..write('type: $type, ')
          ..write('cheminFichier: $cheminFichier, ')
          ..write('url: $url, ')
          ..write('ajouteLe: $ajouteLe')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, profilId, titre, description, type, cheminFichier, url, ajouteLe);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ressource &&
          other.id == this.id &&
          other.profilId == this.profilId &&
          other.titre == this.titre &&
          other.description == this.description &&
          other.type == this.type &&
          other.cheminFichier == this.cheminFichier &&
          other.url == this.url &&
          other.ajouteLe == this.ajouteLe);
}

class RessourcesCompanion extends UpdateCompanion<Ressource> {
  final Value<int> id;
  final Value<int> profilId;
  final Value<String> titre;
  final Value<String> description;
  final Value<String> type;
  final Value<String?> cheminFichier;
  final Value<String?> url;
  final Value<DateTime> ajouteLe;
  const RessourcesCompanion({
    this.id = const Value.absent(),
    this.profilId = const Value.absent(),
    this.titre = const Value.absent(),
    this.description = const Value.absent(),
    this.type = const Value.absent(),
    this.cheminFichier = const Value.absent(),
    this.url = const Value.absent(),
    this.ajouteLe = const Value.absent(),
  });
  RessourcesCompanion.insert({
    this.id = const Value.absent(),
    required int profilId,
    required String titre,
    this.description = const Value.absent(),
    required String type,
    this.cheminFichier = const Value.absent(),
    this.url = const Value.absent(),
    this.ajouteLe = const Value.absent(),
  })  : profilId = Value(profilId),
        titre = Value(titre),
        type = Value(type);
  static Insertable<Ressource> custom({
    Expression<int>? id,
    Expression<int>? profilId,
    Expression<String>? titre,
    Expression<String>? description,
    Expression<String>? type,
    Expression<String>? cheminFichier,
    Expression<String>? url,
    Expression<DateTime>? ajouteLe,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profilId != null) 'profil_id': profilId,
      if (titre != null) 'titre': titre,
      if (description != null) 'description': description,
      if (type != null) 'type': type,
      if (cheminFichier != null) 'chemin_fichier': cheminFichier,
      if (url != null) 'url': url,
      if (ajouteLe != null) 'ajoute_le': ajouteLe,
    });
  }

  RessourcesCompanion copyWith(
      {Value<int>? id,
      Value<int>? profilId,
      Value<String>? titre,
      Value<String>? description,
      Value<String>? type,
      Value<String?>? cheminFichier,
      Value<String?>? url,
      Value<DateTime>? ajouteLe}) {
    return RessourcesCompanion(
      id: id ?? this.id,
      profilId: profilId ?? this.profilId,
      titre: titre ?? this.titre,
      description: description ?? this.description,
      type: type ?? this.type,
      cheminFichier: cheminFichier ?? this.cheminFichier,
      url: url ?? this.url,
      ajouteLe: ajouteLe ?? this.ajouteLe,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profilId.present) {
      map['profil_id'] = Variable<int>(profilId.value);
    }
    if (titre.present) {
      map['titre'] = Variable<String>(titre.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (cheminFichier.present) {
      map['chemin_fichier'] = Variable<String>(cheminFichier.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (ajouteLe.present) {
      map['ajoute_le'] = Variable<DateTime>(ajouteLe.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RessourcesCompanion(')
          ..write('id: $id, ')
          ..write('profilId: $profilId, ')
          ..write('titre: $titre, ')
          ..write('description: $description, ')
          ..write('type: $type, ')
          ..write('cheminFichier: $cheminFichier, ')
          ..write('url: $url, ')
          ..write('ajouteLe: $ajouteLe')
          ..write(')'))
        .toString();
  }
}

class $ContactsTable extends Contacts with TableInfo<$ContactsTable, Contact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomCompletMeta =
      const VerificationMeta('nomComplet');
  @override
  late final GeneratedColumn<String> nomComplet = GeneratedColumn<String>(
      'nom_complet', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _photoPathMeta =
      const VerificationMeta('photoPath');
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
      'photo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _professionMeta =
      const VerificationMeta('profession');
  @override
  late final GeneratedColumn<String> profession = GeneratedColumn<String>(
      'profession', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _organisationMeta =
      const VerificationMeta('organisation');
  @override
  late final GeneratedColumn<String> organisation = GeneratedColumn<String>(
      'organisation', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _telephoneMeta =
      const VerificationMeta('telephone');
  @override
  late final GeneratedColumn<String> telephone = GeneratedColumn<String>(
      'telephone', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _siteWebMeta =
      const VerificationMeta('siteWeb');
  @override
  late final GeneratedColumn<String> siteWeb = GeneratedColumn<String>(
      'site_web', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _whatsappMeta =
      const VerificationMeta('whatsapp');
  @override
  late final GeneratedColumn<String> whatsapp = GeneratedColumn<String>(
      'whatsapp', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _telegramMeta =
      const VerificationMeta('telegram');
  @override
  late final GeneratedColumn<String> telegram = GeneratedColumn<String>(
      'telegram', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _linkedinMeta =
      const VerificationMeta('linkedin');
  @override
  late final GeneratedColumn<String> linkedin = GeneratedColumn<String>(
      'linkedin', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _githubMeta = const VerificationMeta('github');
  @override
  late final GeneratedColumn<String> github = GeneratedColumn<String>(
      'github', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _domaineMeta =
      const VerificationMeta('domaine');
  @override
  late final GeneratedColumn<String> domaine = GeneratedColumn<String>(
      'domaine', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _competencesMeta =
      const VerificationMeta('competences');
  @override
  late final GeneratedColumn<String> competences = GeneratedColumn<String>(
      'competences', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _favoriMeta = const VerificationMeta('favori');
  @override
  late final GeneratedColumn<bool> favori = GeneratedColumn<bool>(
      'favori', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("favori" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _origineMeta =
      const VerificationMeta('origine');
  @override
  late final GeneratedColumn<String> origine = GeneratedColumn<String>(
      'origine', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('manuel'));
  static const VerificationMeta _creeLeMeta = const VerificationMeta('creeLe');
  @override
  late final GeneratedColumn<DateTime> creeLe = GeneratedColumn<DateTime>(
      'cree_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _modifieLeMeta =
      const VerificationMeta('modifieLe');
  @override
  late final GeneratedColumn<DateTime> modifieLe = GeneratedColumn<DateTime>(
      'modifie_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        nomComplet,
        photoPath,
        profession,
        organisation,
        email,
        telephone,
        siteWeb,
        whatsapp,
        telegram,
        linkedin,
        github,
        domaine,
        competences,
        notes,
        favori,
        origine,
        creeLe,
        modifieLe
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts';
  @override
  VerificationContext validateIntegrity(Insertable<Contact> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom_complet')) {
      context.handle(
          _nomCompletMeta,
          nomComplet.isAcceptableOrUnknown(
              data['nom_complet']!, _nomCompletMeta));
    } else if (isInserting) {
      context.missing(_nomCompletMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(_photoPathMeta,
          photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta));
    }
    if (data.containsKey('profession')) {
      context.handle(
          _professionMeta,
          profession.isAcceptableOrUnknown(
              data['profession']!, _professionMeta));
    }
    if (data.containsKey('organisation')) {
      context.handle(
          _organisationMeta,
          organisation.isAcceptableOrUnknown(
              data['organisation']!, _organisationMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('telephone')) {
      context.handle(_telephoneMeta,
          telephone.isAcceptableOrUnknown(data['telephone']!, _telephoneMeta));
    }
    if (data.containsKey('site_web')) {
      context.handle(_siteWebMeta,
          siteWeb.isAcceptableOrUnknown(data['site_web']!, _siteWebMeta));
    }
    if (data.containsKey('whatsapp')) {
      context.handle(_whatsappMeta,
          whatsapp.isAcceptableOrUnknown(data['whatsapp']!, _whatsappMeta));
    }
    if (data.containsKey('telegram')) {
      context.handle(_telegramMeta,
          telegram.isAcceptableOrUnknown(data['telegram']!, _telegramMeta));
    }
    if (data.containsKey('linkedin')) {
      context.handle(_linkedinMeta,
          linkedin.isAcceptableOrUnknown(data['linkedin']!, _linkedinMeta));
    }
    if (data.containsKey('github')) {
      context.handle(_githubMeta,
          github.isAcceptableOrUnknown(data['github']!, _githubMeta));
    }
    if (data.containsKey('domaine')) {
      context.handle(_domaineMeta,
          domaine.isAcceptableOrUnknown(data['domaine']!, _domaineMeta));
    }
    if (data.containsKey('competences')) {
      context.handle(
          _competencesMeta,
          competences.isAcceptableOrUnknown(
              data['competences']!, _competencesMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('favori')) {
      context.handle(_favoriMeta,
          favori.isAcceptableOrUnknown(data['favori']!, _favoriMeta));
    }
    if (data.containsKey('origine')) {
      context.handle(_origineMeta,
          origine.isAcceptableOrUnknown(data['origine']!, _origineMeta));
    }
    if (data.containsKey('cree_le')) {
      context.handle(_creeLeMeta,
          creeLe.isAcceptableOrUnknown(data['cree_le']!, _creeLeMeta));
    }
    if (data.containsKey('modifie_le')) {
      context.handle(_modifieLeMeta,
          modifieLe.isAcceptableOrUnknown(data['modifie_le']!, _modifieLeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Contact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Contact(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nomComplet: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nom_complet'])!,
      photoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_path']),
      profession: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profession'])!,
      organisation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}organisation'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email'])!,
      telephone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}telephone'])!,
      siteWeb: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}site_web'])!,
      whatsapp: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}whatsapp'])!,
      telegram: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}telegram'])!,
      linkedin: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}linkedin'])!,
      github: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}github'])!,
      domaine: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}domaine'])!,
      competences: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}competences'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      favori: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}favori'])!,
      origine: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}origine'])!,
      creeLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cree_le'])!,
      modifieLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}modifie_le'])!,
    );
  }

  @override
  $ContactsTable createAlias(String alias) {
    return $ContactsTable(attachedDatabase, alias);
  }
}

class Contact extends DataClass implements Insertable<Contact> {
  final int id;
  final String nomComplet;
  final String? photoPath;
  final String profession;
  final String organisation;
  final String email;
  final String telephone;
  final String siteWeb;
  final String whatsapp;
  final String telegram;
  final String linkedin;
  final String github;
  final String domaine;
  final String competences;
  final String notes;
  final bool favori;
  final String origine;
  final DateTime creeLe;
  final DateTime modifieLe;
  const Contact(
      {required this.id,
      required this.nomComplet,
      this.photoPath,
      required this.profession,
      required this.organisation,
      required this.email,
      required this.telephone,
      required this.siteWeb,
      required this.whatsapp,
      required this.telegram,
      required this.linkedin,
      required this.github,
      required this.domaine,
      required this.competences,
      required this.notes,
      required this.favori,
      required this.origine,
      required this.creeLe,
      required this.modifieLe});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom_complet'] = Variable<String>(nomComplet);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['profession'] = Variable<String>(profession);
    map['organisation'] = Variable<String>(organisation);
    map['email'] = Variable<String>(email);
    map['telephone'] = Variable<String>(telephone);
    map['site_web'] = Variable<String>(siteWeb);
    map['whatsapp'] = Variable<String>(whatsapp);
    map['telegram'] = Variable<String>(telegram);
    map['linkedin'] = Variable<String>(linkedin);
    map['github'] = Variable<String>(github);
    map['domaine'] = Variable<String>(domaine);
    map['competences'] = Variable<String>(competences);
    map['notes'] = Variable<String>(notes);
    map['favori'] = Variable<bool>(favori);
    map['origine'] = Variable<String>(origine);
    map['cree_le'] = Variable<DateTime>(creeLe);
    map['modifie_le'] = Variable<DateTime>(modifieLe);
    return map;
  }

  ContactsCompanion toCompanion(bool nullToAbsent) {
    return ContactsCompanion(
      id: Value(id),
      nomComplet: Value(nomComplet),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      profession: Value(profession),
      organisation: Value(organisation),
      email: Value(email),
      telephone: Value(telephone),
      siteWeb: Value(siteWeb),
      whatsapp: Value(whatsapp),
      telegram: Value(telegram),
      linkedin: Value(linkedin),
      github: Value(github),
      domaine: Value(domaine),
      competences: Value(competences),
      notes: Value(notes),
      favori: Value(favori),
      origine: Value(origine),
      creeLe: Value(creeLe),
      modifieLe: Value(modifieLe),
    );
  }

  factory Contact.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Contact(
      id: serializer.fromJson<int>(json['id']),
      nomComplet: serializer.fromJson<String>(json['nomComplet']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      profession: serializer.fromJson<String>(json['profession']),
      organisation: serializer.fromJson<String>(json['organisation']),
      email: serializer.fromJson<String>(json['email']),
      telephone: serializer.fromJson<String>(json['telephone']),
      siteWeb: serializer.fromJson<String>(json['siteWeb']),
      whatsapp: serializer.fromJson<String>(json['whatsapp']),
      telegram: serializer.fromJson<String>(json['telegram']),
      linkedin: serializer.fromJson<String>(json['linkedin']),
      github: serializer.fromJson<String>(json['github']),
      domaine: serializer.fromJson<String>(json['domaine']),
      competences: serializer.fromJson<String>(json['competences']),
      notes: serializer.fromJson<String>(json['notes']),
      favori: serializer.fromJson<bool>(json['favori']),
      origine: serializer.fromJson<String>(json['origine']),
      creeLe: serializer.fromJson<DateTime>(json['creeLe']),
      modifieLe: serializer.fromJson<DateTime>(json['modifieLe']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nomComplet': serializer.toJson<String>(nomComplet),
      'photoPath': serializer.toJson<String?>(photoPath),
      'profession': serializer.toJson<String>(profession),
      'organisation': serializer.toJson<String>(organisation),
      'email': serializer.toJson<String>(email),
      'telephone': serializer.toJson<String>(telephone),
      'siteWeb': serializer.toJson<String>(siteWeb),
      'whatsapp': serializer.toJson<String>(whatsapp),
      'telegram': serializer.toJson<String>(telegram),
      'linkedin': serializer.toJson<String>(linkedin),
      'github': serializer.toJson<String>(github),
      'domaine': serializer.toJson<String>(domaine),
      'competences': serializer.toJson<String>(competences),
      'notes': serializer.toJson<String>(notes),
      'favori': serializer.toJson<bool>(favori),
      'origine': serializer.toJson<String>(origine),
      'creeLe': serializer.toJson<DateTime>(creeLe),
      'modifieLe': serializer.toJson<DateTime>(modifieLe),
    };
  }

  Contact copyWith(
          {int? id,
          String? nomComplet,
          Value<String?> photoPath = const Value.absent(),
          String? profession,
          String? organisation,
          String? email,
          String? telephone,
          String? siteWeb,
          String? whatsapp,
          String? telegram,
          String? linkedin,
          String? github,
          String? domaine,
          String? competences,
          String? notes,
          bool? favori,
          String? origine,
          DateTime? creeLe,
          DateTime? modifieLe}) =>
      Contact(
        id: id ?? this.id,
        nomComplet: nomComplet ?? this.nomComplet,
        photoPath: photoPath.present ? photoPath.value : this.photoPath,
        profession: profession ?? this.profession,
        organisation: organisation ?? this.organisation,
        email: email ?? this.email,
        telephone: telephone ?? this.telephone,
        siteWeb: siteWeb ?? this.siteWeb,
        whatsapp: whatsapp ?? this.whatsapp,
        telegram: telegram ?? this.telegram,
        linkedin: linkedin ?? this.linkedin,
        github: github ?? this.github,
        domaine: domaine ?? this.domaine,
        competences: competences ?? this.competences,
        notes: notes ?? this.notes,
        favori: favori ?? this.favori,
        origine: origine ?? this.origine,
        creeLe: creeLe ?? this.creeLe,
        modifieLe: modifieLe ?? this.modifieLe,
      );
  Contact copyWithCompanion(ContactsCompanion data) {
    return Contact(
      id: data.id.present ? data.id.value : this.id,
      nomComplet:
          data.nomComplet.present ? data.nomComplet.value : this.nomComplet,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      profession:
          data.profession.present ? data.profession.value : this.profession,
      organisation: data.organisation.present
          ? data.organisation.value
          : this.organisation,
      email: data.email.present ? data.email.value : this.email,
      telephone: data.telephone.present ? data.telephone.value : this.telephone,
      siteWeb: data.siteWeb.present ? data.siteWeb.value : this.siteWeb,
      whatsapp: data.whatsapp.present ? data.whatsapp.value : this.whatsapp,
      telegram: data.telegram.present ? data.telegram.value : this.telegram,
      linkedin: data.linkedin.present ? data.linkedin.value : this.linkedin,
      github: data.github.present ? data.github.value : this.github,
      domaine: data.domaine.present ? data.domaine.value : this.domaine,
      competences:
          data.competences.present ? data.competences.value : this.competences,
      notes: data.notes.present ? data.notes.value : this.notes,
      favori: data.favori.present ? data.favori.value : this.favori,
      origine: data.origine.present ? data.origine.value : this.origine,
      creeLe: data.creeLe.present ? data.creeLe.value : this.creeLe,
      modifieLe: data.modifieLe.present ? data.modifieLe.value : this.modifieLe,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Contact(')
          ..write('id: $id, ')
          ..write('nomComplet: $nomComplet, ')
          ..write('photoPath: $photoPath, ')
          ..write('profession: $profession, ')
          ..write('organisation: $organisation, ')
          ..write('email: $email, ')
          ..write('telephone: $telephone, ')
          ..write('siteWeb: $siteWeb, ')
          ..write('whatsapp: $whatsapp, ')
          ..write('telegram: $telegram, ')
          ..write('linkedin: $linkedin, ')
          ..write('github: $github, ')
          ..write('domaine: $domaine, ')
          ..write('competences: $competences, ')
          ..write('notes: $notes, ')
          ..write('favori: $favori, ')
          ..write('origine: $origine, ')
          ..write('creeLe: $creeLe, ')
          ..write('modifieLe: $modifieLe')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      nomComplet,
      photoPath,
      profession,
      organisation,
      email,
      telephone,
      siteWeb,
      whatsapp,
      telegram,
      linkedin,
      github,
      domaine,
      competences,
      notes,
      favori,
      origine,
      creeLe,
      modifieLe);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Contact &&
          other.id == this.id &&
          other.nomComplet == this.nomComplet &&
          other.photoPath == this.photoPath &&
          other.profession == this.profession &&
          other.organisation == this.organisation &&
          other.email == this.email &&
          other.telephone == this.telephone &&
          other.siteWeb == this.siteWeb &&
          other.whatsapp == this.whatsapp &&
          other.telegram == this.telegram &&
          other.linkedin == this.linkedin &&
          other.github == this.github &&
          other.domaine == this.domaine &&
          other.competences == this.competences &&
          other.notes == this.notes &&
          other.favori == this.favori &&
          other.origine == this.origine &&
          other.creeLe == this.creeLe &&
          other.modifieLe == this.modifieLe);
}

class ContactsCompanion extends UpdateCompanion<Contact> {
  final Value<int> id;
  final Value<String> nomComplet;
  final Value<String?> photoPath;
  final Value<String> profession;
  final Value<String> organisation;
  final Value<String> email;
  final Value<String> telephone;
  final Value<String> siteWeb;
  final Value<String> whatsapp;
  final Value<String> telegram;
  final Value<String> linkedin;
  final Value<String> github;
  final Value<String> domaine;
  final Value<String> competences;
  final Value<String> notes;
  final Value<bool> favori;
  final Value<String> origine;
  final Value<DateTime> creeLe;
  final Value<DateTime> modifieLe;
  const ContactsCompanion({
    this.id = const Value.absent(),
    this.nomComplet = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.profession = const Value.absent(),
    this.organisation = const Value.absent(),
    this.email = const Value.absent(),
    this.telephone = const Value.absent(),
    this.siteWeb = const Value.absent(),
    this.whatsapp = const Value.absent(),
    this.telegram = const Value.absent(),
    this.linkedin = const Value.absent(),
    this.github = const Value.absent(),
    this.domaine = const Value.absent(),
    this.competences = const Value.absent(),
    this.notes = const Value.absent(),
    this.favori = const Value.absent(),
    this.origine = const Value.absent(),
    this.creeLe = const Value.absent(),
    this.modifieLe = const Value.absent(),
  });
  ContactsCompanion.insert({
    this.id = const Value.absent(),
    required String nomComplet,
    this.photoPath = const Value.absent(),
    this.profession = const Value.absent(),
    this.organisation = const Value.absent(),
    this.email = const Value.absent(),
    this.telephone = const Value.absent(),
    this.siteWeb = const Value.absent(),
    this.whatsapp = const Value.absent(),
    this.telegram = const Value.absent(),
    this.linkedin = const Value.absent(),
    this.github = const Value.absent(),
    this.domaine = const Value.absent(),
    this.competences = const Value.absent(),
    this.notes = const Value.absent(),
    this.favori = const Value.absent(),
    this.origine = const Value.absent(),
    this.creeLe = const Value.absent(),
    this.modifieLe = const Value.absent(),
  }) : nomComplet = Value(nomComplet);
  static Insertable<Contact> custom({
    Expression<int>? id,
    Expression<String>? nomComplet,
    Expression<String>? photoPath,
    Expression<String>? profession,
    Expression<String>? organisation,
    Expression<String>? email,
    Expression<String>? telephone,
    Expression<String>? siteWeb,
    Expression<String>? whatsapp,
    Expression<String>? telegram,
    Expression<String>? linkedin,
    Expression<String>? github,
    Expression<String>? domaine,
    Expression<String>? competences,
    Expression<String>? notes,
    Expression<bool>? favori,
    Expression<String>? origine,
    Expression<DateTime>? creeLe,
    Expression<DateTime>? modifieLe,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nomComplet != null) 'nom_complet': nomComplet,
      if (photoPath != null) 'photo_path': photoPath,
      if (profession != null) 'profession': profession,
      if (organisation != null) 'organisation': organisation,
      if (email != null) 'email': email,
      if (telephone != null) 'telephone': telephone,
      if (siteWeb != null) 'site_web': siteWeb,
      if (whatsapp != null) 'whatsapp': whatsapp,
      if (telegram != null) 'telegram': telegram,
      if (linkedin != null) 'linkedin': linkedin,
      if (github != null) 'github': github,
      if (domaine != null) 'domaine': domaine,
      if (competences != null) 'competences': competences,
      if (notes != null) 'notes': notes,
      if (favori != null) 'favori': favori,
      if (origine != null) 'origine': origine,
      if (creeLe != null) 'cree_le': creeLe,
      if (modifieLe != null) 'modifie_le': modifieLe,
    });
  }

  ContactsCompanion copyWith(
      {Value<int>? id,
      Value<String>? nomComplet,
      Value<String?>? photoPath,
      Value<String>? profession,
      Value<String>? organisation,
      Value<String>? email,
      Value<String>? telephone,
      Value<String>? siteWeb,
      Value<String>? whatsapp,
      Value<String>? telegram,
      Value<String>? linkedin,
      Value<String>? github,
      Value<String>? domaine,
      Value<String>? competences,
      Value<String>? notes,
      Value<bool>? favori,
      Value<String>? origine,
      Value<DateTime>? creeLe,
      Value<DateTime>? modifieLe}) {
    return ContactsCompanion(
      id: id ?? this.id,
      nomComplet: nomComplet ?? this.nomComplet,
      photoPath: photoPath ?? this.photoPath,
      profession: profession ?? this.profession,
      organisation: organisation ?? this.organisation,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      siteWeb: siteWeb ?? this.siteWeb,
      whatsapp: whatsapp ?? this.whatsapp,
      telegram: telegram ?? this.telegram,
      linkedin: linkedin ?? this.linkedin,
      github: github ?? this.github,
      domaine: domaine ?? this.domaine,
      competences: competences ?? this.competences,
      notes: notes ?? this.notes,
      favori: favori ?? this.favori,
      origine: origine ?? this.origine,
      creeLe: creeLe ?? this.creeLe,
      modifieLe: modifieLe ?? this.modifieLe,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nomComplet.present) {
      map['nom_complet'] = Variable<String>(nomComplet.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (profession.present) {
      map['profession'] = Variable<String>(profession.value);
    }
    if (organisation.present) {
      map['organisation'] = Variable<String>(organisation.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (telephone.present) {
      map['telephone'] = Variable<String>(telephone.value);
    }
    if (siteWeb.present) {
      map['site_web'] = Variable<String>(siteWeb.value);
    }
    if (whatsapp.present) {
      map['whatsapp'] = Variable<String>(whatsapp.value);
    }
    if (telegram.present) {
      map['telegram'] = Variable<String>(telegram.value);
    }
    if (linkedin.present) {
      map['linkedin'] = Variable<String>(linkedin.value);
    }
    if (github.present) {
      map['github'] = Variable<String>(github.value);
    }
    if (domaine.present) {
      map['domaine'] = Variable<String>(domaine.value);
    }
    if (competences.present) {
      map['competences'] = Variable<String>(competences.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (favori.present) {
      map['favori'] = Variable<bool>(favori.value);
    }
    if (origine.present) {
      map['origine'] = Variable<String>(origine.value);
    }
    if (creeLe.present) {
      map['cree_le'] = Variable<DateTime>(creeLe.value);
    }
    if (modifieLe.present) {
      map['modifie_le'] = Variable<DateTime>(modifieLe.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsCompanion(')
          ..write('id: $id, ')
          ..write('nomComplet: $nomComplet, ')
          ..write('photoPath: $photoPath, ')
          ..write('profession: $profession, ')
          ..write('organisation: $organisation, ')
          ..write('email: $email, ')
          ..write('telephone: $telephone, ')
          ..write('siteWeb: $siteWeb, ')
          ..write('whatsapp: $whatsapp, ')
          ..write('telegram: $telegram, ')
          ..write('linkedin: $linkedin, ')
          ..write('github: $github, ')
          ..write('domaine: $domaine, ')
          ..write('competences: $competences, ')
          ..write('notes: $notes, ')
          ..write('favori: $favori, ')
          ..write('origine: $origine, ')
          ..write('creeLe: $creeLe, ')
          ..write('modifieLe: $modifieLe')
          ..write(')'))
        .toString();
  }
}

class $CartesVisiteTable extends CartesVisite
    with TableInfo<$CartesVisiteTable, CartesVisiteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CartesVisiteTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _contactIdMeta =
      const VerificationMeta('contactId');
  @override
  late final GeneratedColumn<int> contactId = GeneratedColumn<int>(
      'contact_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _imagePathMeta =
      const VerificationMeta('imagePath');
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
      'image_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _texteOcrMeta =
      const VerificationMeta('texteOcr');
  @override
  late final GeneratedColumn<String> texteOcr = GeneratedColumn<String>(
      'texte_ocr', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _creeLeMeta = const VerificationMeta('creeLe');
  @override
  late final GeneratedColumn<DateTime> creeLe = GeneratedColumn<DateTime>(
      'cree_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, contactId, imagePath, texteOcr, creeLe];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cartes_visite';
  @override
  VerificationContext validateIntegrity(Insertable<CartesVisiteData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contact_id')) {
      context.handle(_contactIdMeta,
          contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta));
    }
    if (data.containsKey('image_path')) {
      context.handle(_imagePathMeta,
          imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta));
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    if (data.containsKey('texte_ocr')) {
      context.handle(_texteOcrMeta,
          texteOcr.isAcceptableOrUnknown(data['texte_ocr']!, _texteOcrMeta));
    }
    if (data.containsKey('cree_le')) {
      context.handle(_creeLeMeta,
          creeLe.isAcceptableOrUnknown(data['cree_le']!, _creeLeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CartesVisiteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CartesVisiteData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      contactId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}contact_id']),
      imagePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_path'])!,
      texteOcr: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}texte_ocr'])!,
      creeLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cree_le'])!,
    );
  }

  @override
  $CartesVisiteTable createAlias(String alias) {
    return $CartesVisiteTable(attachedDatabase, alias);
  }
}

class CartesVisiteData extends DataClass
    implements Insertable<CartesVisiteData> {
  final int id;
  final int? contactId;
  final String imagePath;
  final String texteOcr;
  final DateTime creeLe;
  const CartesVisiteData(
      {required this.id,
      this.contactId,
      required this.imagePath,
      required this.texteOcr,
      required this.creeLe});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || contactId != null) {
      map['contact_id'] = Variable<int>(contactId);
    }
    map['image_path'] = Variable<String>(imagePath);
    map['texte_ocr'] = Variable<String>(texteOcr);
    map['cree_le'] = Variable<DateTime>(creeLe);
    return map;
  }

  CartesVisiteCompanion toCompanion(bool nullToAbsent) {
    return CartesVisiteCompanion(
      id: Value(id),
      contactId: contactId == null && nullToAbsent
          ? const Value.absent()
          : Value(contactId),
      imagePath: Value(imagePath),
      texteOcr: Value(texteOcr),
      creeLe: Value(creeLe),
    );
  }

  factory CartesVisiteData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CartesVisiteData(
      id: serializer.fromJson<int>(json['id']),
      contactId: serializer.fromJson<int?>(json['contactId']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
      texteOcr: serializer.fromJson<String>(json['texteOcr']),
      creeLe: serializer.fromJson<DateTime>(json['creeLe']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contactId': serializer.toJson<int?>(contactId),
      'imagePath': serializer.toJson<String>(imagePath),
      'texteOcr': serializer.toJson<String>(texteOcr),
      'creeLe': serializer.toJson<DateTime>(creeLe),
    };
  }

  CartesVisiteData copyWith(
          {int? id,
          Value<int?> contactId = const Value.absent(),
          String? imagePath,
          String? texteOcr,
          DateTime? creeLe}) =>
      CartesVisiteData(
        id: id ?? this.id,
        contactId: contactId.present ? contactId.value : this.contactId,
        imagePath: imagePath ?? this.imagePath,
        texteOcr: texteOcr ?? this.texteOcr,
        creeLe: creeLe ?? this.creeLe,
      );
  CartesVisiteData copyWithCompanion(CartesVisiteCompanion data) {
    return CartesVisiteData(
      id: data.id.present ? data.id.value : this.id,
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      texteOcr: data.texteOcr.present ? data.texteOcr.value : this.texteOcr,
      creeLe: data.creeLe.present ? data.creeLe.value : this.creeLe,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CartesVisiteData(')
          ..write('id: $id, ')
          ..write('contactId: $contactId, ')
          ..write('imagePath: $imagePath, ')
          ..write('texteOcr: $texteOcr, ')
          ..write('creeLe: $creeLe')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, contactId, imagePath, texteOcr, creeLe);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CartesVisiteData &&
          other.id == this.id &&
          other.contactId == this.contactId &&
          other.imagePath == this.imagePath &&
          other.texteOcr == this.texteOcr &&
          other.creeLe == this.creeLe);
}

class CartesVisiteCompanion extends UpdateCompanion<CartesVisiteData> {
  final Value<int> id;
  final Value<int?> contactId;
  final Value<String> imagePath;
  final Value<String> texteOcr;
  final Value<DateTime> creeLe;
  const CartesVisiteCompanion({
    this.id = const Value.absent(),
    this.contactId = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.texteOcr = const Value.absent(),
    this.creeLe = const Value.absent(),
  });
  CartesVisiteCompanion.insert({
    this.id = const Value.absent(),
    this.contactId = const Value.absent(),
    required String imagePath,
    this.texteOcr = const Value.absent(),
    this.creeLe = const Value.absent(),
  }) : imagePath = Value(imagePath);
  static Insertable<CartesVisiteData> custom({
    Expression<int>? id,
    Expression<int>? contactId,
    Expression<String>? imagePath,
    Expression<String>? texteOcr,
    Expression<DateTime>? creeLe,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contactId != null) 'contact_id': contactId,
      if (imagePath != null) 'image_path': imagePath,
      if (texteOcr != null) 'texte_ocr': texteOcr,
      if (creeLe != null) 'cree_le': creeLe,
    });
  }

  CartesVisiteCompanion copyWith(
      {Value<int>? id,
      Value<int?>? contactId,
      Value<String>? imagePath,
      Value<String>? texteOcr,
      Value<DateTime>? creeLe}) {
    return CartesVisiteCompanion(
      id: id ?? this.id,
      contactId: contactId ?? this.contactId,
      imagePath: imagePath ?? this.imagePath,
      texteOcr: texteOcr ?? this.texteOcr,
      creeLe: creeLe ?? this.creeLe,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contactId.present) {
      map['contact_id'] = Variable<int>(contactId.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (texteOcr.present) {
      map['texte_ocr'] = Variable<String>(texteOcr.value);
    }
    if (creeLe.present) {
      map['cree_le'] = Variable<DateTime>(creeLe.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CartesVisiteCompanion(')
          ..write('id: $id, ')
          ..write('contactId: $contactId, ')
          ..write('imagePath: $imagePath, ')
          ..write('texteOcr: $texteOcr, ')
          ..write('creeLe: $creeLe')
          ..write(')'))
        .toString();
  }
}

class $RencontresTable extends Rencontres
    with TableInfo<$RencontresTable, Rencontre> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RencontresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _contactIdMeta =
      const VerificationMeta('contactId');
  @override
  late final GeneratedColumn<int> contactId = GeneratedColumn<int>(
      'contact_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _evenementIdMeta =
      const VerificationMeta('evenementId');
  @override
  late final GeneratedColumn<int> evenementId = GeneratedColumn<int>(
      'evenement_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _dateHeureMeta =
      const VerificationMeta('dateHeure');
  @override
  late final GeneratedColumn<DateTime> dateHeure = GeneratedColumn<DateTime>(
      'date_heure', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _lieuMeta = const VerificationMeta('lieu');
  @override
  late final GeneratedColumn<String> lieu = GeneratedColumn<String>(
      'lieu', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _contexteMeta =
      const VerificationMeta('contexte');
  @override
  late final GeneratedColumn<String> contexte = GeneratedColumn<String>(
      'contexte', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _sujetsMeta = const VerificationMeta('sujets');
  @override
  late final GeneratedColumn<String> sujets = GeneratedColumn<String>(
      'sujets', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _opportunitesMeta =
      const VerificationMeta('opportunites');
  @override
  late final GeneratedColumn<String> opportunites = GeneratedColumn<String>(
      'opportunites', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _prochaineActionMeta =
      const VerificationMeta('prochaineAction');
  @override
  late final GeneratedColumn<String> prochaineAction = GeneratedColumn<String>(
      'prochaine_action', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _creeLeMeta = const VerificationMeta('creeLe');
  @override
  late final GeneratedColumn<DateTime> creeLe = GeneratedColumn<DateTime>(
      'cree_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        contactId,
        evenementId,
        dateHeure,
        lieu,
        contexte,
        sujets,
        notes,
        opportunites,
        prochaineAction,
        creeLe
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rencontres';
  @override
  VerificationContext validateIntegrity(Insertable<Rencontre> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contact_id')) {
      context.handle(_contactIdMeta,
          contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta));
    } else if (isInserting) {
      context.missing(_contactIdMeta);
    }
    if (data.containsKey('evenement_id')) {
      context.handle(
          _evenementIdMeta,
          evenementId.isAcceptableOrUnknown(
              data['evenement_id']!, _evenementIdMeta));
    }
    if (data.containsKey('date_heure')) {
      context.handle(_dateHeureMeta,
          dateHeure.isAcceptableOrUnknown(data['date_heure']!, _dateHeureMeta));
    } else if (isInserting) {
      context.missing(_dateHeureMeta);
    }
    if (data.containsKey('lieu')) {
      context.handle(
          _lieuMeta, lieu.isAcceptableOrUnknown(data['lieu']!, _lieuMeta));
    }
    if (data.containsKey('contexte')) {
      context.handle(_contexteMeta,
          contexte.isAcceptableOrUnknown(data['contexte']!, _contexteMeta));
    }
    if (data.containsKey('sujets')) {
      context.handle(_sujetsMeta,
          sujets.isAcceptableOrUnknown(data['sujets']!, _sujetsMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('opportunites')) {
      context.handle(
          _opportunitesMeta,
          opportunites.isAcceptableOrUnknown(
              data['opportunites']!, _opportunitesMeta));
    }
    if (data.containsKey('prochaine_action')) {
      context.handle(
          _prochaineActionMeta,
          prochaineAction.isAcceptableOrUnknown(
              data['prochaine_action']!, _prochaineActionMeta));
    }
    if (data.containsKey('cree_le')) {
      context.handle(_creeLeMeta,
          creeLe.isAcceptableOrUnknown(data['cree_le']!, _creeLeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Rencontre map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Rencontre(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      contactId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}contact_id'])!,
      evenementId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}evenement_id']),
      dateHeure: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_heure'])!,
      lieu: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lieu'])!,
      contexte: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contexte'])!,
      sujets: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sujets'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      opportunites: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}opportunites'])!,
      prochaineAction: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}prochaine_action'])!,
      creeLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cree_le'])!,
    );
  }

  @override
  $RencontresTable createAlias(String alias) {
    return $RencontresTable(attachedDatabase, alias);
  }
}

class Rencontre extends DataClass implements Insertable<Rencontre> {
  final int id;
  final int contactId;
  final int? evenementId;
  final DateTime dateHeure;
  final String lieu;
  final String contexte;
  final String sujets;
  final String notes;
  final String opportunites;
  final String prochaineAction;
  final DateTime creeLe;
  const Rencontre(
      {required this.id,
      required this.contactId,
      this.evenementId,
      required this.dateHeure,
      required this.lieu,
      required this.contexte,
      required this.sujets,
      required this.notes,
      required this.opportunites,
      required this.prochaineAction,
      required this.creeLe});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['contact_id'] = Variable<int>(contactId);
    if (!nullToAbsent || evenementId != null) {
      map['evenement_id'] = Variable<int>(evenementId);
    }
    map['date_heure'] = Variable<DateTime>(dateHeure);
    map['lieu'] = Variable<String>(lieu);
    map['contexte'] = Variable<String>(contexte);
    map['sujets'] = Variable<String>(sujets);
    map['notes'] = Variable<String>(notes);
    map['opportunites'] = Variable<String>(opportunites);
    map['prochaine_action'] = Variable<String>(prochaineAction);
    map['cree_le'] = Variable<DateTime>(creeLe);
    return map;
  }

  RencontresCompanion toCompanion(bool nullToAbsent) {
    return RencontresCompanion(
      id: Value(id),
      contactId: Value(contactId),
      evenementId: evenementId == null && nullToAbsent
          ? const Value.absent()
          : Value(evenementId),
      dateHeure: Value(dateHeure),
      lieu: Value(lieu),
      contexte: Value(contexte),
      sujets: Value(sujets),
      notes: Value(notes),
      opportunites: Value(opportunites),
      prochaineAction: Value(prochaineAction),
      creeLe: Value(creeLe),
    );
  }

  factory Rencontre.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Rencontre(
      id: serializer.fromJson<int>(json['id']),
      contactId: serializer.fromJson<int>(json['contactId']),
      evenementId: serializer.fromJson<int?>(json['evenementId']),
      dateHeure: serializer.fromJson<DateTime>(json['dateHeure']),
      lieu: serializer.fromJson<String>(json['lieu']),
      contexte: serializer.fromJson<String>(json['contexte']),
      sujets: serializer.fromJson<String>(json['sujets']),
      notes: serializer.fromJson<String>(json['notes']),
      opportunites: serializer.fromJson<String>(json['opportunites']),
      prochaineAction: serializer.fromJson<String>(json['prochaineAction']),
      creeLe: serializer.fromJson<DateTime>(json['creeLe']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contactId': serializer.toJson<int>(contactId),
      'evenementId': serializer.toJson<int?>(evenementId),
      'dateHeure': serializer.toJson<DateTime>(dateHeure),
      'lieu': serializer.toJson<String>(lieu),
      'contexte': serializer.toJson<String>(contexte),
      'sujets': serializer.toJson<String>(sujets),
      'notes': serializer.toJson<String>(notes),
      'opportunites': serializer.toJson<String>(opportunites),
      'prochaineAction': serializer.toJson<String>(prochaineAction),
      'creeLe': serializer.toJson<DateTime>(creeLe),
    };
  }

  Rencontre copyWith(
          {int? id,
          int? contactId,
          Value<int?> evenementId = const Value.absent(),
          DateTime? dateHeure,
          String? lieu,
          String? contexte,
          String? sujets,
          String? notes,
          String? opportunites,
          String? prochaineAction,
          DateTime? creeLe}) =>
      Rencontre(
        id: id ?? this.id,
        contactId: contactId ?? this.contactId,
        evenementId: evenementId.present ? evenementId.value : this.evenementId,
        dateHeure: dateHeure ?? this.dateHeure,
        lieu: lieu ?? this.lieu,
        contexte: contexte ?? this.contexte,
        sujets: sujets ?? this.sujets,
        notes: notes ?? this.notes,
        opportunites: opportunites ?? this.opportunites,
        prochaineAction: prochaineAction ?? this.prochaineAction,
        creeLe: creeLe ?? this.creeLe,
      );
  Rencontre copyWithCompanion(RencontresCompanion data) {
    return Rencontre(
      id: data.id.present ? data.id.value : this.id,
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      evenementId:
          data.evenementId.present ? data.evenementId.value : this.evenementId,
      dateHeure: data.dateHeure.present ? data.dateHeure.value : this.dateHeure,
      lieu: data.lieu.present ? data.lieu.value : this.lieu,
      contexte: data.contexte.present ? data.contexte.value : this.contexte,
      sujets: data.sujets.present ? data.sujets.value : this.sujets,
      notes: data.notes.present ? data.notes.value : this.notes,
      opportunites: data.opportunites.present
          ? data.opportunites.value
          : this.opportunites,
      prochaineAction: data.prochaineAction.present
          ? data.prochaineAction.value
          : this.prochaineAction,
      creeLe: data.creeLe.present ? data.creeLe.value : this.creeLe,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Rencontre(')
          ..write('id: $id, ')
          ..write('contactId: $contactId, ')
          ..write('evenementId: $evenementId, ')
          ..write('dateHeure: $dateHeure, ')
          ..write('lieu: $lieu, ')
          ..write('contexte: $contexte, ')
          ..write('sujets: $sujets, ')
          ..write('notes: $notes, ')
          ..write('opportunites: $opportunites, ')
          ..write('prochaineAction: $prochaineAction, ')
          ..write('creeLe: $creeLe')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, contactId, evenementId, dateHeure, lieu,
      contexte, sujets, notes, opportunites, prochaineAction, creeLe);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Rencontre &&
          other.id == this.id &&
          other.contactId == this.contactId &&
          other.evenementId == this.evenementId &&
          other.dateHeure == this.dateHeure &&
          other.lieu == this.lieu &&
          other.contexte == this.contexte &&
          other.sujets == this.sujets &&
          other.notes == this.notes &&
          other.opportunites == this.opportunites &&
          other.prochaineAction == this.prochaineAction &&
          other.creeLe == this.creeLe);
}

class RencontresCompanion extends UpdateCompanion<Rencontre> {
  final Value<int> id;
  final Value<int> contactId;
  final Value<int?> evenementId;
  final Value<DateTime> dateHeure;
  final Value<String> lieu;
  final Value<String> contexte;
  final Value<String> sujets;
  final Value<String> notes;
  final Value<String> opportunites;
  final Value<String> prochaineAction;
  final Value<DateTime> creeLe;
  const RencontresCompanion({
    this.id = const Value.absent(),
    this.contactId = const Value.absent(),
    this.evenementId = const Value.absent(),
    this.dateHeure = const Value.absent(),
    this.lieu = const Value.absent(),
    this.contexte = const Value.absent(),
    this.sujets = const Value.absent(),
    this.notes = const Value.absent(),
    this.opportunites = const Value.absent(),
    this.prochaineAction = const Value.absent(),
    this.creeLe = const Value.absent(),
  });
  RencontresCompanion.insert({
    this.id = const Value.absent(),
    required int contactId,
    this.evenementId = const Value.absent(),
    required DateTime dateHeure,
    this.lieu = const Value.absent(),
    this.contexte = const Value.absent(),
    this.sujets = const Value.absent(),
    this.notes = const Value.absent(),
    this.opportunites = const Value.absent(),
    this.prochaineAction = const Value.absent(),
    this.creeLe = const Value.absent(),
  })  : contactId = Value(contactId),
        dateHeure = Value(dateHeure);
  static Insertable<Rencontre> custom({
    Expression<int>? id,
    Expression<int>? contactId,
    Expression<int>? evenementId,
    Expression<DateTime>? dateHeure,
    Expression<String>? lieu,
    Expression<String>? contexte,
    Expression<String>? sujets,
    Expression<String>? notes,
    Expression<String>? opportunites,
    Expression<String>? prochaineAction,
    Expression<DateTime>? creeLe,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contactId != null) 'contact_id': contactId,
      if (evenementId != null) 'evenement_id': evenementId,
      if (dateHeure != null) 'date_heure': dateHeure,
      if (lieu != null) 'lieu': lieu,
      if (contexte != null) 'contexte': contexte,
      if (sujets != null) 'sujets': sujets,
      if (notes != null) 'notes': notes,
      if (opportunites != null) 'opportunites': opportunites,
      if (prochaineAction != null) 'prochaine_action': prochaineAction,
      if (creeLe != null) 'cree_le': creeLe,
    });
  }

  RencontresCompanion copyWith(
      {Value<int>? id,
      Value<int>? contactId,
      Value<int?>? evenementId,
      Value<DateTime>? dateHeure,
      Value<String>? lieu,
      Value<String>? contexte,
      Value<String>? sujets,
      Value<String>? notes,
      Value<String>? opportunites,
      Value<String>? prochaineAction,
      Value<DateTime>? creeLe}) {
    return RencontresCompanion(
      id: id ?? this.id,
      contactId: contactId ?? this.contactId,
      evenementId: evenementId ?? this.evenementId,
      dateHeure: dateHeure ?? this.dateHeure,
      lieu: lieu ?? this.lieu,
      contexte: contexte ?? this.contexte,
      sujets: sujets ?? this.sujets,
      notes: notes ?? this.notes,
      opportunites: opportunites ?? this.opportunites,
      prochaineAction: prochaineAction ?? this.prochaineAction,
      creeLe: creeLe ?? this.creeLe,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contactId.present) {
      map['contact_id'] = Variable<int>(contactId.value);
    }
    if (evenementId.present) {
      map['evenement_id'] = Variable<int>(evenementId.value);
    }
    if (dateHeure.present) {
      map['date_heure'] = Variable<DateTime>(dateHeure.value);
    }
    if (lieu.present) {
      map['lieu'] = Variable<String>(lieu.value);
    }
    if (contexte.present) {
      map['contexte'] = Variable<String>(contexte.value);
    }
    if (sujets.present) {
      map['sujets'] = Variable<String>(sujets.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (opportunites.present) {
      map['opportunites'] = Variable<String>(opportunites.value);
    }
    if (prochaineAction.present) {
      map['prochaine_action'] = Variable<String>(prochaineAction.value);
    }
    if (creeLe.present) {
      map['cree_le'] = Variable<DateTime>(creeLe.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RencontresCompanion(')
          ..write('id: $id, ')
          ..write('contactId: $contactId, ')
          ..write('evenementId: $evenementId, ')
          ..write('dateHeure: $dateHeure, ')
          ..write('lieu: $lieu, ')
          ..write('contexte: $contexte, ')
          ..write('sujets: $sujets, ')
          ..write('notes: $notes, ')
          ..write('opportunites: $opportunites, ')
          ..write('prochaineAction: $prochaineAction, ')
          ..write('creeLe: $creeLe')
          ..write(')'))
        .toString();
  }
}

class $EvenementsTable extends Evenements
    with TableInfo<$EvenementsTable, Evenement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvenementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titreMeta = const VerificationMeta('titre');
  @override
  late final GeneratedColumn<String> titre = GeneratedColumn<String>(
      'titre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('conference'));
  static const VerificationMeta _categorieMeta =
      const VerificationMeta('categorie');
  @override
  late final GeneratedColumn<String> categorie = GeneratedColumn<String>(
      'categorie', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('professionnel'));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _dateDebutMeta =
      const VerificationMeta('dateDebut');
  @override
  late final GeneratedColumn<DateTime> dateDebut = GeneratedColumn<DateTime>(
      'date_debut', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _dateFinMeta =
      const VerificationMeta('dateFin');
  @override
  late final GeneratedColumn<DateTime> dateFin = GeneratedColumn<DateTime>(
      'date_fin', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _multiJoursMeta =
      const VerificationMeta('multiJours');
  @override
  late final GeneratedColumn<bool> multiJours = GeneratedColumn<bool>(
      'multi_jours', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("multi_jours" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _lieuMeta = const VerificationMeta('lieu');
  @override
  late final GeneratedColumn<String> lieu = GeneratedColumn<String>(
      'lieu', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _creeLeMeta = const VerificationMeta('creeLe');
  @override
  late final GeneratedColumn<DateTime> creeLe = GeneratedColumn<DateTime>(
      'cree_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        titre,
        type,
        categorie,
        description,
        dateDebut,
        dateFin,
        multiJours,
        lieu,
        notes,
        creeLe
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evenements';
  @override
  VerificationContext validateIntegrity(Insertable<Evenement> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('titre')) {
      context.handle(
          _titreMeta, titre.isAcceptableOrUnknown(data['titre']!, _titreMeta));
    } else if (isInserting) {
      context.missing(_titreMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    }
    if (data.containsKey('categorie')) {
      context.handle(_categorieMeta,
          categorie.isAcceptableOrUnknown(data['categorie']!, _categorieMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('date_debut')) {
      context.handle(_dateDebutMeta,
          dateDebut.isAcceptableOrUnknown(data['date_debut']!, _dateDebutMeta));
    } else if (isInserting) {
      context.missing(_dateDebutMeta);
    }
    if (data.containsKey('date_fin')) {
      context.handle(_dateFinMeta,
          dateFin.isAcceptableOrUnknown(data['date_fin']!, _dateFinMeta));
    } else if (isInserting) {
      context.missing(_dateFinMeta);
    }
    if (data.containsKey('multi_jours')) {
      context.handle(
          _multiJoursMeta,
          multiJours.isAcceptableOrUnknown(
              data['multi_jours']!, _multiJoursMeta));
    }
    if (data.containsKey('lieu')) {
      context.handle(
          _lieuMeta, lieu.isAcceptableOrUnknown(data['lieu']!, _lieuMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('cree_le')) {
      context.handle(_creeLeMeta,
          creeLe.isAcceptableOrUnknown(data['cree_le']!, _creeLeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Evenement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Evenement(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      titre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}titre'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      categorie: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}categorie'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      dateDebut: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_debut'])!,
      dateFin: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_fin'])!,
      multiJours: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}multi_jours'])!,
      lieu: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lieu'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      creeLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cree_le'])!,
    );
  }

  @override
  $EvenementsTable createAlias(String alias) {
    return $EvenementsTable(attachedDatabase, alias);
  }
}

class Evenement extends DataClass implements Insertable<Evenement> {
  final int id;
  final String titre;
  final String type;
  final String categorie;
  final String description;
  final DateTime dateDebut;
  final DateTime dateFin;
  final bool multiJours;
  final String lieu;
  final String notes;
  final DateTime creeLe;
  const Evenement(
      {required this.id,
      required this.titre,
      required this.type,
      required this.categorie,
      required this.description,
      required this.dateDebut,
      required this.dateFin,
      required this.multiJours,
      required this.lieu,
      required this.notes,
      required this.creeLe});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['titre'] = Variable<String>(titre);
    map['type'] = Variable<String>(type);
    map['categorie'] = Variable<String>(categorie);
    map['description'] = Variable<String>(description);
    map['date_debut'] = Variable<DateTime>(dateDebut);
    map['date_fin'] = Variable<DateTime>(dateFin);
    map['multi_jours'] = Variable<bool>(multiJours);
    map['lieu'] = Variable<String>(lieu);
    map['notes'] = Variable<String>(notes);
    map['cree_le'] = Variable<DateTime>(creeLe);
    return map;
  }

  EvenementsCompanion toCompanion(bool nullToAbsent) {
    return EvenementsCompanion(
      id: Value(id),
      titre: Value(titre),
      type: Value(type),
      categorie: Value(categorie),
      description: Value(description),
      dateDebut: Value(dateDebut),
      dateFin: Value(dateFin),
      multiJours: Value(multiJours),
      lieu: Value(lieu),
      notes: Value(notes),
      creeLe: Value(creeLe),
    );
  }

  factory Evenement.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Evenement(
      id: serializer.fromJson<int>(json['id']),
      titre: serializer.fromJson<String>(json['titre']),
      type: serializer.fromJson<String>(json['type']),
      categorie: serializer.fromJson<String>(json['categorie']),
      description: serializer.fromJson<String>(json['description']),
      dateDebut: serializer.fromJson<DateTime>(json['dateDebut']),
      dateFin: serializer.fromJson<DateTime>(json['dateFin']),
      multiJours: serializer.fromJson<bool>(json['multiJours']),
      lieu: serializer.fromJson<String>(json['lieu']),
      notes: serializer.fromJson<String>(json['notes']),
      creeLe: serializer.fromJson<DateTime>(json['creeLe']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'titre': serializer.toJson<String>(titre),
      'type': serializer.toJson<String>(type),
      'categorie': serializer.toJson<String>(categorie),
      'description': serializer.toJson<String>(description),
      'dateDebut': serializer.toJson<DateTime>(dateDebut),
      'dateFin': serializer.toJson<DateTime>(dateFin),
      'multiJours': serializer.toJson<bool>(multiJours),
      'lieu': serializer.toJson<String>(lieu),
      'notes': serializer.toJson<String>(notes),
      'creeLe': serializer.toJson<DateTime>(creeLe),
    };
  }

  Evenement copyWith(
          {int? id,
          String? titre,
          String? type,
          String? categorie,
          String? description,
          DateTime? dateDebut,
          DateTime? dateFin,
          bool? multiJours,
          String? lieu,
          String? notes,
          DateTime? creeLe}) =>
      Evenement(
        id: id ?? this.id,
        titre: titre ?? this.titre,
        type: type ?? this.type,
        categorie: categorie ?? this.categorie,
        description: description ?? this.description,
        dateDebut: dateDebut ?? this.dateDebut,
        dateFin: dateFin ?? this.dateFin,
        multiJours: multiJours ?? this.multiJours,
        lieu: lieu ?? this.lieu,
        notes: notes ?? this.notes,
        creeLe: creeLe ?? this.creeLe,
      );
  Evenement copyWithCompanion(EvenementsCompanion data) {
    return Evenement(
      id: data.id.present ? data.id.value : this.id,
      titre: data.titre.present ? data.titre.value : this.titre,
      type: data.type.present ? data.type.value : this.type,
      categorie: data.categorie.present ? data.categorie.value : this.categorie,
      description:
          data.description.present ? data.description.value : this.description,
      dateDebut: data.dateDebut.present ? data.dateDebut.value : this.dateDebut,
      dateFin: data.dateFin.present ? data.dateFin.value : this.dateFin,
      multiJours:
          data.multiJours.present ? data.multiJours.value : this.multiJours,
      lieu: data.lieu.present ? data.lieu.value : this.lieu,
      notes: data.notes.present ? data.notes.value : this.notes,
      creeLe: data.creeLe.present ? data.creeLe.value : this.creeLe,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Evenement(')
          ..write('id: $id, ')
          ..write('titre: $titre, ')
          ..write('type: $type, ')
          ..write('categorie: $categorie, ')
          ..write('description: $description, ')
          ..write('dateDebut: $dateDebut, ')
          ..write('dateFin: $dateFin, ')
          ..write('multiJours: $multiJours, ')
          ..write('lieu: $lieu, ')
          ..write('notes: $notes, ')
          ..write('creeLe: $creeLe')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, titre, type, categorie, description,
      dateDebut, dateFin, multiJours, lieu, notes, creeLe);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Evenement &&
          other.id == this.id &&
          other.titre == this.titre &&
          other.type == this.type &&
          other.categorie == this.categorie &&
          other.description == this.description &&
          other.dateDebut == this.dateDebut &&
          other.dateFin == this.dateFin &&
          other.multiJours == this.multiJours &&
          other.lieu == this.lieu &&
          other.notes == this.notes &&
          other.creeLe == this.creeLe);
}

class EvenementsCompanion extends UpdateCompanion<Evenement> {
  final Value<int> id;
  final Value<String> titre;
  final Value<String> type;
  final Value<String> categorie;
  final Value<String> description;
  final Value<DateTime> dateDebut;
  final Value<DateTime> dateFin;
  final Value<bool> multiJours;
  final Value<String> lieu;
  final Value<String> notes;
  final Value<DateTime> creeLe;
  const EvenementsCompanion({
    this.id = const Value.absent(),
    this.titre = const Value.absent(),
    this.type = const Value.absent(),
    this.categorie = const Value.absent(),
    this.description = const Value.absent(),
    this.dateDebut = const Value.absent(),
    this.dateFin = const Value.absent(),
    this.multiJours = const Value.absent(),
    this.lieu = const Value.absent(),
    this.notes = const Value.absent(),
    this.creeLe = const Value.absent(),
  });
  EvenementsCompanion.insert({
    this.id = const Value.absent(),
    required String titre,
    this.type = const Value.absent(),
    this.categorie = const Value.absent(),
    this.description = const Value.absent(),
    required DateTime dateDebut,
    required DateTime dateFin,
    this.multiJours = const Value.absent(),
    this.lieu = const Value.absent(),
    this.notes = const Value.absent(),
    this.creeLe = const Value.absent(),
  })  : titre = Value(titre),
        dateDebut = Value(dateDebut),
        dateFin = Value(dateFin);
  static Insertable<Evenement> custom({
    Expression<int>? id,
    Expression<String>? titre,
    Expression<String>? type,
    Expression<String>? categorie,
    Expression<String>? description,
    Expression<DateTime>? dateDebut,
    Expression<DateTime>? dateFin,
    Expression<bool>? multiJours,
    Expression<String>? lieu,
    Expression<String>? notes,
    Expression<DateTime>? creeLe,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (titre != null) 'titre': titre,
      if (type != null) 'type': type,
      if (categorie != null) 'categorie': categorie,
      if (description != null) 'description': description,
      if (dateDebut != null) 'date_debut': dateDebut,
      if (dateFin != null) 'date_fin': dateFin,
      if (multiJours != null) 'multi_jours': multiJours,
      if (lieu != null) 'lieu': lieu,
      if (notes != null) 'notes': notes,
      if (creeLe != null) 'cree_le': creeLe,
    });
  }

  EvenementsCompanion copyWith(
      {Value<int>? id,
      Value<String>? titre,
      Value<String>? type,
      Value<String>? categorie,
      Value<String>? description,
      Value<DateTime>? dateDebut,
      Value<DateTime>? dateFin,
      Value<bool>? multiJours,
      Value<String>? lieu,
      Value<String>? notes,
      Value<DateTime>? creeLe}) {
    return EvenementsCompanion(
      id: id ?? this.id,
      titre: titre ?? this.titre,
      type: type ?? this.type,
      categorie: categorie ?? this.categorie,
      description: description ?? this.description,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      multiJours: multiJours ?? this.multiJours,
      lieu: lieu ?? this.lieu,
      notes: notes ?? this.notes,
      creeLe: creeLe ?? this.creeLe,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (titre.present) {
      map['titre'] = Variable<String>(titre.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (categorie.present) {
      map['categorie'] = Variable<String>(categorie.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (dateDebut.present) {
      map['date_debut'] = Variable<DateTime>(dateDebut.value);
    }
    if (dateFin.present) {
      map['date_fin'] = Variable<DateTime>(dateFin.value);
    }
    if (multiJours.present) {
      map['multi_jours'] = Variable<bool>(multiJours.value);
    }
    if (lieu.present) {
      map['lieu'] = Variable<String>(lieu.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (creeLe.present) {
      map['cree_le'] = Variable<DateTime>(creeLe.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvenementsCompanion(')
          ..write('id: $id, ')
          ..write('titre: $titre, ')
          ..write('type: $type, ')
          ..write('categorie: $categorie, ')
          ..write('description: $description, ')
          ..write('dateDebut: $dateDebut, ')
          ..write('dateFin: $dateFin, ')
          ..write('multiJours: $multiJours, ')
          ..write('lieu: $lieu, ')
          ..write('notes: $notes, ')
          ..write('creeLe: $creeLe')
          ..write(')'))
        .toString();
  }
}

class $RappelsTable extends Rappels with TableInfo<$RappelsTable, Rappel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RappelsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _evenementIdMeta =
      const VerificationMeta('evenementId');
  @override
  late final GeneratedColumn<int> evenementId = GeneratedColumn<int>(
      'evenement_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _planifieAMeta =
      const VerificationMeta('planifieA');
  @override
  late final GeneratedColumn<DateTime> planifieA = GeneratedColumn<DateTime>(
      'planifie_a', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _messageMeta =
      const VerificationMeta('message');
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
      'message', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _faitMeta = const VerificationMeta('fait');
  @override
  late final GeneratedColumn<bool> fait = GeneratedColumn<bool>(
      'fait', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("fait" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, evenementId, planifieA, message, fait];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rappels';
  @override
  VerificationContext validateIntegrity(Insertable<Rappel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('evenement_id')) {
      context.handle(
          _evenementIdMeta,
          evenementId.isAcceptableOrUnknown(
              data['evenement_id']!, _evenementIdMeta));
    } else if (isInserting) {
      context.missing(_evenementIdMeta);
    }
    if (data.containsKey('planifie_a')) {
      context.handle(_planifieAMeta,
          planifieA.isAcceptableOrUnknown(data['planifie_a']!, _planifieAMeta));
    } else if (isInserting) {
      context.missing(_planifieAMeta);
    }
    if (data.containsKey('message')) {
      context.handle(_messageMeta,
          message.isAcceptableOrUnknown(data['message']!, _messageMeta));
    }
    if (data.containsKey('fait')) {
      context.handle(
          _faitMeta, fait.isAcceptableOrUnknown(data['fait']!, _faitMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Rappel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Rappel(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      evenementId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}evenement_id'])!,
      planifieA: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}planifie_a'])!,
      message: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message'])!,
      fait: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}fait'])!,
    );
  }

  @override
  $RappelsTable createAlias(String alias) {
    return $RappelsTable(attachedDatabase, alias);
  }
}

class Rappel extends DataClass implements Insertable<Rappel> {
  final int id;
  final int evenementId;
  final DateTime planifieA;
  final String message;
  final bool fait;
  const Rappel(
      {required this.id,
      required this.evenementId,
      required this.planifieA,
      required this.message,
      required this.fait});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['evenement_id'] = Variable<int>(evenementId);
    map['planifie_a'] = Variable<DateTime>(planifieA);
    map['message'] = Variable<String>(message);
    map['fait'] = Variable<bool>(fait);
    return map;
  }

  RappelsCompanion toCompanion(bool nullToAbsent) {
    return RappelsCompanion(
      id: Value(id),
      evenementId: Value(evenementId),
      planifieA: Value(planifieA),
      message: Value(message),
      fait: Value(fait),
    );
  }

  factory Rappel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Rappel(
      id: serializer.fromJson<int>(json['id']),
      evenementId: serializer.fromJson<int>(json['evenementId']),
      planifieA: serializer.fromJson<DateTime>(json['planifieA']),
      message: serializer.fromJson<String>(json['message']),
      fait: serializer.fromJson<bool>(json['fait']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'evenementId': serializer.toJson<int>(evenementId),
      'planifieA': serializer.toJson<DateTime>(planifieA),
      'message': serializer.toJson<String>(message),
      'fait': serializer.toJson<bool>(fait),
    };
  }

  Rappel copyWith(
          {int? id,
          int? evenementId,
          DateTime? planifieA,
          String? message,
          bool? fait}) =>
      Rappel(
        id: id ?? this.id,
        evenementId: evenementId ?? this.evenementId,
        planifieA: planifieA ?? this.planifieA,
        message: message ?? this.message,
        fait: fait ?? this.fait,
      );
  Rappel copyWithCompanion(RappelsCompanion data) {
    return Rappel(
      id: data.id.present ? data.id.value : this.id,
      evenementId:
          data.evenementId.present ? data.evenementId.value : this.evenementId,
      planifieA: data.planifieA.present ? data.planifieA.value : this.planifieA,
      message: data.message.present ? data.message.value : this.message,
      fait: data.fait.present ? data.fait.value : this.fait,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Rappel(')
          ..write('id: $id, ')
          ..write('evenementId: $evenementId, ')
          ..write('planifieA: $planifieA, ')
          ..write('message: $message, ')
          ..write('fait: $fait')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, evenementId, planifieA, message, fait);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Rappel &&
          other.id == this.id &&
          other.evenementId == this.evenementId &&
          other.planifieA == this.planifieA &&
          other.message == this.message &&
          other.fait == this.fait);
}

class RappelsCompanion extends UpdateCompanion<Rappel> {
  final Value<int> id;
  final Value<int> evenementId;
  final Value<DateTime> planifieA;
  final Value<String> message;
  final Value<bool> fait;
  const RappelsCompanion({
    this.id = const Value.absent(),
    this.evenementId = const Value.absent(),
    this.planifieA = const Value.absent(),
    this.message = const Value.absent(),
    this.fait = const Value.absent(),
  });
  RappelsCompanion.insert({
    this.id = const Value.absent(),
    required int evenementId,
    required DateTime planifieA,
    this.message = const Value.absent(),
    this.fait = const Value.absent(),
  })  : evenementId = Value(evenementId),
        planifieA = Value(planifieA);
  static Insertable<Rappel> custom({
    Expression<int>? id,
    Expression<int>? evenementId,
    Expression<DateTime>? planifieA,
    Expression<String>? message,
    Expression<bool>? fait,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (evenementId != null) 'evenement_id': evenementId,
      if (planifieA != null) 'planifie_a': planifieA,
      if (message != null) 'message': message,
      if (fait != null) 'fait': fait,
    });
  }

  RappelsCompanion copyWith(
      {Value<int>? id,
      Value<int>? evenementId,
      Value<DateTime>? planifieA,
      Value<String>? message,
      Value<bool>? fait}) {
    return RappelsCompanion(
      id: id ?? this.id,
      evenementId: evenementId ?? this.evenementId,
      planifieA: planifieA ?? this.planifieA,
      message: message ?? this.message,
      fait: fait ?? this.fait,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (evenementId.present) {
      map['evenement_id'] = Variable<int>(evenementId.value);
    }
    if (planifieA.present) {
      map['planifie_a'] = Variable<DateTime>(planifieA.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (fait.present) {
      map['fait'] = Variable<bool>(fait.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RappelsCompanion(')
          ..write('id: $id, ')
          ..write('evenementId: $evenementId, ')
          ..write('planifieA: $planifieA, ')
          ..write('message: $message, ')
          ..write('fait: $fait')
          ..write(')'))
        .toString();
  }
}

class $SuivisTable extends Suivis with TableInfo<$SuivisTable, Suivi> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuivisTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _contactIdMeta =
      const VerificationMeta('contactId');
  @override
  late final GeneratedColumn<int> contactId = GeneratedColumn<int>(
      'contact_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _libelleMeta =
      const VerificationMeta('libelle');
  @override
  late final GeneratedColumn<String> libelle = GeneratedColumn<String>(
      'libelle', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _echeanceMeta =
      const VerificationMeta('echeance');
  @override
  late final GeneratedColumn<DateTime> echeance = GeneratedColumn<DateTime>(
      'echeance', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _statutMeta = const VerificationMeta('statut');
  @override
  late final GeneratedColumn<String> statut = GeneratedColumn<String>(
      'statut', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en_attente'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _creeLeMeta = const VerificationMeta('creeLe');
  @override
  late final GeneratedColumn<DateTime> creeLe = GeneratedColumn<DateTime>(
      'cree_le', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, contactId, libelle, echeance, statut, notes, creeLe];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'suivis';
  @override
  VerificationContext validateIntegrity(Insertable<Suivi> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contact_id')) {
      context.handle(_contactIdMeta,
          contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta));
    } else if (isInserting) {
      context.missing(_contactIdMeta);
    }
    if (data.containsKey('libelle')) {
      context.handle(_libelleMeta,
          libelle.isAcceptableOrUnknown(data['libelle']!, _libelleMeta));
    } else if (isInserting) {
      context.missing(_libelleMeta);
    }
    if (data.containsKey('echeance')) {
      context.handle(_echeanceMeta,
          echeance.isAcceptableOrUnknown(data['echeance']!, _echeanceMeta));
    }
    if (data.containsKey('statut')) {
      context.handle(_statutMeta,
          statut.isAcceptableOrUnknown(data['statut']!, _statutMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('cree_le')) {
      context.handle(_creeLeMeta,
          creeLe.isAcceptableOrUnknown(data['cree_le']!, _creeLeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Suivi map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Suivi(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      contactId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}contact_id'])!,
      libelle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}libelle'])!,
      echeance: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}echeance']),
      statut: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}statut'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      creeLe: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cree_le'])!,
    );
  }

  @override
  $SuivisTable createAlias(String alias) {
    return $SuivisTable(attachedDatabase, alias);
  }
}

class Suivi extends DataClass implements Insertable<Suivi> {
  final int id;
  final int contactId;
  final String libelle;
  final DateTime? echeance;
  final String statut;
  final String notes;
  final DateTime creeLe;
  const Suivi(
      {required this.id,
      required this.contactId,
      required this.libelle,
      this.echeance,
      required this.statut,
      required this.notes,
      required this.creeLe});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['contact_id'] = Variable<int>(contactId);
    map['libelle'] = Variable<String>(libelle);
    if (!nullToAbsent || echeance != null) {
      map['echeance'] = Variable<DateTime>(echeance);
    }
    map['statut'] = Variable<String>(statut);
    map['notes'] = Variable<String>(notes);
    map['cree_le'] = Variable<DateTime>(creeLe);
    return map;
  }

  SuivisCompanion toCompanion(bool nullToAbsent) {
    return SuivisCompanion(
      id: Value(id),
      contactId: Value(contactId),
      libelle: Value(libelle),
      echeance: echeance == null && nullToAbsent
          ? const Value.absent()
          : Value(echeance),
      statut: Value(statut),
      notes: Value(notes),
      creeLe: Value(creeLe),
    );
  }

  factory Suivi.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Suivi(
      id: serializer.fromJson<int>(json['id']),
      contactId: serializer.fromJson<int>(json['contactId']),
      libelle: serializer.fromJson<String>(json['libelle']),
      echeance: serializer.fromJson<DateTime?>(json['echeance']),
      statut: serializer.fromJson<String>(json['statut']),
      notes: serializer.fromJson<String>(json['notes']),
      creeLe: serializer.fromJson<DateTime>(json['creeLe']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contactId': serializer.toJson<int>(contactId),
      'libelle': serializer.toJson<String>(libelle),
      'echeance': serializer.toJson<DateTime?>(echeance),
      'statut': serializer.toJson<String>(statut),
      'notes': serializer.toJson<String>(notes),
      'creeLe': serializer.toJson<DateTime>(creeLe),
    };
  }

  Suivi copyWith(
          {int? id,
          int? contactId,
          String? libelle,
          Value<DateTime?> echeance = const Value.absent(),
          String? statut,
          String? notes,
          DateTime? creeLe}) =>
      Suivi(
        id: id ?? this.id,
        contactId: contactId ?? this.contactId,
        libelle: libelle ?? this.libelle,
        echeance: echeance.present ? echeance.value : this.echeance,
        statut: statut ?? this.statut,
        notes: notes ?? this.notes,
        creeLe: creeLe ?? this.creeLe,
      );
  Suivi copyWithCompanion(SuivisCompanion data) {
    return Suivi(
      id: data.id.present ? data.id.value : this.id,
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      libelle: data.libelle.present ? data.libelle.value : this.libelle,
      echeance: data.echeance.present ? data.echeance.value : this.echeance,
      statut: data.statut.present ? data.statut.value : this.statut,
      notes: data.notes.present ? data.notes.value : this.notes,
      creeLe: data.creeLe.present ? data.creeLe.value : this.creeLe,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Suivi(')
          ..write('id: $id, ')
          ..write('contactId: $contactId, ')
          ..write('libelle: $libelle, ')
          ..write('echeance: $echeance, ')
          ..write('statut: $statut, ')
          ..write('notes: $notes, ')
          ..write('creeLe: $creeLe')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, contactId, libelle, echeance, statut, notes, creeLe);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Suivi &&
          other.id == this.id &&
          other.contactId == this.contactId &&
          other.libelle == this.libelle &&
          other.echeance == this.echeance &&
          other.statut == this.statut &&
          other.notes == this.notes &&
          other.creeLe == this.creeLe);
}

class SuivisCompanion extends UpdateCompanion<Suivi> {
  final Value<int> id;
  final Value<int> contactId;
  final Value<String> libelle;
  final Value<DateTime?> echeance;
  final Value<String> statut;
  final Value<String> notes;
  final Value<DateTime> creeLe;
  const SuivisCompanion({
    this.id = const Value.absent(),
    this.contactId = const Value.absent(),
    this.libelle = const Value.absent(),
    this.echeance = const Value.absent(),
    this.statut = const Value.absent(),
    this.notes = const Value.absent(),
    this.creeLe = const Value.absent(),
  });
  SuivisCompanion.insert({
    this.id = const Value.absent(),
    required int contactId,
    required String libelle,
    this.echeance = const Value.absent(),
    this.statut = const Value.absent(),
    this.notes = const Value.absent(),
    this.creeLe = const Value.absent(),
  })  : contactId = Value(contactId),
        libelle = Value(libelle);
  static Insertable<Suivi> custom({
    Expression<int>? id,
    Expression<int>? contactId,
    Expression<String>? libelle,
    Expression<DateTime>? echeance,
    Expression<String>? statut,
    Expression<String>? notes,
    Expression<DateTime>? creeLe,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contactId != null) 'contact_id': contactId,
      if (libelle != null) 'libelle': libelle,
      if (echeance != null) 'echeance': echeance,
      if (statut != null) 'statut': statut,
      if (notes != null) 'notes': notes,
      if (creeLe != null) 'cree_le': creeLe,
    });
  }

  SuivisCompanion copyWith(
      {Value<int>? id,
      Value<int>? contactId,
      Value<String>? libelle,
      Value<DateTime?>? echeance,
      Value<String>? statut,
      Value<String>? notes,
      Value<DateTime>? creeLe}) {
    return SuivisCompanion(
      id: id ?? this.id,
      contactId: contactId ?? this.contactId,
      libelle: libelle ?? this.libelle,
      echeance: echeance ?? this.echeance,
      statut: statut ?? this.statut,
      notes: notes ?? this.notes,
      creeLe: creeLe ?? this.creeLe,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contactId.present) {
      map['contact_id'] = Variable<int>(contactId.value);
    }
    if (libelle.present) {
      map['libelle'] = Variable<String>(libelle.value);
    }
    if (echeance.present) {
      map['echeance'] = Variable<DateTime>(echeance.value);
    }
    if (statut.present) {
      map['statut'] = Variable<String>(statut.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (creeLe.present) {
      map['cree_le'] = Variable<DateTime>(creeLe.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SuivisCompanion(')
          ..write('id: $id, ')
          ..write('contactId: $contactId, ')
          ..write('libelle: $libelle, ')
          ..write('echeance: $echeance, ')
          ..write('statut: $statut, ')
          ..write('notes: $notes, ')
          ..write('creeLe: $creeLe')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
      'nom', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _couleurMeta =
      const VerificationMeta('couleur');
  @override
  late final GeneratedColumn<String> couleur = GeneratedColumn<String>(
      'couleur', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('#14243A'));
  static const VerificationMeta _porteeMeta = const VerificationMeta('portee');
  @override
  late final GeneratedColumn<String> portee = GeneratedColumn<String>(
      'portee', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('evenement'));
  @override
  List<GeneratedColumn> get $columns => [id, nom, couleur, portee];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<Category> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom')) {
      context.handle(
          _nomMeta, nom.isAcceptableOrUnknown(data['nom']!, _nomMeta));
    } else if (isInserting) {
      context.missing(_nomMeta);
    }
    if (data.containsKey('couleur')) {
      context.handle(_couleurMeta,
          couleur.isAcceptableOrUnknown(data['couleur']!, _couleurMeta));
    }
    if (data.containsKey('portee')) {
      context.handle(_porteeMeta,
          portee.isAcceptableOrUnknown(data['portee']!, _porteeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nom'])!,
      couleur: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}couleur'])!,
      portee: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}portee'])!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final int id;
  final String nom;
  final String couleur;
  final String portee;
  const Category(
      {required this.id,
      required this.nom,
      required this.couleur,
      required this.portee});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom'] = Variable<String>(nom);
    map['couleur'] = Variable<String>(couleur);
    map['portee'] = Variable<String>(portee);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      nom: Value(nom),
      couleur: Value(couleur),
      portee: Value(portee),
    );
  }

  factory Category.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<int>(json['id']),
      nom: serializer.fromJson<String>(json['nom']),
      couleur: serializer.fromJson<String>(json['couleur']),
      portee: serializer.fromJson<String>(json['portee']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nom': serializer.toJson<String>(nom),
      'couleur': serializer.toJson<String>(couleur),
      'portee': serializer.toJson<String>(portee),
    };
  }

  Category copyWith({int? id, String? nom, String? couleur, String? portee}) =>
      Category(
        id: id ?? this.id,
        nom: nom ?? this.nom,
        couleur: couleur ?? this.couleur,
        portee: portee ?? this.portee,
      );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      nom: data.nom.present ? data.nom.value : this.nom,
      couleur: data.couleur.present ? data.couleur.value : this.couleur,
      portee: data.portee.present ? data.portee.value : this.portee,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('couleur: $couleur, ')
          ..write('portee: $portee')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nom, couleur, portee);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.nom == this.nom &&
          other.couleur == this.couleur &&
          other.portee == this.portee);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> id;
  final Value<String> nom;
  final Value<String> couleur;
  final Value<String> portee;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.nom = const Value.absent(),
    this.couleur = const Value.absent(),
    this.portee = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String nom,
    this.couleur = const Value.absent(),
    this.portee = const Value.absent(),
  }) : nom = Value(nom);
  static Insertable<Category> custom({
    Expression<int>? id,
    Expression<String>? nom,
    Expression<String>? couleur,
    Expression<String>? portee,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nom != null) 'nom': nom,
      if (couleur != null) 'couleur': couleur,
      if (portee != null) 'portee': portee,
    });
  }

  CategoriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? nom,
      Value<String>? couleur,
      Value<String>? portee}) {
    return CategoriesCompanion(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      couleur: couleur ?? this.couleur,
      portee: portee ?? this.portee,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (couleur.present) {
      map['couleur'] = Variable<String>(couleur.value);
    }
    if (portee.present) {
      map['portee'] = Variable<String>(portee.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('couleur: $couleur, ')
          ..write('portee: $portee')
          ..write(')'))
        .toString();
  }
}

abstract class _$BaseDonnees extends GeneratedDatabase {
  _$BaseDonnees(QueryExecutor e) : super(e);
  $BaseDonneesManager get managers => $BaseDonneesManager(this);
  late final $ProfilsTable profils = $ProfilsTable(this);
  late final $RessourcesTable ressources = $RessourcesTable(this);
  late final $ContactsTable contacts = $ContactsTable(this);
  late final $CartesVisiteTable cartesVisite = $CartesVisiteTable(this);
  late final $RencontresTable rencontres = $RencontresTable(this);
  late final $EvenementsTable evenements = $EvenementsTable(this);
  late final $RappelsTable rappels = $RappelsTable(this);
  late final $SuivisTable suivis = $SuivisTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        profils,
        ressources,
        contacts,
        cartesVisite,
        rencontres,
        evenements,
        rappels,
        suivis,
        categories
      ];
}

typedef $$ProfilsTableCreateCompanionBuilder = ProfilsCompanion Function({
  Value<int> id,
  Value<String> nomComplet,
  Value<String> titre,
  Value<String> organisation,
  Value<String> email,
  Value<String> telephone,
  Value<String> localisation,
  Value<String> bio,
  Value<String?> avatarPath,
  Value<bool> onboardingTermine,
  Value<DateTime> creeLe,
  Value<DateTime> modifieLe,
});
typedef $$ProfilsTableUpdateCompanionBuilder = ProfilsCompanion Function({
  Value<int> id,
  Value<String> nomComplet,
  Value<String> titre,
  Value<String> organisation,
  Value<String> email,
  Value<String> telephone,
  Value<String> localisation,
  Value<String> bio,
  Value<String?> avatarPath,
  Value<bool> onboardingTermine,
  Value<DateTime> creeLe,
  Value<DateTime> modifieLe,
});

class $$ProfilsTableFilterComposer
    extends Composer<_$BaseDonnees, $ProfilsTable> {
  $$ProfilsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomComplet => $composableBuilder(
      column: $table.nomComplet, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titre => $composableBuilder(
      column: $table.titre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get organisation => $composableBuilder(
      column: $table.organisation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telephone => $composableBuilder(
      column: $table.telephone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localisation => $composableBuilder(
      column: $table.localisation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bio => $composableBuilder(
      column: $table.bio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarPath => $composableBuilder(
      column: $table.avatarPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get onboardingTermine => $composableBuilder(
      column: $table.onboardingTermine,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get modifieLe => $composableBuilder(
      column: $table.modifieLe, builder: (column) => ColumnFilters(column));
}

class $$ProfilsTableOrderingComposer
    extends Composer<_$BaseDonnees, $ProfilsTable> {
  $$ProfilsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomComplet => $composableBuilder(
      column: $table.nomComplet, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titre => $composableBuilder(
      column: $table.titre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get organisation => $composableBuilder(
      column: $table.organisation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telephone => $composableBuilder(
      column: $table.telephone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localisation => $composableBuilder(
      column: $table.localisation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bio => $composableBuilder(
      column: $table.bio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarPath => $composableBuilder(
      column: $table.avatarPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get onboardingTermine => $composableBuilder(
      column: $table.onboardingTermine,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get modifieLe => $composableBuilder(
      column: $table.modifieLe, builder: (column) => ColumnOrderings(column));
}

class $$ProfilsTableAnnotationComposer
    extends Composer<_$BaseDonnees, $ProfilsTable> {
  $$ProfilsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nomComplet => $composableBuilder(
      column: $table.nomComplet, builder: (column) => column);

  GeneratedColumn<String> get titre =>
      $composableBuilder(column: $table.titre, builder: (column) => column);

  GeneratedColumn<String> get organisation => $composableBuilder(
      column: $table.organisation, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get telephone =>
      $composableBuilder(column: $table.telephone, builder: (column) => column);

  GeneratedColumn<String> get localisation => $composableBuilder(
      column: $table.localisation, builder: (column) => column);

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  GeneratedColumn<String> get avatarPath => $composableBuilder(
      column: $table.avatarPath, builder: (column) => column);

  GeneratedColumn<bool> get onboardingTermine => $composableBuilder(
      column: $table.onboardingTermine, builder: (column) => column);

  GeneratedColumn<DateTime> get creeLe =>
      $composableBuilder(column: $table.creeLe, builder: (column) => column);

  GeneratedColumn<DateTime> get modifieLe =>
      $composableBuilder(column: $table.modifieLe, builder: (column) => column);
}

class $$ProfilsTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $ProfilsTable,
    Profil,
    $$ProfilsTableFilterComposer,
    $$ProfilsTableOrderingComposer,
    $$ProfilsTableAnnotationComposer,
    $$ProfilsTableCreateCompanionBuilder,
    $$ProfilsTableUpdateCompanionBuilder,
    (Profil, BaseReferences<_$BaseDonnees, $ProfilsTable, Profil>),
    Profil,
    PrefetchHooks Function()> {
  $$ProfilsTableTableManager(_$BaseDonnees db, $ProfilsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nomComplet = const Value.absent(),
            Value<String> titre = const Value.absent(),
            Value<String> organisation = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<String> telephone = const Value.absent(),
            Value<String> localisation = const Value.absent(),
            Value<String> bio = const Value.absent(),
            Value<String?> avatarPath = const Value.absent(),
            Value<bool> onboardingTermine = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
            Value<DateTime> modifieLe = const Value.absent(),
          }) =>
              ProfilsCompanion(
            id: id,
            nomComplet: nomComplet,
            titre: titre,
            organisation: organisation,
            email: email,
            telephone: telephone,
            localisation: localisation,
            bio: bio,
            avatarPath: avatarPath,
            onboardingTermine: onboardingTermine,
            creeLe: creeLe,
            modifieLe: modifieLe,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nomComplet = const Value.absent(),
            Value<String> titre = const Value.absent(),
            Value<String> organisation = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<String> telephone = const Value.absent(),
            Value<String> localisation = const Value.absent(),
            Value<String> bio = const Value.absent(),
            Value<String?> avatarPath = const Value.absent(),
            Value<bool> onboardingTermine = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
            Value<DateTime> modifieLe = const Value.absent(),
          }) =>
              ProfilsCompanion.insert(
            id: id,
            nomComplet: nomComplet,
            titre: titre,
            organisation: organisation,
            email: email,
            telephone: telephone,
            localisation: localisation,
            bio: bio,
            avatarPath: avatarPath,
            onboardingTermine: onboardingTermine,
            creeLe: creeLe,
            modifieLe: modifieLe,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ProfilsTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $ProfilsTable,
    Profil,
    $$ProfilsTableFilterComposer,
    $$ProfilsTableOrderingComposer,
    $$ProfilsTableAnnotationComposer,
    $$ProfilsTableCreateCompanionBuilder,
    $$ProfilsTableUpdateCompanionBuilder,
    (Profil, BaseReferences<_$BaseDonnees, $ProfilsTable, Profil>),
    Profil,
    PrefetchHooks Function()>;
typedef $$RessourcesTableCreateCompanionBuilder = RessourcesCompanion Function({
  Value<int> id,
  required int profilId,
  required String titre,
  Value<String> description,
  required String type,
  Value<String?> cheminFichier,
  Value<String?> url,
  Value<DateTime> ajouteLe,
});
typedef $$RessourcesTableUpdateCompanionBuilder = RessourcesCompanion Function({
  Value<int> id,
  Value<int> profilId,
  Value<String> titre,
  Value<String> description,
  Value<String> type,
  Value<String?> cheminFichier,
  Value<String?> url,
  Value<DateTime> ajouteLe,
});

class $$RessourcesTableFilterComposer
    extends Composer<_$BaseDonnees, $RessourcesTable> {
  $$RessourcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get profilId => $composableBuilder(
      column: $table.profilId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titre => $composableBuilder(
      column: $table.titre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cheminFichier => $composableBuilder(
      column: $table.cheminFichier, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get url => $composableBuilder(
      column: $table.url, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get ajouteLe => $composableBuilder(
      column: $table.ajouteLe, builder: (column) => ColumnFilters(column));
}

class $$RessourcesTableOrderingComposer
    extends Composer<_$BaseDonnees, $RessourcesTable> {
  $$RessourcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get profilId => $composableBuilder(
      column: $table.profilId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titre => $composableBuilder(
      column: $table.titre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cheminFichier => $composableBuilder(
      column: $table.cheminFichier,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get url => $composableBuilder(
      column: $table.url, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get ajouteLe => $composableBuilder(
      column: $table.ajouteLe, builder: (column) => ColumnOrderings(column));
}

class $$RessourcesTableAnnotationComposer
    extends Composer<_$BaseDonnees, $RessourcesTable> {
  $$RessourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get profilId =>
      $composableBuilder(column: $table.profilId, builder: (column) => column);

  GeneratedColumn<String> get titre =>
      $composableBuilder(column: $table.titre, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get cheminFichier => $composableBuilder(
      column: $table.cheminFichier, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<DateTime> get ajouteLe =>
      $composableBuilder(column: $table.ajouteLe, builder: (column) => column);
}

class $$RessourcesTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $RessourcesTable,
    Ressource,
    $$RessourcesTableFilterComposer,
    $$RessourcesTableOrderingComposer,
    $$RessourcesTableAnnotationComposer,
    $$RessourcesTableCreateCompanionBuilder,
    $$RessourcesTableUpdateCompanionBuilder,
    (Ressource, BaseReferences<_$BaseDonnees, $RessourcesTable, Ressource>),
    Ressource,
    PrefetchHooks Function()> {
  $$RessourcesTableTableManager(_$BaseDonnees db, $RessourcesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RessourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RessourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RessourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> profilId = const Value.absent(),
            Value<String> titre = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String?> cheminFichier = const Value.absent(),
            Value<String?> url = const Value.absent(),
            Value<DateTime> ajouteLe = const Value.absent(),
          }) =>
              RessourcesCompanion(
            id: id,
            profilId: profilId,
            titre: titre,
            description: description,
            type: type,
            cheminFichier: cheminFichier,
            url: url,
            ajouteLe: ajouteLe,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int profilId,
            required String titre,
            Value<String> description = const Value.absent(),
            required String type,
            Value<String?> cheminFichier = const Value.absent(),
            Value<String?> url = const Value.absent(),
            Value<DateTime> ajouteLe = const Value.absent(),
          }) =>
              RessourcesCompanion.insert(
            id: id,
            profilId: profilId,
            titre: titre,
            description: description,
            type: type,
            cheminFichier: cheminFichier,
            url: url,
            ajouteLe: ajouteLe,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RessourcesTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $RessourcesTable,
    Ressource,
    $$RessourcesTableFilterComposer,
    $$RessourcesTableOrderingComposer,
    $$RessourcesTableAnnotationComposer,
    $$RessourcesTableCreateCompanionBuilder,
    $$RessourcesTableUpdateCompanionBuilder,
    (Ressource, BaseReferences<_$BaseDonnees, $RessourcesTable, Ressource>),
    Ressource,
    PrefetchHooks Function()>;
typedef $$ContactsTableCreateCompanionBuilder = ContactsCompanion Function({
  Value<int> id,
  required String nomComplet,
  Value<String?> photoPath,
  Value<String> profession,
  Value<String> organisation,
  Value<String> email,
  Value<String> telephone,
  Value<String> siteWeb,
  Value<String> whatsapp,
  Value<String> telegram,
  Value<String> linkedin,
  Value<String> github,
  Value<String> domaine,
  Value<String> competences,
  Value<String> notes,
  Value<bool> favori,
  Value<String> origine,
  Value<DateTime> creeLe,
  Value<DateTime> modifieLe,
});
typedef $$ContactsTableUpdateCompanionBuilder = ContactsCompanion Function({
  Value<int> id,
  Value<String> nomComplet,
  Value<String?> photoPath,
  Value<String> profession,
  Value<String> organisation,
  Value<String> email,
  Value<String> telephone,
  Value<String> siteWeb,
  Value<String> whatsapp,
  Value<String> telegram,
  Value<String> linkedin,
  Value<String> github,
  Value<String> domaine,
  Value<String> competences,
  Value<String> notes,
  Value<bool> favori,
  Value<String> origine,
  Value<DateTime> creeLe,
  Value<DateTime> modifieLe,
});

class $$ContactsTableFilterComposer
    extends Composer<_$BaseDonnees, $ContactsTable> {
  $$ContactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomComplet => $composableBuilder(
      column: $table.nomComplet, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get profession => $composableBuilder(
      column: $table.profession, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get organisation => $composableBuilder(
      column: $table.organisation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telephone => $composableBuilder(
      column: $table.telephone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get siteWeb => $composableBuilder(
      column: $table.siteWeb, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get whatsapp => $composableBuilder(
      column: $table.whatsapp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telegram => $composableBuilder(
      column: $table.telegram, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get linkedin => $composableBuilder(
      column: $table.linkedin, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get github => $composableBuilder(
      column: $table.github, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get domaine => $composableBuilder(
      column: $table.domaine, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get competences => $composableBuilder(
      column: $table.competences, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get favori => $composableBuilder(
      column: $table.favori, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get origine => $composableBuilder(
      column: $table.origine, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get modifieLe => $composableBuilder(
      column: $table.modifieLe, builder: (column) => ColumnFilters(column));
}

class $$ContactsTableOrderingComposer
    extends Composer<_$BaseDonnees, $ContactsTable> {
  $$ContactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomComplet => $composableBuilder(
      column: $table.nomComplet, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get profession => $composableBuilder(
      column: $table.profession, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get organisation => $composableBuilder(
      column: $table.organisation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telephone => $composableBuilder(
      column: $table.telephone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get siteWeb => $composableBuilder(
      column: $table.siteWeb, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get whatsapp => $composableBuilder(
      column: $table.whatsapp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telegram => $composableBuilder(
      column: $table.telegram, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get linkedin => $composableBuilder(
      column: $table.linkedin, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get github => $composableBuilder(
      column: $table.github, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get domaine => $composableBuilder(
      column: $table.domaine, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get competences => $composableBuilder(
      column: $table.competences, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get favori => $composableBuilder(
      column: $table.favori, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get origine => $composableBuilder(
      column: $table.origine, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get modifieLe => $composableBuilder(
      column: $table.modifieLe, builder: (column) => ColumnOrderings(column));
}

class $$ContactsTableAnnotationComposer
    extends Composer<_$BaseDonnees, $ContactsTable> {
  $$ContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nomComplet => $composableBuilder(
      column: $table.nomComplet, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get profession => $composableBuilder(
      column: $table.profession, builder: (column) => column);

  GeneratedColumn<String> get organisation => $composableBuilder(
      column: $table.organisation, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get telephone =>
      $composableBuilder(column: $table.telephone, builder: (column) => column);

  GeneratedColumn<String> get siteWeb =>
      $composableBuilder(column: $table.siteWeb, builder: (column) => column);

  GeneratedColumn<String> get whatsapp =>
      $composableBuilder(column: $table.whatsapp, builder: (column) => column);

  GeneratedColumn<String> get telegram =>
      $composableBuilder(column: $table.telegram, builder: (column) => column);

  GeneratedColumn<String> get linkedin =>
      $composableBuilder(column: $table.linkedin, builder: (column) => column);

  GeneratedColumn<String> get github =>
      $composableBuilder(column: $table.github, builder: (column) => column);

  GeneratedColumn<String> get domaine =>
      $composableBuilder(column: $table.domaine, builder: (column) => column);

  GeneratedColumn<String> get competences => $composableBuilder(
      column: $table.competences, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get favori =>
      $composableBuilder(column: $table.favori, builder: (column) => column);

  GeneratedColumn<String> get origine =>
      $composableBuilder(column: $table.origine, builder: (column) => column);

  GeneratedColumn<DateTime> get creeLe =>
      $composableBuilder(column: $table.creeLe, builder: (column) => column);

  GeneratedColumn<DateTime> get modifieLe =>
      $composableBuilder(column: $table.modifieLe, builder: (column) => column);
}

class $$ContactsTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $ContactsTable,
    Contact,
    $$ContactsTableFilterComposer,
    $$ContactsTableOrderingComposer,
    $$ContactsTableAnnotationComposer,
    $$ContactsTableCreateCompanionBuilder,
    $$ContactsTableUpdateCompanionBuilder,
    (Contact, BaseReferences<_$BaseDonnees, $ContactsTable, Contact>),
    Contact,
    PrefetchHooks Function()> {
  $$ContactsTableTableManager(_$BaseDonnees db, $ContactsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nomComplet = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<String> profession = const Value.absent(),
            Value<String> organisation = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<String> telephone = const Value.absent(),
            Value<String> siteWeb = const Value.absent(),
            Value<String> whatsapp = const Value.absent(),
            Value<String> telegram = const Value.absent(),
            Value<String> linkedin = const Value.absent(),
            Value<String> github = const Value.absent(),
            Value<String> domaine = const Value.absent(),
            Value<String> competences = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<bool> favori = const Value.absent(),
            Value<String> origine = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
            Value<DateTime> modifieLe = const Value.absent(),
          }) =>
              ContactsCompanion(
            id: id,
            nomComplet: nomComplet,
            photoPath: photoPath,
            profession: profession,
            organisation: organisation,
            email: email,
            telephone: telephone,
            siteWeb: siteWeb,
            whatsapp: whatsapp,
            telegram: telegram,
            linkedin: linkedin,
            github: github,
            domaine: domaine,
            competences: competences,
            notes: notes,
            favori: favori,
            origine: origine,
            creeLe: creeLe,
            modifieLe: modifieLe,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nomComplet,
            Value<String?> photoPath = const Value.absent(),
            Value<String> profession = const Value.absent(),
            Value<String> organisation = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<String> telephone = const Value.absent(),
            Value<String> siteWeb = const Value.absent(),
            Value<String> whatsapp = const Value.absent(),
            Value<String> telegram = const Value.absent(),
            Value<String> linkedin = const Value.absent(),
            Value<String> github = const Value.absent(),
            Value<String> domaine = const Value.absent(),
            Value<String> competences = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<bool> favori = const Value.absent(),
            Value<String> origine = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
            Value<DateTime> modifieLe = const Value.absent(),
          }) =>
              ContactsCompanion.insert(
            id: id,
            nomComplet: nomComplet,
            photoPath: photoPath,
            profession: profession,
            organisation: organisation,
            email: email,
            telephone: telephone,
            siteWeb: siteWeb,
            whatsapp: whatsapp,
            telegram: telegram,
            linkedin: linkedin,
            github: github,
            domaine: domaine,
            competences: competences,
            notes: notes,
            favori: favori,
            origine: origine,
            creeLe: creeLe,
            modifieLe: modifieLe,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ContactsTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $ContactsTable,
    Contact,
    $$ContactsTableFilterComposer,
    $$ContactsTableOrderingComposer,
    $$ContactsTableAnnotationComposer,
    $$ContactsTableCreateCompanionBuilder,
    $$ContactsTableUpdateCompanionBuilder,
    (Contact, BaseReferences<_$BaseDonnees, $ContactsTable, Contact>),
    Contact,
    PrefetchHooks Function()>;
typedef $$CartesVisiteTableCreateCompanionBuilder = CartesVisiteCompanion
    Function({
  Value<int> id,
  Value<int?> contactId,
  required String imagePath,
  Value<String> texteOcr,
  Value<DateTime> creeLe,
});
typedef $$CartesVisiteTableUpdateCompanionBuilder = CartesVisiteCompanion
    Function({
  Value<int> id,
  Value<int?> contactId,
  Value<String> imagePath,
  Value<String> texteOcr,
  Value<DateTime> creeLe,
});

class $$CartesVisiteTableFilterComposer
    extends Composer<_$BaseDonnees, $CartesVisiteTable> {
  $$CartesVisiteTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get contactId => $composableBuilder(
      column: $table.contactId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get texteOcr => $composableBuilder(
      column: $table.texteOcr, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnFilters(column));
}

class $$CartesVisiteTableOrderingComposer
    extends Composer<_$BaseDonnees, $CartesVisiteTable> {
  $$CartesVisiteTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get contactId => $composableBuilder(
      column: $table.contactId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get texteOcr => $composableBuilder(
      column: $table.texteOcr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnOrderings(column));
}

class $$CartesVisiteTableAnnotationComposer
    extends Composer<_$BaseDonnees, $CartesVisiteTable> {
  $$CartesVisiteTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get contactId =>
      $composableBuilder(column: $table.contactId, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get texteOcr =>
      $composableBuilder(column: $table.texteOcr, builder: (column) => column);

  GeneratedColumn<DateTime> get creeLe =>
      $composableBuilder(column: $table.creeLe, builder: (column) => column);
}

class $$CartesVisiteTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $CartesVisiteTable,
    CartesVisiteData,
    $$CartesVisiteTableFilterComposer,
    $$CartesVisiteTableOrderingComposer,
    $$CartesVisiteTableAnnotationComposer,
    $$CartesVisiteTableCreateCompanionBuilder,
    $$CartesVisiteTableUpdateCompanionBuilder,
    (
      CartesVisiteData,
      BaseReferences<_$BaseDonnees, $CartesVisiteTable, CartesVisiteData>
    ),
    CartesVisiteData,
    PrefetchHooks Function()> {
  $$CartesVisiteTableTableManager(_$BaseDonnees db, $CartesVisiteTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CartesVisiteTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CartesVisiteTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CartesVisiteTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> contactId = const Value.absent(),
            Value<String> imagePath = const Value.absent(),
            Value<String> texteOcr = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
          }) =>
              CartesVisiteCompanion(
            id: id,
            contactId: contactId,
            imagePath: imagePath,
            texteOcr: texteOcr,
            creeLe: creeLe,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> contactId = const Value.absent(),
            required String imagePath,
            Value<String> texteOcr = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
          }) =>
              CartesVisiteCompanion.insert(
            id: id,
            contactId: contactId,
            imagePath: imagePath,
            texteOcr: texteOcr,
            creeLe: creeLe,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CartesVisiteTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $CartesVisiteTable,
    CartesVisiteData,
    $$CartesVisiteTableFilterComposer,
    $$CartesVisiteTableOrderingComposer,
    $$CartesVisiteTableAnnotationComposer,
    $$CartesVisiteTableCreateCompanionBuilder,
    $$CartesVisiteTableUpdateCompanionBuilder,
    (
      CartesVisiteData,
      BaseReferences<_$BaseDonnees, $CartesVisiteTable, CartesVisiteData>
    ),
    CartesVisiteData,
    PrefetchHooks Function()>;
typedef $$RencontresTableCreateCompanionBuilder = RencontresCompanion Function({
  Value<int> id,
  required int contactId,
  Value<int?> evenementId,
  required DateTime dateHeure,
  Value<String> lieu,
  Value<String> contexte,
  Value<String> sujets,
  Value<String> notes,
  Value<String> opportunites,
  Value<String> prochaineAction,
  Value<DateTime> creeLe,
});
typedef $$RencontresTableUpdateCompanionBuilder = RencontresCompanion Function({
  Value<int> id,
  Value<int> contactId,
  Value<int?> evenementId,
  Value<DateTime> dateHeure,
  Value<String> lieu,
  Value<String> contexte,
  Value<String> sujets,
  Value<String> notes,
  Value<String> opportunites,
  Value<String> prochaineAction,
  Value<DateTime> creeLe,
});

class $$RencontresTableFilterComposer
    extends Composer<_$BaseDonnees, $RencontresTable> {
  $$RencontresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get contactId => $composableBuilder(
      column: $table.contactId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get evenementId => $composableBuilder(
      column: $table.evenementId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateHeure => $composableBuilder(
      column: $table.dateHeure, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lieu => $composableBuilder(
      column: $table.lieu, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contexte => $composableBuilder(
      column: $table.contexte, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sujets => $composableBuilder(
      column: $table.sujets, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get opportunites => $composableBuilder(
      column: $table.opportunites, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get prochaineAction => $composableBuilder(
      column: $table.prochaineAction,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnFilters(column));
}

class $$RencontresTableOrderingComposer
    extends Composer<_$BaseDonnees, $RencontresTable> {
  $$RencontresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get contactId => $composableBuilder(
      column: $table.contactId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get evenementId => $composableBuilder(
      column: $table.evenementId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateHeure => $composableBuilder(
      column: $table.dateHeure, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lieu => $composableBuilder(
      column: $table.lieu, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contexte => $composableBuilder(
      column: $table.contexte, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sujets => $composableBuilder(
      column: $table.sujets, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get opportunites => $composableBuilder(
      column: $table.opportunites,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prochaineAction => $composableBuilder(
      column: $table.prochaineAction,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnOrderings(column));
}

class $$RencontresTableAnnotationComposer
    extends Composer<_$BaseDonnees, $RencontresTable> {
  $$RencontresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get contactId =>
      $composableBuilder(column: $table.contactId, builder: (column) => column);

  GeneratedColumn<int> get evenementId => $composableBuilder(
      column: $table.evenementId, builder: (column) => column);

  GeneratedColumn<DateTime> get dateHeure =>
      $composableBuilder(column: $table.dateHeure, builder: (column) => column);

  GeneratedColumn<String> get lieu =>
      $composableBuilder(column: $table.lieu, builder: (column) => column);

  GeneratedColumn<String> get contexte =>
      $composableBuilder(column: $table.contexte, builder: (column) => column);

  GeneratedColumn<String> get sujets =>
      $composableBuilder(column: $table.sujets, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get opportunites => $composableBuilder(
      column: $table.opportunites, builder: (column) => column);

  GeneratedColumn<String> get prochaineAction => $composableBuilder(
      column: $table.prochaineAction, builder: (column) => column);

  GeneratedColumn<DateTime> get creeLe =>
      $composableBuilder(column: $table.creeLe, builder: (column) => column);
}

class $$RencontresTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $RencontresTable,
    Rencontre,
    $$RencontresTableFilterComposer,
    $$RencontresTableOrderingComposer,
    $$RencontresTableAnnotationComposer,
    $$RencontresTableCreateCompanionBuilder,
    $$RencontresTableUpdateCompanionBuilder,
    (Rencontre, BaseReferences<_$BaseDonnees, $RencontresTable, Rencontre>),
    Rencontre,
    PrefetchHooks Function()> {
  $$RencontresTableTableManager(_$BaseDonnees db, $RencontresTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RencontresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RencontresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RencontresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> contactId = const Value.absent(),
            Value<int?> evenementId = const Value.absent(),
            Value<DateTime> dateHeure = const Value.absent(),
            Value<String> lieu = const Value.absent(),
            Value<String> contexte = const Value.absent(),
            Value<String> sujets = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<String> opportunites = const Value.absent(),
            Value<String> prochaineAction = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
          }) =>
              RencontresCompanion(
            id: id,
            contactId: contactId,
            evenementId: evenementId,
            dateHeure: dateHeure,
            lieu: lieu,
            contexte: contexte,
            sujets: sujets,
            notes: notes,
            opportunites: opportunites,
            prochaineAction: prochaineAction,
            creeLe: creeLe,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int contactId,
            Value<int?> evenementId = const Value.absent(),
            required DateTime dateHeure,
            Value<String> lieu = const Value.absent(),
            Value<String> contexte = const Value.absent(),
            Value<String> sujets = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<String> opportunites = const Value.absent(),
            Value<String> prochaineAction = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
          }) =>
              RencontresCompanion.insert(
            id: id,
            contactId: contactId,
            evenementId: evenementId,
            dateHeure: dateHeure,
            lieu: lieu,
            contexte: contexte,
            sujets: sujets,
            notes: notes,
            opportunites: opportunites,
            prochaineAction: prochaineAction,
            creeLe: creeLe,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RencontresTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $RencontresTable,
    Rencontre,
    $$RencontresTableFilterComposer,
    $$RencontresTableOrderingComposer,
    $$RencontresTableAnnotationComposer,
    $$RencontresTableCreateCompanionBuilder,
    $$RencontresTableUpdateCompanionBuilder,
    (Rencontre, BaseReferences<_$BaseDonnees, $RencontresTable, Rencontre>),
    Rencontre,
    PrefetchHooks Function()>;
typedef $$EvenementsTableCreateCompanionBuilder = EvenementsCompanion Function({
  Value<int> id,
  required String titre,
  Value<String> type,
  Value<String> categorie,
  Value<String> description,
  required DateTime dateDebut,
  required DateTime dateFin,
  Value<bool> multiJours,
  Value<String> lieu,
  Value<String> notes,
  Value<DateTime> creeLe,
});
typedef $$EvenementsTableUpdateCompanionBuilder = EvenementsCompanion Function({
  Value<int> id,
  Value<String> titre,
  Value<String> type,
  Value<String> categorie,
  Value<String> description,
  Value<DateTime> dateDebut,
  Value<DateTime> dateFin,
  Value<bool> multiJours,
  Value<String> lieu,
  Value<String> notes,
  Value<DateTime> creeLe,
});

class $$EvenementsTableFilterComposer
    extends Composer<_$BaseDonnees, $EvenementsTable> {
  $$EvenementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titre => $composableBuilder(
      column: $table.titre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get categorie => $composableBuilder(
      column: $table.categorie, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateDebut => $composableBuilder(
      column: $table.dateDebut, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateFin => $composableBuilder(
      column: $table.dateFin, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get multiJours => $composableBuilder(
      column: $table.multiJours, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lieu => $composableBuilder(
      column: $table.lieu, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnFilters(column));
}

class $$EvenementsTableOrderingComposer
    extends Composer<_$BaseDonnees, $EvenementsTable> {
  $$EvenementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titre => $composableBuilder(
      column: $table.titre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categorie => $composableBuilder(
      column: $table.categorie, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateDebut => $composableBuilder(
      column: $table.dateDebut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateFin => $composableBuilder(
      column: $table.dateFin, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get multiJours => $composableBuilder(
      column: $table.multiJours, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lieu => $composableBuilder(
      column: $table.lieu, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnOrderings(column));
}

class $$EvenementsTableAnnotationComposer
    extends Composer<_$BaseDonnees, $EvenementsTable> {
  $$EvenementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titre =>
      $composableBuilder(column: $table.titre, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get categorie =>
      $composableBuilder(column: $table.categorie, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get dateDebut =>
      $composableBuilder(column: $table.dateDebut, builder: (column) => column);

  GeneratedColumn<DateTime> get dateFin =>
      $composableBuilder(column: $table.dateFin, builder: (column) => column);

  GeneratedColumn<bool> get multiJours => $composableBuilder(
      column: $table.multiJours, builder: (column) => column);

  GeneratedColumn<String> get lieu =>
      $composableBuilder(column: $table.lieu, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get creeLe =>
      $composableBuilder(column: $table.creeLe, builder: (column) => column);
}

class $$EvenementsTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $EvenementsTable,
    Evenement,
    $$EvenementsTableFilterComposer,
    $$EvenementsTableOrderingComposer,
    $$EvenementsTableAnnotationComposer,
    $$EvenementsTableCreateCompanionBuilder,
    $$EvenementsTableUpdateCompanionBuilder,
    (Evenement, BaseReferences<_$BaseDonnees, $EvenementsTable, Evenement>),
    Evenement,
    PrefetchHooks Function()> {
  $$EvenementsTableTableManager(_$BaseDonnees db, $EvenementsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvenementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvenementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EvenementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> titre = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> categorie = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<DateTime> dateDebut = const Value.absent(),
            Value<DateTime> dateFin = const Value.absent(),
            Value<bool> multiJours = const Value.absent(),
            Value<String> lieu = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
          }) =>
              EvenementsCompanion(
            id: id,
            titre: titre,
            type: type,
            categorie: categorie,
            description: description,
            dateDebut: dateDebut,
            dateFin: dateFin,
            multiJours: multiJours,
            lieu: lieu,
            notes: notes,
            creeLe: creeLe,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String titre,
            Value<String> type = const Value.absent(),
            Value<String> categorie = const Value.absent(),
            Value<String> description = const Value.absent(),
            required DateTime dateDebut,
            required DateTime dateFin,
            Value<bool> multiJours = const Value.absent(),
            Value<String> lieu = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
          }) =>
              EvenementsCompanion.insert(
            id: id,
            titre: titre,
            type: type,
            categorie: categorie,
            description: description,
            dateDebut: dateDebut,
            dateFin: dateFin,
            multiJours: multiJours,
            lieu: lieu,
            notes: notes,
            creeLe: creeLe,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$EvenementsTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $EvenementsTable,
    Evenement,
    $$EvenementsTableFilterComposer,
    $$EvenementsTableOrderingComposer,
    $$EvenementsTableAnnotationComposer,
    $$EvenementsTableCreateCompanionBuilder,
    $$EvenementsTableUpdateCompanionBuilder,
    (Evenement, BaseReferences<_$BaseDonnees, $EvenementsTable, Evenement>),
    Evenement,
    PrefetchHooks Function()>;
typedef $$RappelsTableCreateCompanionBuilder = RappelsCompanion Function({
  Value<int> id,
  required int evenementId,
  required DateTime planifieA,
  Value<String> message,
  Value<bool> fait,
});
typedef $$RappelsTableUpdateCompanionBuilder = RappelsCompanion Function({
  Value<int> id,
  Value<int> evenementId,
  Value<DateTime> planifieA,
  Value<String> message,
  Value<bool> fait,
});

class $$RappelsTableFilterComposer
    extends Composer<_$BaseDonnees, $RappelsTable> {
  $$RappelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get evenementId => $composableBuilder(
      column: $table.evenementId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get planifieA => $composableBuilder(
      column: $table.planifieA, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get message => $composableBuilder(
      column: $table.message, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get fait => $composableBuilder(
      column: $table.fait, builder: (column) => ColumnFilters(column));
}

class $$RappelsTableOrderingComposer
    extends Composer<_$BaseDonnees, $RappelsTable> {
  $$RappelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get evenementId => $composableBuilder(
      column: $table.evenementId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get planifieA => $composableBuilder(
      column: $table.planifieA, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get message => $composableBuilder(
      column: $table.message, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get fait => $composableBuilder(
      column: $table.fait, builder: (column) => ColumnOrderings(column));
}

class $$RappelsTableAnnotationComposer
    extends Composer<_$BaseDonnees, $RappelsTable> {
  $$RappelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get evenementId => $composableBuilder(
      column: $table.evenementId, builder: (column) => column);

  GeneratedColumn<DateTime> get planifieA =>
      $composableBuilder(column: $table.planifieA, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<bool> get fait =>
      $composableBuilder(column: $table.fait, builder: (column) => column);
}

class $$RappelsTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $RappelsTable,
    Rappel,
    $$RappelsTableFilterComposer,
    $$RappelsTableOrderingComposer,
    $$RappelsTableAnnotationComposer,
    $$RappelsTableCreateCompanionBuilder,
    $$RappelsTableUpdateCompanionBuilder,
    (Rappel, BaseReferences<_$BaseDonnees, $RappelsTable, Rappel>),
    Rappel,
    PrefetchHooks Function()> {
  $$RappelsTableTableManager(_$BaseDonnees db, $RappelsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RappelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RappelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RappelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> evenementId = const Value.absent(),
            Value<DateTime> planifieA = const Value.absent(),
            Value<String> message = const Value.absent(),
            Value<bool> fait = const Value.absent(),
          }) =>
              RappelsCompanion(
            id: id,
            evenementId: evenementId,
            planifieA: planifieA,
            message: message,
            fait: fait,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int evenementId,
            required DateTime planifieA,
            Value<String> message = const Value.absent(),
            Value<bool> fait = const Value.absent(),
          }) =>
              RappelsCompanion.insert(
            id: id,
            evenementId: evenementId,
            planifieA: planifieA,
            message: message,
            fait: fait,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RappelsTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $RappelsTable,
    Rappel,
    $$RappelsTableFilterComposer,
    $$RappelsTableOrderingComposer,
    $$RappelsTableAnnotationComposer,
    $$RappelsTableCreateCompanionBuilder,
    $$RappelsTableUpdateCompanionBuilder,
    (Rappel, BaseReferences<_$BaseDonnees, $RappelsTable, Rappel>),
    Rappel,
    PrefetchHooks Function()>;
typedef $$SuivisTableCreateCompanionBuilder = SuivisCompanion Function({
  Value<int> id,
  required int contactId,
  required String libelle,
  Value<DateTime?> echeance,
  Value<String> statut,
  Value<String> notes,
  Value<DateTime> creeLe,
});
typedef $$SuivisTableUpdateCompanionBuilder = SuivisCompanion Function({
  Value<int> id,
  Value<int> contactId,
  Value<String> libelle,
  Value<DateTime?> echeance,
  Value<String> statut,
  Value<String> notes,
  Value<DateTime> creeLe,
});

class $$SuivisTableFilterComposer
    extends Composer<_$BaseDonnees, $SuivisTable> {
  $$SuivisTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get contactId => $composableBuilder(
      column: $table.contactId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get libelle => $composableBuilder(
      column: $table.libelle, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get echeance => $composableBuilder(
      column: $table.echeance, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnFilters(column));
}

class $$SuivisTableOrderingComposer
    extends Composer<_$BaseDonnees, $SuivisTable> {
  $$SuivisTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get contactId => $composableBuilder(
      column: $table.contactId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get libelle => $composableBuilder(
      column: $table.libelle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get echeance => $composableBuilder(
      column: $table.echeance, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get creeLe => $composableBuilder(
      column: $table.creeLe, builder: (column) => ColumnOrderings(column));
}

class $$SuivisTableAnnotationComposer
    extends Composer<_$BaseDonnees, $SuivisTable> {
  $$SuivisTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get contactId =>
      $composableBuilder(column: $table.contactId, builder: (column) => column);

  GeneratedColumn<String> get libelle =>
      $composableBuilder(column: $table.libelle, builder: (column) => column);

  GeneratedColumn<DateTime> get echeance =>
      $composableBuilder(column: $table.echeance, builder: (column) => column);

  GeneratedColumn<String> get statut =>
      $composableBuilder(column: $table.statut, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get creeLe =>
      $composableBuilder(column: $table.creeLe, builder: (column) => column);
}

class $$SuivisTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $SuivisTable,
    Suivi,
    $$SuivisTableFilterComposer,
    $$SuivisTableOrderingComposer,
    $$SuivisTableAnnotationComposer,
    $$SuivisTableCreateCompanionBuilder,
    $$SuivisTableUpdateCompanionBuilder,
    (Suivi, BaseReferences<_$BaseDonnees, $SuivisTable, Suivi>),
    Suivi,
    PrefetchHooks Function()> {
  $$SuivisTableTableManager(_$BaseDonnees db, $SuivisTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SuivisTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SuivisTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SuivisTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> contactId = const Value.absent(),
            Value<String> libelle = const Value.absent(),
            Value<DateTime?> echeance = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
          }) =>
              SuivisCompanion(
            id: id,
            contactId: contactId,
            libelle: libelle,
            echeance: echeance,
            statut: statut,
            notes: notes,
            creeLe: creeLe,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int contactId,
            required String libelle,
            Value<DateTime?> echeance = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> creeLe = const Value.absent(),
          }) =>
              SuivisCompanion.insert(
            id: id,
            contactId: contactId,
            libelle: libelle,
            echeance: echeance,
            statut: statut,
            notes: notes,
            creeLe: creeLe,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SuivisTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $SuivisTable,
    Suivi,
    $$SuivisTableFilterComposer,
    $$SuivisTableOrderingComposer,
    $$SuivisTableAnnotationComposer,
    $$SuivisTableCreateCompanionBuilder,
    $$SuivisTableUpdateCompanionBuilder,
    (Suivi, BaseReferences<_$BaseDonnees, $SuivisTable, Suivi>),
    Suivi,
    PrefetchHooks Function()>;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  required String nom,
  Value<String> couleur,
  Value<String> portee,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  Value<String> nom,
  Value<String> couleur,
  Value<String> portee,
});

class $$CategoriesTableFilterComposer
    extends Composer<_$BaseDonnees, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nom => $composableBuilder(
      column: $table.nom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get couleur => $composableBuilder(
      column: $table.couleur, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get portee => $composableBuilder(
      column: $table.portee, builder: (column) => ColumnFilters(column));
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$BaseDonnees, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nom => $composableBuilder(
      column: $table.nom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get couleur => $composableBuilder(
      column: $table.couleur, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get portee => $composableBuilder(
      column: $table.portee, builder: (column) => ColumnOrderings(column));
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$BaseDonnees, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<String> get couleur =>
      $composableBuilder(column: $table.couleur, builder: (column) => column);

  GeneratedColumn<String> get portee =>
      $composableBuilder(column: $table.portee, builder: (column) => column);
}

class $$CategoriesTableTableManager extends RootTableManager<
    _$BaseDonnees,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, BaseReferences<_$BaseDonnees, $CategoriesTable, Category>),
    Category,
    PrefetchHooks Function()> {
  $$CategoriesTableTableManager(_$BaseDonnees db, $CategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nom = const Value.absent(),
            Value<String> couleur = const Value.absent(),
            Value<String> portee = const Value.absent(),
          }) =>
              CategoriesCompanion(
            id: id,
            nom: nom,
            couleur: couleur,
            portee: portee,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nom,
            Value<String> couleur = const Value.absent(),
            Value<String> portee = const Value.absent(),
          }) =>
              CategoriesCompanion.insert(
            id: id,
            nom: nom,
            couleur: couleur,
            portee: portee,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CategoriesTableProcessedTableManager = ProcessedTableManager<
    _$BaseDonnees,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, BaseReferences<_$BaseDonnees, $CategoriesTable, Category>),
    Category,
    PrefetchHooks Function()>;

class $BaseDonneesManager {
  final _$BaseDonnees _db;
  $BaseDonneesManager(this._db);
  $$ProfilsTableTableManager get profils =>
      $$ProfilsTableTableManager(_db, _db.profils);
  $$RessourcesTableTableManager get ressources =>
      $$RessourcesTableTableManager(_db, _db.ressources);
  $$ContactsTableTableManager get contacts =>
      $$ContactsTableTableManager(_db, _db.contacts);
  $$CartesVisiteTableTableManager get cartesVisite =>
      $$CartesVisiteTableTableManager(_db, _db.cartesVisite);
  $$RencontresTableTableManager get rencontres =>
      $$RencontresTableTableManager(_db, _db.rencontres);
  $$EvenementsTableTableManager get evenements =>
      $$EvenementsTableTableManager(_db, _db.evenements);
  $$RappelsTableTableManager get rappels =>
      $$RappelsTableTableManager(_db, _db.rappels);
  $$SuivisTableTableManager get suivis =>
      $$SuivisTableTableManager(_db, _db.suivis);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
}
