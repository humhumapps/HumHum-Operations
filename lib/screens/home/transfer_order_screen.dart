import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get_it/get_it.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_admin/l10n/app_translations.dart';
import 'package:humhum_admin/misc/utils.dart';
import 'package:humhum_admin/models/api/api_response.dart';
import 'package:humhum_admin/models/api/captains/captain_info.dart';
import 'package:humhum_admin/models/api/orders/order_info.dart';
import 'package:humhum_admin/models/api/orders/transfer_order_model.dart';
import 'package:humhum_admin/services/data_api_service.dart';
import 'package:humhum_admin/services/location_service.dart';
import 'package:humhum_admin/services/orders_api_service.dart';
import 'package:humhum_admin/stores/application_store.dart';
import 'package:humhum_admin/stores/ui/home/transfer_order_screen_store.dart';

class TransferOrderScreen extends StatefulWidget {
  final OrderInfo order;

  const TransferOrderScreen(this.order, {super.key});

  @override
  State<TransferOrderScreen> createState() => _TransferOrderScreen();
}

class _TransferOrderScreen extends State<TransferOrderScreen>
    with AutomaticKeepAliveClientMixin<TransferOrderScreen> {
  late final _appStore = GetIt.instance.get<ApplicationStore>();
  late final _dataApiService = GetIt.instance.get<DataApiService>();
  late final _ordersApiService = GetIt.instance.get<OrdersApiService>();
  late final _locationService = GetIt.instance.get<LocationService>();

  final _store = TransferOrderScreenStore(false);

  late GoogleMapController _controller;
  late final PolylinePoints _polylinePoints = PolylinePoints();

  List<CaptainInfo> _captains = [];

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Observer(
            builder: (context) => DropdownSearch<CaptainInfo>(
              asyncItems: (String filter) async => getData(filter),
              popupProps: PopupProps.menu(
                showSearchBox: true,
                itemBuilder: captainInfoItemBuilder,
              ),
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  labelText: AppTr.of(context).search,
                  hintText: AppTr.of(context).searchByCaptainInfo,
                ),
              ),
              selectedItem: _store.selectedCaptain,
              onChanged: (CaptainInfo? selectedCaptain) {
                _store.setSelectedCaptain(selectedCaptain);

                if (selectedCaptain == null) {
                  return;
                }

                final Marker? captainMarker = _store.markers.firstWhereOrNull(
                    (m) => m.markerId.value == selectedCaptain.id);

                if (captainMarker == null) {
                  return;
                }

                _controller.showMarkerInfoWindow(captainMarker.markerId);

                final LatLngBounds bounds =
                    _locationService.boundsFromLatLngList([
                  captainMarker.position,
                ]);

                _controller
                    .animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));
              },
            ),
          ),
        ),
        Expanded(
          child: Observer(
            builder: (context) => GoogleMap(
              zoomControlsEnabled: true,
              mapToolbarEnabled: false,
              buildingsEnabled: false,
              //polylines: _store.polylines,
              markers: _store.markers,
              initialCameraPosition: CameraPosition(
                  target: widget.order.dropOffLocation.location, zoom: 14),
              onMapCreated: (GoogleMapController controller) async {
                _controller = controller;

                addMarkers();

                addPolylines();
              },
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () async => sendOrder(),
                child: Text(AppTr.of(context).sendOrder),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: ElevatedButton(
                onPressed: () async => transferOrder(),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                child: Text(AppTr.of(context).transferOrder),
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget captainInfoItemBuilder(
      BuildContext context, CaptainInfo captain, bool isSelected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: ListTile(
        leading: CircleAvatar(

          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: captain.profilePhoto,
              placeholder: (context, url) =>
                  const CircularProgressIndicator(value: null),
              errorWidget: (context, url, error) =>
                  Image.asset("images/user.png"),
            ),
          ),
        ),
        title: Text(captain.toString()),
        trailing: RatingBar.builder(
            itemSize: 18,
            minRating: 1,
            allowHalfRating: true,
            ignoreGestures: true,
            initialRating: captain.rating,
            itemBuilder: (context, index) => const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
            onRatingUpdate: (_) => {}),
      ),
    );
  }

  Future<void> addMarkers() async {
    final List<Marker> markers = [];

    final placeName =
        widget.order.pickUpLocation.name ?? AppTr.of(context).fromAddressHint;

    final clientName =
        widget.order.dropOffLocation?.name ?? AppTr.of(context).toAddressHint;

    final clientIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5),
        "images/client_pin.png");

    final clientMarker = Marker(
      markerId: const MarkerId("client_marker"),
      position: widget.order.dropOffLocation.location,
      infoWindow: InfoWindow(title: clientName),
      icon: clientIcon,
    );

    markers.add(clientMarker);

    final placeIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5),
        "images/store_pin.png");

    final placeMarker = Marker(
      markerId: const MarkerId("place_marker"),
      position: widget.order.pickUpLocation.location,
      infoWindow: InfoWindow(title: placeName),
      icon: placeIcon,
    );

    markers.add(placeMarker);

    List<LatLng> locations = [
      widget.order.pickUpLocation.location,
      widget.order.dropOffLocation.location,
    ];

    for (CaptainInfo captain in _captains) {
      if (captain.location == null) {
        continue;
      }

      final captainIcon = await BitmapDescriptor.fromAssetImage(
          const ImageConfiguration(devicePixelRatio: 2.5),
          "images/captain_pin.png");

      final captainMarker = Marker(
          markerId: MarkerId(captain.id),
          position: captain.location!,
          infoWindow: InfoWindow(title: captain.name),
          icon: captainIcon,
          onTap: () {
            _store.setSelectedCaptain(captain);
          });

      markers.add(captainMarker);

      locations.add(captain.location!);
    }

    final LatLngBounds bounds =
        _locationService.boundsFromLatLngList(locations);

    _controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));

    _store.setMarkers(Set.from(markers));
  }

  Future<void> addPolylines() async {
    List<PointLatLng>? polylineRoute;

    if (widget.order.route != null) {
      try {
        polylineRoute = _polylinePoints.decodePolyline(widget.order.route!);
      } catch (e) {
        debugPrint(e.toString());
      }
    }

    if (polylineRoute == null) return;

    final clientToPlacePolyline = Polyline(
        polylineId: const PolylineId("client_to_place_polyline"),
        color: const Color(0xFFA97301),
        width: 6,
        points: polylineRoute
            .map((point) => LatLng(point.latitude, point.longitude))
            .toList());

    _store.setPolylines({clientToPlacePolyline});
  }

  Future<List<CaptainInfo>> getData(String filter) async {
    final ApiResponse apiResponse = await _dataApiService.getCaptains(
        uid: _appStore.admin!.uid, orderId: widget.order.id, search: filter);

    if (apiResponse.error) {
      final String message =
          Utils.getErrorMessages(apiResponse, _appStore.navigatorKey.currentContext!).firstOrNull ??
              AppTr.of(_appStore.navigatorKey.currentContext!).errorGeneral;

      await Utils.showAlert(
          _appStore.navigatorKey.currentContext!, AppTr.of(_appStore.navigatorKey.currentContext!).appName, message);

      return [];
    }

    _captains =
        apiResponse.arrayData!.map((c) => CaptainInfo.fromJson(c)).toList();

    await addMarkers();

    return _captains;
  }

  Future<void> sendOrder() async {
    if (_store.selectedCaptain == null) {
      await Utils.showAlert(context, AppTr.of(context).appName,
          AppTr.of(context).errorSelectCaptain);

      return;
    }

    Utils.showProgressDialog(context, null);

    final model =
        TransferOrderModel(widget.order.id, _store.selectedCaptain!.id);

    final ApiResponse apiResponse =
        await _ordersApiService.sendOrder(_appStore.admin!.uid, model);

    _appStore.navigatorKey.currentState!.pop();

    if (apiResponse.error) {
      final String errorMessage = apiResponse.messages.firstOrNull ??
          AppTr.of(_appStore.navigatorKey.currentContext!).errorGeneral;

      await Utils.showAlert(
          _appStore.navigatorKey.currentContext!,
          AppTr.of(_appStore.navigatorKey.currentContext!).appName,
          errorMessage);

      return;
    }

    await Utils.showAlert(
        _appStore.navigatorKey.currentContext!,
        AppTr.of(_appStore.navigatorKey.currentContext!).appName,
        AppTr.of(_appStore.navigatorKey.currentContext!).orderSentSuccessfully);

    _appStore.navigatorKey.currentState!.pop();
  }

  Future<void> transferOrder() async {
    if (_store.selectedCaptain == null) {
      await Utils.showAlert(context, AppTr.of(context).appName,
          AppTr.of(context).errorSelectCaptain);

      return;
    }

    Utils.showProgressDialog(context, null);

    final model =
        TransferOrderModel(widget.order.id, _store.selectedCaptain!.id);

    final ApiResponse apiResponse =
        await _ordersApiService.transferOrder(_appStore.admin!.uid, model);

    _appStore.navigatorKey.currentState!.pop();

    if (apiResponse.error) {
      final String errorMessage = apiResponse.messages.firstOrNull ??
          AppTr.of(_appStore.navigatorKey.currentContext!).errorGeneral;

      await Utils.showAlert(
          _appStore.navigatorKey.currentContext!,
          AppTr.of(_appStore.navigatorKey.currentContext!).appName,
          errorMessage);

      return;
    }

    await Utils.showAlert(
        _appStore.navigatorKey.currentContext!,
        AppTr.of(_appStore.navigatorKey.currentContext!).appName,
        AppTr.of(_appStore.navigatorKey.currentContext!)
            .orderTransferredSuccessfully);

    _appStore.navigatorKey.currentState!.pop();
  }

  @override
  bool get wantKeepAlive => true;
}
