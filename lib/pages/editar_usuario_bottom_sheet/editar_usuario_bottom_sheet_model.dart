import '/flutter_flow/flutter_flow_util.dart';
import 'editar_usuario_bottom_sheet_widget.dart'
    show EditarUsuarioBottomSheetWidget;
import 'package:flutter/material.dart';

class EditarUsuarioBottomSheetModel
    extends FlutterFlowModel<EditarUsuarioBottomSheetWidget> {
  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadDataKv1 = false;
  FFUploadedFile uploadedLocalFile_uploadDataKv1 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataKv1 = '';

  // State field(s) for txtEmail widget.
  FocusNode? txtEmailFocusNode;
  TextEditingController? txtEmailTextController;
  String? Function(BuildContext, String?)? txtEmailTextControllerValidator;
  // State field(s) for txtUsuario widget.
  FocusNode? txtUsuarioFocusNode;
  TextEditingController? txtUsuarioTextController;
  String? Function(BuildContext, String?)? txtUsuarioTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtEmailFocusNode?.dispose();
    txtEmailTextController?.dispose();

    txtUsuarioFocusNode?.dispose();
    txtUsuarioTextController?.dispose();
  }
}
