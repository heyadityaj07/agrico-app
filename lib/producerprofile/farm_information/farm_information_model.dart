import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/add_delivery_widget.dart';
import '/components/data_load_widget.dart';
import '/components/suspend_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'farm_information_widget.dart' show FarmInformationWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FarmInformationModel extends FlutterFlowModel<FarmInformationWidget> {
  ///  Local state fields for this page.

  String? pagestate = '123456';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in FarmInformation widget.
  FarmsRecord? farm;
  bool isDataUploading_uploadDataCvi = false;
  FFUploadedFile uploadedLocalFile_uploadDataCvi =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataCvi = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'mojs0qk7' /* farm_name is required */,
      );
    }

    return null;
  }

  // State field(s) for type widget.
  List<String>? typeValue;
  FormFieldController<List<String>>? typeValueController;
  // State field(s) for otherFarmTypeTextField widget.
  FocusNode? otherFarmTypeTextFieldFocusNode;
  TextEditingController? otherFarmTypeTextFieldTextController;
  String? Function(BuildContext, String?)?
      otherFarmTypeTextFieldTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  String? _textController3Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '6yipra1y' /* established_year is required */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  String? _textController4Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ld3cnugh' /* farm_size is required */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  String? _textController5Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'g0fssh83' /* about_farm is required */,
      );
    }

    return null;
  }

  // State field(s) for speciality widget.
  List<String>? specialityValue;
  FormFieldController<List<String>>? specialityValueController;
  // State field(s) for otherFarmSpecialtyTextField widget.
  FocusNode? otherFarmSpecialtyTextFieldFocusNode;
  TextEditingController? otherFarmSpecialtyTextFieldTextController;
  String? Function(BuildContext, String?)?
      otherFarmSpecialtyTextFieldTextControllerValidator;
  // State field(s) for practice widget.
  List<String>? practiceValue;
  FormFieldController<List<String>>? practiceValueController;
  // State field(s) for otherFarmPracticeTextField widget.
  FocusNode? otherFarmPracticeTextFieldFocusNode;
  TextEditingController? otherFarmPracticeTextFieldTextController;
  String? Function(BuildContext, String?)?
      otherFarmPracticeTextFieldTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController8;
  String? Function(BuildContext, String?)? textController8Validator;
  String? _textController8Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hkjrm9j9' /* Farm methods seprate using com... */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode6;
  TextEditingController? textController9;
  String? Function(BuildContext, String?)? textController9Validator;
  String? _textController9Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'j4nb1b8c' /* contact_email is required */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode7;
  TextEditingController? textController10;
  String? Function(BuildContext, String?)? textController10Validator;
  // Model for suspend component.
  late SuspendModel suspendModel;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    textController3Validator = _textController3Validator;
    textController4Validator = _textController4Validator;
    textController5Validator = _textController5Validator;
    textController8Validator = _textController8Validator;
    textController9Validator = _textController9Validator;
    suspendModel = createModel(context, () => SuspendModel());
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    otherFarmTypeTextFieldFocusNode?.dispose();
    otherFarmTypeTextFieldTextController?.dispose();

    textFieldFocusNode2?.dispose();
    textController3?.dispose();

    textFieldFocusNode3?.dispose();
    textController4?.dispose();

    textFieldFocusNode4?.dispose();
    textController5?.dispose();

    otherFarmSpecialtyTextFieldFocusNode?.dispose();
    otherFarmSpecialtyTextFieldTextController?.dispose();

    otherFarmPracticeTextFieldFocusNode?.dispose();
    otherFarmPracticeTextFieldTextController?.dispose();

    textFieldFocusNode5?.dispose();
    textController8?.dispose();

    textFieldFocusNode6?.dispose();
    textController9?.dispose();

    textFieldFocusNode7?.dispose();
    textController10?.dispose();

    suspendModel.dispose();
  }
}
