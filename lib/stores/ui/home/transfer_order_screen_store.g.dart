// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_order_screen_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TransferOrderScreenStore on TransferOrderScreenBase, Store {
  late final _$isConnectingAtom =
      Atom(name: 'TransferOrderScreenBase.isConnecting', context: context);

  @override
  bool get isConnecting {
    _$isConnectingAtom.reportRead();
    return super.isConnecting;
  }

  @override
  set isConnecting(bool value) {
    _$isConnectingAtom.reportWrite(value, super.isConnecting, () {
      super.isConnecting = value;
    });
  }

  late final _$selectedCaptainAtom =
      Atom(name: 'TransferOrderScreenBase.selectedCaptain', context: context);

  @override
  CaptainInfo? get selectedCaptain {
    _$selectedCaptainAtom.reportRead();
    return super.selectedCaptain;
  }

  @override
  set selectedCaptain(CaptainInfo? value) {
    _$selectedCaptainAtom.reportWrite(value, super.selectedCaptain, () {
      super.selectedCaptain = value;
    });
  }

  late final _$polylinesAtom =
      Atom(name: 'TransferOrderScreenBase.polylines', context: context);

  @override
  Set<Polyline> get polylines {
    _$polylinesAtom.reportRead();
    return super.polylines;
  }

  @override
  set polylines(Set<Polyline> value) {
    _$polylinesAtom.reportWrite(value, super.polylines, () {
      super.polylines = value;
    });
  }

  late final _$markersAtom =
      Atom(name: 'TransferOrderScreenBase.markers', context: context);

  @override
  Set<Marker> get markers {
    _$markersAtom.reportRead();
    return super.markers;
  }

  @override
  set markers(Set<Marker> value) {
    _$markersAtom.reportWrite(value, super.markers, () {
      super.markers = value;
    });
  }

  late final _$TransferOrderScreenBaseActionController =
      ActionController(name: 'TransferOrderScreenBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$TransferOrderScreenBaseActionController.startAction(
        name: 'TransferOrderScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$TransferOrderScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSelectedCaptain(CaptainInfo? selectedCaptain) {
    final _$actionInfo = _$TransferOrderScreenBaseActionController.startAction(
        name: 'TransferOrderScreenBase.setSelectedCaptain');
    try {
      return super.setSelectedCaptain(selectedCaptain);
    } finally {
      _$TransferOrderScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPolylines(Set<Polyline> polylines) {
    final _$actionInfo = _$TransferOrderScreenBaseActionController.startAction(
        name: 'TransferOrderScreenBase.setPolylines');
    try {
      return super.setPolylines(polylines);
    } finally {
      _$TransferOrderScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMarkers(Set<Marker> markers) {
    final _$actionInfo = _$TransferOrderScreenBaseActionController.startAction(
        name: 'TransferOrderScreenBase.setMarkers');
    try {
      return super.setMarkers(markers);
    } finally {
      _$TransferOrderScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addMarker(Marker marker) {
    final _$actionInfo = _$TransferOrderScreenBaseActionController.startAction(
        name: 'TransferOrderScreenBase.addMarker');
    try {
      return super.addMarker(marker);
    } finally {
      _$TransferOrderScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeMarker(String markerId) {
    final _$actionInfo = _$TransferOrderScreenBaseActionController.startAction(
        name: 'TransferOrderScreenBase.removeMarker');
    try {
      return super.removeMarker(markerId);
    } finally {
      _$TransferOrderScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting},
selectedCaptain: ${selectedCaptain},
polylines: ${polylines},
markers: ${markers}
    ''';
  }
}
