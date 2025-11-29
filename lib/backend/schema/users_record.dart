import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Essa coleção é para guardar as informações de estudante e cliente.
class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "nome_completo" field.
  String? _nomeCompleto;
  String get nomeCompleto => _nomeCompleto ?? '';
  bool hasNomeCompleto() => _nomeCompleto != null;

  // "tipo_usuario" field.
  String? _tipoUsuario;
  String get tipoUsuario => _tipoUsuario ?? '';
  bool hasTipoUsuario() => _tipoUsuario != null;

  // "telefone" field.
  String? _telefone;
  String get telefone => _telefone ?? '';
  bool hasTelefone() => _telefone != null;

  // "cpf_cnpj" field.
  String? _cpfCnpj;
  String get cpfCnpj => _cpfCnpj ?? '';
  bool hasCpfCnpj() => _cpfCnpj != null;

  // "link_github" field.
  String? _linkGithub;
  String get linkGithub => _linkGithub ?? '';
  bool hasLinkGithub() => _linkGithub != null;

  // "link_linkedin" field.
  String? _linkLinkedin;
  String get linkLinkedin => _linkLinkedin ?? '';
  bool hasLinkLinkedin() => _linkLinkedin != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "primeiro_nome" field.
  String? _primeiroNome;
  String get primeiroNome => _primeiroNome ?? '';
  bool hasPrimeiroNome() => _primeiroNome != null;

  // "sobrenome" field.
  String? _sobrenome;
  String get sobrenome => _sobrenome ?? '';
  bool hasSobrenome() => _sobrenome != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _nomeCompleto = snapshotData['nome_completo'] as String?;
    _tipoUsuario = snapshotData['tipo_usuario'] as String?;
    _telefone = snapshotData['telefone'] as String?;
    _cpfCnpj = snapshotData['cpf_cnpj'] as String?;
    _linkGithub = snapshotData['link_github'] as String?;
    _linkLinkedin = snapshotData['link_linkedin'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _primeiroNome = snapshotData['primeiro_nome'] as String?;
    _sobrenome = snapshotData['sobrenome'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? uid,
  DateTime? createdTime,
  String? nomeCompleto,
  String? tipoUsuario,
  String? telefone,
  String? cpfCnpj,
  String? linkGithub,
  String? linkLinkedin,
  String? displayName,
  String? phoneNumber,
  String? photoUrl,
  String? primeiroNome,
  String? sobrenome,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'uid': uid,
      'created_time': createdTime,
      'nome_completo': nomeCompleto,
      'tipo_usuario': tipoUsuario,
      'telefone': telefone,
      'cpf_cnpj': cpfCnpj,
      'link_github': linkGithub,
      'link_linkedin': linkLinkedin,
      'display_name': displayName,
      'phone_number': phoneNumber,
      'photo_url': photoUrl,
      'primeiro_nome': primeiroNome,
      'sobrenome': sobrenome,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.nomeCompleto == e2?.nomeCompleto &&
        e1?.tipoUsuario == e2?.tipoUsuario &&
        e1?.telefone == e2?.telefone &&
        e1?.cpfCnpj == e2?.cpfCnpj &&
        e1?.linkGithub == e2?.linkGithub &&
        e1?.linkLinkedin == e2?.linkLinkedin &&
        e1?.displayName == e2?.displayName &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.primeiroNome == e2?.primeiroNome &&
        e1?.sobrenome == e2?.sobrenome;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.uid,
        e?.createdTime,
        e?.nomeCompleto,
        e?.tipoUsuario,
        e?.telefone,
        e?.cpfCnpj,
        e?.linkGithub,
        e?.linkLinkedin,
        e?.displayName,
        e?.phoneNumber,
        e?.photoUrl,
        e?.primeiroNome,
        e?.sobrenome
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
