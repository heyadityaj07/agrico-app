import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/data_load_widget.dart';
import '/components/selectlocationcomponent_widget.dart';
import '/components/selectlocationcomponentedit_widget.dart';
import '/components/upload_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_media_display.dart';
import '/flutter_flow/flutter_flow_pdf_viewer.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import '/profile/log_out/log_out_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'farmerdetails_entry_widget.dart' show FarmerdetailsEntryWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:collection/collection.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

class FarmerdetailsEntryModel
    extends FlutterFlowModel<FarmerdetailsEntryWidget> {
  ///  Local state fields for this page.

  int? tabindex = 0;

  List<String> images = [];
  void addToImages(String item) => images.add(item);
  void removeFromImages(String item) => images.remove(item);
  void removeAtIndexFromImages(int index) => images.removeAt(index);
  void insertAtIndexInImages(int index, String item) =>
      images.insert(index, item);
  void updateImagesAtIndex(int index, Function(String) updateFn) =>
      images[index] = updateFn(images[index]);

  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in farmerdetailsEntry widget.
  FarmsRecord? farms;
  List<FarmsRecord>? containerPreviousSnapshot;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  bool isDataUploading_uploadDataFarmProfile = false;
  FFUploadedFile uploadedLocalFile_uploadDataFarmProfile =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataFarmProfile = '';

  bool isDataUploading_farmPhotsadd = false;
  List<FFUploadedFile> uploadedLocalFiles_farmPhotsadd = [];
  List<String> uploadedFileUrls_farmPhotsadd = [];

  bool isDataUploading_uploadDataFarmPhots = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataFarmPhots = [];
  List<String> uploadedFileUrls_uploadDataFarmPhots = [];

  // State field(s) for farm_name widget.
  FocusNode? farmNameFocusNode;
  TextEditingController? farmNameTextController;
  String? Function(BuildContext, String?)? farmNameTextControllerValidator;
  String? _farmNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'u22txoh7' /*  farms name is required */,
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
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  String? _textController3Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'mxtfcb18' /* establiesh year is required */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  String? _textController4Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'zwzloewt' /* farm size ois required */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  String? _textController5Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'xw92q8bz' /* Tell customers about your farm... */,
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
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController8;
  String? Function(BuildContext, String?)? textController8Validator;
  String? _textController8Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ewfmcayq' /* email is required */,
      );
    }

    return null;
  }

  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  FarmsRecord? draftFarm;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  FarmsRecord? draftFarm2;

  @override
  void initState(BuildContext context) {
    farmNameTextControllerValidator = _farmNameTextControllerValidator;
    textController3Validator = _textController3Validator;
    textController4Validator = _textController4Validator;
    textController5Validator = _textController5Validator;
    textController8Validator = _textController8Validator;
  }

  @override
  void dispose() {
    farmNameFocusNode?.dispose();
    farmNameTextController?.dispose();

    otherFarmTypeTextFieldFocusNode?.dispose();
    otherFarmTypeTextFieldTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController3?.dispose();

    textFieldFocusNode2?.dispose();
    textController4?.dispose();

    textFieldFocusNode3?.dispose();
    textController5?.dispose();

    otherFarmSpecialtyTextFieldFocusNode?.dispose();
    otherFarmSpecialtyTextFieldTextController?.dispose();

    otherFarmPracticeTextFieldFocusNode?.dispose();
    otherFarmPracticeTextFieldTextController?.dispose();

    textFieldFocusNode4?.dispose();
    textController8?.dispose();
  }
}
