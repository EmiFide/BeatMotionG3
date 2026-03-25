import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'agregar_producto_widget.dart' show AgregarProductoWidget;
import 'package:flutter/material.dart';

class AgregarProductoModel extends FlutterFlowModel<AgregarProductoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for txtNomProd widget.
  FocusNode? txtNomProdFocusNode;
  TextEditingController? txtNomProdTextController;
  String? Function(BuildContext, String?)? txtNomProdTextControllerValidator;
  // State field(s) for txtDescProd widget.
  FocusNode? txtDescProdFocusNode;
  TextEditingController? txtDescProdTextController;
  String? Function(BuildContext, String?)? txtDescProdTextControllerValidator;
  // State field(s) for txtPrecProd widget.
  FocusNode? txtPrecProdFocusNode;
  TextEditingController? txtPrecProdTextController;
  String? Function(BuildContext, String?)? txtPrecProdTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for Switch widget.
  bool? switchValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNomProdFocusNode?.dispose();
    txtNomProdTextController?.dispose();

    txtDescProdFocusNode?.dispose();
    txtDescProdTextController?.dispose();

    txtPrecProdFocusNode?.dispose();
    txtPrecProdTextController?.dispose();
  }
}
