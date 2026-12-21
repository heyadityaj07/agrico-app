import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'delete_account_widget.dart' show DeleteAccountWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DeleteAccountModel extends FlutterFlowModel<DeleteAccountWidget> {
  ///  Local state fields for this component.

  bool? deleting = false;

  bool? requiresPassword = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - hasEmailPasswordProviderForAccountDeletion] action in deleteAccount widget.
  bool? hasEmailPasswordProvider;
  // State field(s) for deletePassword widget.
  late FocusNode deletePasswordPasswordVisibilityFocusNode;
  FocusNode? deletePasswordFocusNode;
  TextEditingController? deletePasswordTextController;
  late bool deletePasswordVisibility;
  String? Function(BuildContext, String?)?
      deletePasswordTextControllerValidator;
  // Stores action output result for [Custom Action - reauthenticateForAccountDeletion] action in Button widget.
  bool? reauthPassed;
  // Stores action output result for [Auth - Delete User] action in Button widget.
  String? deleteError;

  @override
  void initState(BuildContext context) {
    deletePasswordPasswordVisibilityFocusNode = FocusNode();
    deletePasswordVisibility = false;
  }

  @override
  void dispose() {
    deletePasswordFocusNode?.dispose();
    deletePasswordTextController?.dispose();
    deletePasswordPasswordVisibilityFocusNode.dispose();
  }
}
