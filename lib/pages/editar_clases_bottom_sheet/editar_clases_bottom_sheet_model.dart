import '/flutter_flow/flutter_flow_util.dart';
import 'editar_clases_bottom_sheet_widget.dart'
    show EditarClasesBottomSheetWidget;
import 'package:flutter/material.dart';

class EditarClasesBottomSheetModel
    extends FlutterFlowModel<EditarClasesBottomSheetWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for txtNombre widget.
  FocusNode? txtNombreFocusNode;
  TextEditingController? txtNombreTextController;
  String? Function(BuildContext, String?)? txtNombreTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();
  }
}
