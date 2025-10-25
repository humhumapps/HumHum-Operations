import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_admin/models/api/captains/captain_info.dart';
import 'package:mobx/mobx.dart';

part 'transfer_order_screen_store.g.dart';

class TransferOrderScreenStore = TransferOrderScreenBase
    with _$TransferOrderScreenStore;

abstract class TransferOrderScreenBase with Store {
  @observable
  bool isConnecting;

  @observable
  CaptainInfo? selectedCaptain;

  @observable
  Set<Polyline> polylines = {};

  @observable
  Set<Marker> markers = {};

  TransferOrderScreenBase(this.isConnecting);

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setSelectedCaptain(CaptainInfo? selectedCaptain) {
    this.selectedCaptain = selectedCaptain;
  }

  @action
  void setPolylines(Set<Polyline> polylines) {
    this.polylines = polylines;
  }

  @action
  void setMarkers(Set<Marker> markers) {
    this.markers = markers;
  }

  @action
  void addMarker(Marker marker) {
    markers.add(marker);
  }

  @action
  void removeMarker(String markerId) {
    markers.removeWhere((marker) => marker.markerId.value == markerId);
  }
}
