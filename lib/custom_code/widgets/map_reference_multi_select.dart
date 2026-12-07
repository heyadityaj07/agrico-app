// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class MapReferenceMultiSelect extends StatefulWidget {
  const MapReferenceMultiSelect({
    super.key,
    this.width,
    this.height,
    required this.selectedOptions,
    required this.selectionType,
  });

  final double? width;
  final double? height;
  final List<String> selectedOptions;
  final String selectionType;

  @override
  State<MapReferenceMultiSelect> createState() =>
      _MapReferenceMultiSelectState();
}

class _MapReferenceMultiSelectState extends State<MapReferenceMultiSelect> {
  late List<String> _selected;
  List<ReferenceItemStructStruct> _farmTypes = [];
  List<ReferenceItemStructStruct> _specialties = [];
  List<ReferenceItemStructStruct> _practices = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _selected = List.of(widget.selectedOptions);
    _loadConfig();
  }

  Set<String> _collectNormalized(Iterable<String> values) {
    return values
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.isNotEmpty)
        .toSet();
  }

  List<ReferenceItemStructStruct> _filterUsedItems(
    List<ReferenceItemStructStruct> items,
    Set<String> usedValues,
  ) {
    if (usedValues.isEmpty) return const [];
    return items.where((item) {
      final id = item.id.trim().toLowerCase();
      final en = item.en.trim().toLowerCase();
      final fr = item.fr.trim().toLowerCase();
      return (id.isNotEmpty && usedValues.contains(id)) ||
          (en.isNotEmpty && usedValues.contains(en)) ||
          (fr.isNotEmpty && usedValues.contains(fr));
    }).toList();
  }

  Future<void> _loadConfig() async {
    try {
      final results = await Future.wait([
        queryConfigRecordOnce(singleRecord: true),
        queryFarmsRecordOnce(
          queryBuilder: (farmsRecord) => farmsRecord
              .where('is_suspend', isEqualTo: false)
              .where('approval_status', isEqualTo: true),
        ),
      ]);
      if (!mounted) return;

      final configRecords = results[0] as List<ConfigRecord>;
      final farms = results[1] as List<FarmsRecord>;

      if (configRecords.isEmpty) {
        setState(() => _isLoading = false);
        return;
      }

      final record = configRecords.first;
      final usedTypes = <String>{};
      final usedSpecialties = <String>{};
      final usedPractices = <String>{};

      for (final farm in farms) {
        usedTypes.addAll(_collectNormalized([
          ...farm.farmTypeIds,
          if (farm.farmType.isNotEmpty) farm.farmType,
        ]));
        usedSpecialties.addAll(_collectNormalized([
          ...farm.farmSpecialtyIds,
          ...farm.farmSpecialities,
        ]));
        usedPractices.addAll(_collectNormalized([
          ...farm.farmPracticeIds,
          ...farm.farmPractices,
          ...farm.farmingMethod,
        ]));
      }

      setState(() {
        _farmTypes = _filterUsedItems(record.farmTypes, usedTypes);
        _specialties =
            _filterUsedItems(record.farmSpecialties, usedSpecialties);
        _practices = _filterUsedItems(record.farmPractices, usedPractices);
        _isLoading = false;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void didUpdateWidget(covariant MapReferenceMultiSelect oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedOptions != widget.selectedOptions) {
      _selected = List.of(widget.selectedOptions);
    }
  }

  void _toggleOption(String id) {
    setState(() {
      if (_selected.contains(id)) {
        _selected.remove(id);
      } else {
        _selected.add(id);
      }
    });
    final state = FFAppState();
    if (widget.selectionType == 'types') {
      state.selectedFarmTypes = List.of(_selected);
    } else if (widget.selectionType == 'specialties') {
      state.selectedFarmSpecialties = List.of(_selected);
    } else {
      state.selectedFarmPractices = List.of(_selected);
    }
    state.update(() {});
  }

  @override
  Widget build(BuildContext context) {
    final french =
        FFLocalizations.of(context).languageCode.toLowerCase().startsWith('fr');
    final options = widget.selectionType == 'types'
        ? _farmTypes
        : widget.selectionType == 'specialties'
            ? _specialties
            : _practices;

    if (_isLoading) {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (options.isEmpty) {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            french ? 'Aucune option disponible' : 'No options available',
            style: FlutterFlowTheme.of(context).bodySmall.override(
                  fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  letterSpacing: 0.0,
                  useGoogleFonts:
                      !FlutterFlowTheme.of(context).bodySmallIsCustom,
                ),
          ),
        ),
      );
    }

    return SizedBox(
      width: widget.width,
      //   height: widget.height,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: options.map((option) {
            final id = option.id;
            final label = french
                ? (option.fr.isNotEmpty ? option.fr : option.en)
                : option.en;
            final displayText = label.isNotEmpty ? label : id;
            final selected = _selected.contains(id);

            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () => _toggleOption(id),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      width: 20.0,
                      height: 20.0,
                      decoration: BoxDecoration(
                        color: selected
                            ? FlutterFlowTheme.of(context).primarytheme
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(4.0),
                        border: Border.all(
                          color: selected
                              ? FlutterFlowTheme.of(context).primarytheme
                              : FlutterFlowTheme.of(context).textprimary,
                        ),
                      ),
                      child: Visibility(
                        visible: selected,
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 14.0,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    Expanded(
                      child: Text(
                        displayText,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily:
                                  FlutterFlowTheme.of(context).bodyMediumFamily,
                              color: FlutterFlowTheme.of(context).textprimary,
                              letterSpacing: 0.0,
                              useGoogleFonts: !FlutterFlowTheme.of(context)
                                  .bodyMediumIsCustom,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
