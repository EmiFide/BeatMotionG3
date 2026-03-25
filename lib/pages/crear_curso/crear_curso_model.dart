import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'crear_curso_widget.dart' show CrearCursoWidget;
import 'package:flutter/material.dart';

class CrearCursoModel extends FlutterFlowModel<CrearCursoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for txtnombre widget.
  FocusNode? txtnombreFocusNode;
  TextEditingController? txtnombreTextController;
  String? Function(BuildContext, String?)? txtnombreTextControllerValidator;
  String? _txtnombreTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nombre del Curso es requerido';
    }

    return null;
  }

  // State field(s) for txtNivel widget.
  FocusNode? txtNivelFocusNode;
  TextEditingController? txtNivelTextController;
  String? Function(BuildContext, String?)? txtNivelTextControllerValidator;
  String? _txtNivelTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nivel del Curso es requerido';
    }

    return null;
  }

  // State field(s) for txtProfesor widget.
  FocusNode? txtProfesorFocusNode;
  TextEditingController? txtProfesorTextController;
  String? Function(BuildContext, String?)? txtProfesorTextControllerValidator;
  String? _txtProfesorTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Profesor del Curso es requerido';
    }

    return null;
  }

  // State field(s) for txtEstudiantes widget.
  FocusNode? txtEstudiantesFocusNode;
  TextEditingController? txtEstudiantesTextController;
  String? Function(BuildContext, String?)?
      txtEstudiantesTextControllerValidator;
  String? _txtEstudiantesTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Estuantes del Curso es requerido';
    }

    return null;
  }

  // State field(s) for txtDia widget.
  FocusNode? txtDiaFocusNode;
  TextEditingController? txtDiaTextController;
  String? Function(BuildContext, String?)? txtDiaTextControllerValidator;
  String? _txtDiaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Dias del curso es requerido';
    }

    return null;
  }

  // State field(s) for txtTipo widget.
  FocusNode? txtTipoFocusNode;
  TextEditingController? txtTipoTextController;
  String? Function(BuildContext, String?)? txtTipoTextControllerValidator;
  String? _txtTipoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Tipo de Curso es requerido';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    txtnombreTextControllerValidator = _txtnombreTextControllerValidator;
    txtNivelTextControllerValidator = _txtNivelTextControllerValidator;
    txtProfesorTextControllerValidator = _txtProfesorTextControllerValidator;
    txtEstudiantesTextControllerValidator =
        _txtEstudiantesTextControllerValidator;
    txtDiaTextControllerValidator = _txtDiaTextControllerValidator;
    txtTipoTextControllerValidator = _txtTipoTextControllerValidator;
  }

  @override
  void dispose() {
    txtnombreFocusNode?.dispose();
    txtnombreTextController?.dispose();

    txtNivelFocusNode?.dispose();
    txtNivelTextController?.dispose();

    txtProfesorFocusNode?.dispose();
    txtProfesorTextController?.dispose();

    txtEstudiantesFocusNode?.dispose();
    txtEstudiantesTextController?.dispose();

    txtDiaFocusNode?.dispose();
    txtDiaTextController?.dispose();

    txtTipoFocusNode?.dispose();
    txtTipoTextController?.dispose();
  }
}
