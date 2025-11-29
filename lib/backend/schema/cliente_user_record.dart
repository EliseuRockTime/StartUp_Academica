import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ClienteUserRecord extends FirestoreRecord {
  ClienteUserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nome_empresa" field.
  String? _nomeEmpresa;
  String get nomeEmpresa => _nomeEmpresa ?? '';
  bool hasNomeEmpresa() => _nomeEmpresa != null;

  // "cargo_atual" field.
  String? _cargoAtual;
  String get cargoAtual => _cargoAtual ?? '';
  bool hasCargoAtual() => _cargoAtual != null;

  // "meta_plataforma" field.
  String? _metaPlataforma;
  String get metaPlataforma => _metaPlataforma ?? '';
  bool hasMetaPlataforma() => _metaPlataforma != null;

  // "descricao_empresa" field.
  String? _descricaoEmpresa;
  String get descricaoEmpresa => _descricaoEmpresa ?? '';
  bool hasDescricaoEmpresa() => _descricaoEmpresa != null;

  // "linkedin" field.
  String? _linkedin;
  String get linkedin => _linkedin ?? '';
  bool hasLinkedin() => _linkedin != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  void _initializeFields() {
    _nomeEmpresa = snapshotData['nome_empresa'] as String?;
    _cargoAtual = snapshotData['cargo_atual'] as String?;
    _metaPlataforma = snapshotData['meta_plataforma'] as String?;
    _descricaoEmpresa = snapshotData['descricao_empresa'] as String?;
    _linkedin = snapshotData['linkedin'] as String?;
    _uid = snapshotData['uid'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cliente_user');

  static Stream<ClienteUserRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ClienteUserRecord.fromSnapshot(s));

  static Future<ClienteUserRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ClienteUserRecord.fromSnapshot(s));

  static ClienteUserRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ClienteUserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ClienteUserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ClienteUserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ClienteUserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ClienteUserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createClienteUserRecordData({
  String? nomeEmpresa,
  String? cargoAtual,
  String? metaPlataforma,
  String? descricaoEmpresa,
  String? linkedin,
  String? uid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nome_empresa': nomeEmpresa,
      'cargo_atual': cargoAtual,
      'meta_plataforma': metaPlataforma,
      'descricao_empresa': descricaoEmpresa,
      'linkedin': linkedin,
      'uid': uid,
    }.withoutNulls,
  );

  return firestoreData;
}

class ClienteUserRecordDocumentEquality implements Equality<ClienteUserRecord> {
  const ClienteUserRecordDocumentEquality();

  @override
  bool equals(ClienteUserRecord? e1, ClienteUserRecord? e2) {
    return e1?.nomeEmpresa == e2?.nomeEmpresa &&
        e1?.cargoAtual == e2?.cargoAtual &&
        e1?.metaPlataforma == e2?.metaPlataforma &&
        e1?.descricaoEmpresa == e2?.descricaoEmpresa &&
        e1?.linkedin == e2?.linkedin &&
        e1?.uid == e2?.uid;
  }

  @override
  int hash(ClienteUserRecord? e) => const ListEquality().hash([
        e?.nomeEmpresa,
        e?.cargoAtual,
        e?.metaPlataforma,
        e?.descricaoEmpresa,
        e?.linkedin,
        e?.uid
      ]);

  @override
  bool isValidKey(Object? o) => o is ClienteUserRecord;
}
