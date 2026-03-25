// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

Future<String> createCurso(
  String nombre,
  String nivel,
  String profesor,
  String estudiantes,
  String dias,
  String curso,
) async {
  String mensaje = "Curso creado correctamente";
  DateTime create_time = DateTime.now();

  try {
    double estudiantesNum = double.tryParse(estudiantes) ?? 0;

    final CollectionReference<Map<String, dynamic>> cursos =
        FirebaseFirestore.instance.collection('cursos');

    await cursos.add({
      'nombreCurso': nombre,
      'nivelCurso': nivel,
      'profesor': profesor,
      'estudiantes': estudiantesNum,
      'dias': dias,
      'tipoCurso': curso,
      'create_time': create_time,
    });

    return mensaje;
  } catch (e) {
    return "Error creando curso: $e";
  }
}
