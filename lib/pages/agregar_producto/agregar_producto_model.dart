import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'agregar_producto_widget.dart' show AgregarProductoWidget;
import 'package:flutter/material.dart';

class AgregarProductoModel extends FlutterFlowModel<AgregarProductoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for txtNomProd widget.
  FocusNode? txtNomProdFocusNode;
  TextEditingController? txtNomProdTextController;
  String? Function(BuildContext, String?)? txtNomProdTextControllerValidator;
  String? _txtNomProdTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'El nombre del producto es obligatorio';
    }

    return null;
  }

  // State field(s) for txtDescProd widget.
  FocusNode? txtDescProdFocusNode;
  TextEditingController? txtDescProdTextController;
  String? Function(BuildContext, String?)? txtDescProdTextControllerValidator;
  String? _txtDescProdTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'La descripción es obligatoria';
    }

    return null;
  }

  // State field(s) for txtPrecProd widget.
  FocusNode? txtPrecProdFocusNode;
  TextEditingController? txtPrecProdTextController;
  String? Function(BuildContext, String?)? txtPrecProdTextControllerValidator;
  String? _txtPrecProdTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'El precio es obligatorio';
    }

    return null;
  }

  // State field(s) for DropDownCategoria widget.
  String? dropDownCategoriaValue;
  FormFieldController<String>? dropDownCategoriaValueController;
  bool isDataUploading_uploadDataProdImage = false;
  FFUploadedFile uploadedLocalFile_uploadDataProdImage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataProdImage = '';

  // State field(s) for isActive widget.
  bool? isActiveValue;
  // Stores action output result for [Validate Form] action in BtnGuardar widget.
  bool? validacionForm;

  @override
  void initState(BuildContext context) {
    txtNomProdTextControllerValidator = _txtNomProdTextControllerValidator;
    txtDescProdTextControllerValidator = _txtDescProdTextControllerValidator;
    txtPrecProdTextControllerValidator = _txtPrecProdTextControllerValidator;
  }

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
