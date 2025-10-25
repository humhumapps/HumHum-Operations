import 'dart:async';
import 'dart:html';

import 'package:collection/collection.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_admin/l10n/app_translations.dart';
import 'package:humhum_admin/misc/api_codes.dart';
import 'package:humhum_admin/misc/app_theme.dart';
import 'package:humhum_admin/misc/const.dart';
import 'package:humhum_admin/misc/routes.dart';
import 'package:humhum_admin/misc/settings_const.dart';
import 'package:humhum_admin/misc/utils.dart';
import 'package:humhum_admin/models/api/api_response.dart';
import 'package:humhum_admin/models/api/captains/captain_filter.dart';
import 'package:humhum_admin/models/api/captains/captain_info.dart';
import 'package:humhum_admin/models/api/data_filters.dart';
import 'package:humhum_admin/models/api/data_model.dart';
import 'package:humhum_admin/models/api/orders/order_info.dart';
import 'package:humhum_admin/models/api/orders/order_time_filter.dart';
import 'package:humhum_admin/models/data/order_status.dart';
import 'package:humhum_admin/screens/home/change_captain_screen.dart';
import 'package:humhum_admin/screens/home/transfer_order_screen.dart';
import 'package:humhum_admin/services/data_api_service.dart';
import 'package:humhum_admin/services/location_service.dart';
import 'package:humhum_admin/stores/application_store.dart';
import 'package:humhum_admin/stores/ui/home/home_screen_store.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin<HomeScreen>, RestorationMixin<HomeScreen> {
  static const fontSize = 12.0;
  static const defaultLocation = LatLng(24.713913, 46.676478);
  static final displayDateTimeFormatter = DateFormat("d-M-yyyy hh:mm a", "en_US");

  late final _appStore = GetIt.instance.get<ApplicationStore>();
  late final _dataApiService = GetIt.instance.get<DataApiService>();
  late final _locationService = GetIt.instance.get<LocationService>();

  final _store = HomeScreenStore(false);
  late GoogleMapController _controller;

  late BitmapDescriptor captain,
      captainOneOrder,
      captainTwoOrder,
      captainMultipleOrders,
      salaryCaptain,
      salaryCaptainOneOrder,
      salaryCaptainTwoOrder,
      salaryCaptainMultipleOrders,
      companyCaptain,
      companyCaptainOneOrder,
      companyCaptainTwoOrder,
      companyCaptainMultipleOrders;
  late BitmapDescriptor clientConfirmed,
      clientAccepted,
      clientPickedUp,
      clientCompleted,
      clientCancelled,
      clientNoCaptainFound;
  late BitmapDescriptor storeConfirmed,
      storeAccepted,
      storePickedUp,
      storeCompleted,
      storeCancelled,
      storeNoCaptainFound;

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    if (_appStore.admin == null) {
      SchedulerBinding.instance.addPostFrameCallback((_) => Navigator.of(context).popAndPushNamed(Routes.splashScreen));

      return;
    }

    Future.sync(() async {
      captain = await getPinImage("captain_pin.png");
      captainOneOrder = await getPinImage("captain_one_order_pin.png");
      captainTwoOrder = await getPinImage("captain_two_orders_pin.png");
      captainMultipleOrders = await getPinImage("captain_multiple_orders_pin.png");

      salaryCaptain = await getPinImage("salary_captain_pin.png");
      salaryCaptainOneOrder = await getPinImage("salary_captain_one_order_pin.png");
      salaryCaptainTwoOrder = await getPinImage("salary_captain_two_orders_pin.png");
      salaryCaptainMultipleOrders = await getPinImage("salary_captain_multiple_orders_pin.png");

      companyCaptain = await getPinImage("company_captain_pin.png");
      companyCaptainOneOrder = await getPinImage("company_captain_one_order_pin.png");
      companyCaptainTwoOrder = await getPinImage("company_captain_two_orders_pin.png");
      companyCaptainMultipleOrders = await getPinImage("company_captain_multiple_orders_pin.png");

      clientConfirmed = await getPinImage("client_pin_confirmed.png");
      clientAccepted = await getPinImage("client_pin_accepted.png");
      clientPickedUp = await getPinImage("client_pin_picked_up.png");
      clientCompleted = await getPinImage("client_pin_completed.png");
      clientCancelled = await getPinImage("client_pin_cancelled.png");
      clientNoCaptainFound = await getPinImage("client_pin_no_captain_found.png");

      storeConfirmed = await getPinImage("store_pin_confirmed.png");
      storeAccepted = await getPinImage("store_pin_accepted.png");
      storePickedUp = await getPinImage("store_pin_picked_up.png");
      storeCompleted = await getPinImage("store_pin_completed.png");
      storeCancelled = await getPinImage("store_pin_cancelled.png");
      storeNoCaptainFound = await getPinImage("store_pin_no_captain_found.png");
    }).then((value) {
      getData();

      _timer = Timer.periodic(const Duration(seconds: 10), (_) async => getData());
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      appBar: const PreferredSize(preferredSize: Size.zero, child: SizedBox(height: 0)),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 250,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          getOrdersStatusFilterUi(),
                          const Divider(height: 1),
                          getCaptainsFilterUi(),
                          const Divider(height: 1),
                          getOrdersTimeFilterUi(),
                          const Divider(height: 1),
                          getOrdersLocationFilterUi(),
                          const Divider(height: 1),
                          ...getSettingsUi(),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Observer(
                          builder: (context) => _store.isOffline ? getOfflineStatusUi() : const SizedBox(height: 0),
                        ),
                        getMapUi(),
                      ],
                    ),
                  ),
                  getStatisticsUi(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getOfflineStatusUi() {
    return Container(
      height: 32,
      color: Colors.red,
      alignment: Alignment.center,
      child: Text(
        AppTr.of(context).offlineStatus,
        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget getMapUi() {
    return Observer(
      builder: (context) => Expanded(
        child: GoogleMap(
          zoomControlsEnabled: true,
          mapToolbarEnabled: false,
          buildingsEnabled: false,
          markers: _store.markers,
          initialCameraPosition: const CameraPosition(
            target: defaultLocation,
            zoom: 13,
          ),
          onMapCreated: (GoogleMapController controller) async {
            _controller = controller;
          },
        ),
      ),
    );
  }

  Widget getOrdersStatusFilterUi() {
    return Observer(
      builder: (context) => ExpansionTile(
        initiallyExpanded: false,
        title: Text(AppTr.of(context).ordersStatus, style: const TextStyle(fontSize: fontSize)),
        controlAffinity: ListTileControlAffinity.trailing,
        iconColor: Colors.white,
        backgroundColor: AppTheme.greyBackground,
        collapsedBackgroundColor: AppTheme.greyBackground,
        childrenPadding: const EdgeInsetsDirectional.only(start: 16),
        leading: Checkbox(
          tristate: true,
          activeColor: AppTheme.accent,
          checkColor: AppTheme.primary,
          value: _store.allOrdersFilters,
          onChanged: (bool? value) {
            _store.setAllOrdersFilters(value ?? false);
          },
        ),
        children: [
          getOrderStatusFilterWidget(_store.notAcceptedOrders, (value) => _store.setNotAcceptedOrders(value ?? false),
              AppTr.of(context).notAcceptedOrders),
          getOrderStatusFilterWidget(_store.acceptedByCaptain, (value) => _store.setAcceptedByCaptain(value ?? false),
              AppTr.of(context).acceptedByCaptain),
          getOrderStatusFilterWidget(_store.captainPickedUp, (value) => _store.setCaptainPickedUp(value ?? false),
              AppTr.of(context).captainPickedUp),
          getOrderStatusFilterWidget(_store.captainDroppedOff, (value) => _store.setCaptainDroppedOff(value ?? false),
              AppTr.of(context).captainDroppedOff),
          getOrderStatusFilterWidget(_store.canceledByClient, (value) => _store.setCanceledByClient(value ?? false),
              AppTr.of(context).canceledByClient),
          getOrderStatusFilterWidget(_store.canceledByCaptain, (value) => _store.setCanceledByCaptain(value ?? false),
              AppTr.of(context).canceledByCaptain),
          getOrderStatusFilterWidget(_store.noCaptainsFound, (value) => _store.setNoCaptainsFound(value ?? false),
              AppTr.of(context).noCaptainsFound),
        ],
      ),
    );
  }

  Widget getOrderStatusFilterWidget(bool currentValue, Function(bool? value) onChanged, String text) {
    return CheckboxListTile(
      controlAffinity: ListTileControlAffinity.leading,
      activeColor: AppTheme.accent,
      checkColor: AppTheme.primary,
      tileColor: AppTheme.primary,
      title: Text(text, style: const TextStyle(fontSize: fontSize)),
      value: currentValue,
      onChanged: onChanged,
    );
  }

  Widget getOrdersTimeFilterUi() {
    return Observer(
      builder: (context) => ExpansionTile(
        initiallyExpanded: false,
        title: Text(AppTr.of(context).ordersTime, style: const TextStyle(fontSize: fontSize)),
        controlAffinity: ListTileControlAffinity.trailing,
        iconColor: Colors.white,
        backgroundColor: AppTheme.greyBackground,
        collapsedBackgroundColor: AppTheme.greyBackground,
        childrenPadding: const EdgeInsetsDirectional.only(start: 16),
        children: [
          getOrderTimeFilterWidget(OrderTimeFilter.all, AppTr.of(context).all),
          getOrderTimeFilterWidget(OrderTimeFilter.fifteenMinutes, AppTr.of(context).fifteenMinutes),
          getOrderTimeFilterWidget(OrderTimeFilter.thirteenMinutes, AppTr.of(context).thirteenMinutes),
          getOrderTimeFilterWidget(OrderTimeFilter.fortyFiveMinutes, AppTr.of(context).fortyFiveMinutes),
          getOrderTimeFilterWidget(OrderTimeFilter.oneHour, AppTr.of(context).oneHour),
          getOrderTimeFilterWidget(OrderTimeFilter.twoHours, AppTr.of(context).twoHours),
          getOrderTimeFilterWidget(OrderTimeFilter.threeHours, AppTr.of(context).threeHours),
          getOrderTimeFilterWidget(OrderTimeFilter.sixHours, AppTr.of(context).sixHours),
          getOrderTimeFilterWidget(OrderTimeFilter.twentyFourHours, AppTr.of(context).twentyFourHours),
        ],
      ),
    );
  }

  Widget getOrderTimeFilterWidget(OrderTimeFilter filterValue, String text) {
    return RadioListTile<OrderTimeFilter>(
      activeColor: AppTheme.accent,
      title: Text(text, style: const TextStyle(fontSize: fontSize)),
      value: filterValue,
      groupValue: _store.ordersTimeFilter,
      onChanged: (value) {
        if (value == null) {
          return;
        }

        _store.setOrderTimeFilter(value);
      },
    );
  }

  Widget getOrdersLocationFilterUi() {
    return Observer(
      builder: (context) => ExpansionTile(
        initiallyExpanded: false,
        title: Text(AppTr.of(context).orderLocation, style: const TextStyle(fontSize: fontSize)),
        controlAffinity: ListTileControlAffinity.trailing,
        iconColor: Colors.white,
        backgroundColor: AppTheme.greyBackground,
        collapsedBackgroundColor: AppTheme.greyBackground,
        childrenPadding: const EdgeInsetsDirectional.only(start: 16),
        children: [
          getOrderLocationFilterWidget(OrderLocationFilter.all, AppTr.of(context).all),
          getOrderLocationFilterWidget(OrderLocationFilter.pickUp, AppTr.of(context).pickUp),
          getOrderLocationFilterWidget(OrderLocationFilter.dropOff, AppTr.of(context).dropOff),
        ],
      ),
    );
  }

  Widget getOrderLocationFilterWidget(OrderLocationFilter filterValue, String text) {
    return RadioListTile<OrderLocationFilter>(
      activeColor: AppTheme.accent,
      title: Text(text, style: const TextStyle(fontSize: fontSize)),
      value: filterValue,
      groupValue: _store.orderLocationFilter,
      onChanged: (value) {
        if (value == null) {
          return;
        }

        _store.setOrderLocationFilter(value);
      },
    );
  }

  Widget getCaptainsFilterUi() {
    return Observer(
      builder: (context) => ExpansionTile(
        initiallyExpanded: false,
        title: Text(AppTr.of(context).captainsFilters, style: const TextStyle(fontSize: fontSize)),
        controlAffinity: ListTileControlAffinity.trailing,
        iconColor: Colors.white,
        backgroundColor: AppTheme.greyBackground,
        collapsedBackgroundColor: AppTheme.greyBackground,
        childrenPadding: const EdgeInsetsDirectional.only(start: 16),
        children: [
          getCaptainFilterWidget(CaptainFilter.all, AppTr.of(context).all),
          getCaptainFilterWidget(CaptainFilter.companiesCaptains, AppTr.of(context).companiesCaptains),
          getCaptainFilterWidget(CaptainFilter.hasSalary, AppTr.of(context).captainsWithSalary),
          getCaptainFilterWidget(CaptainFilter.hasNoSalary, AppTr.of(context).captainsWithoutSalary),
        ],
      ),
    );
  }

  Widget getCaptainFilterWidget(CaptainFilter filterValue, String text) {
    return RadioListTile<CaptainFilter>(
      activeColor: AppTheme.accent,
      title: Text(text, style: const TextStyle(fontSize: fontSize)),
      value: filterValue,
      groupValue: _store.captainsFilter,
      onChanged: (value) {
        if (value == null) {
          return;
        }

        _store.setCaptainFilter(value);
      },
    );
  }

  List<Widget> getSettingsUi() {
    return [
      ListTile(
        title: Text(AppTr.of(context).centerMap, style: const TextStyle(fontSize: fontSize)),
        trailing: const Icon(Icons.arrow_forward_ios),
        tileColor: AppTheme.greyBackground,
        onTap: centerMap,
      ),
      const Divider(height: 1),
      ListTile(
        title: Text(AppTr.of(context).signOut, style: const TextStyle(fontSize: fontSize)),
        trailing: const Icon(Icons.arrow_forward_ios),
        tileColor: AppTheme.greyBackground,
        onTap: () async => signOut(),
      ),
    ];
  }

  Widget getStatisticsUi() {
    final AppTr appTr = AppTr.of(context);

    return SizedBox(
      width: 250,
      child: Observer(
        builder: (context) => Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            getStatisticsRow(_store.statisticsData.confirmedOrders, appTr.confirmedOrders, "store_pin_confirmed.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.statisticsData.noCaptainFoundOrders, appTr.noCaptainFoundOrders,
                "store_pin_no_captain_found.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.statisticsData.acceptedOrders, appTr.acceptedOrders, "store_pin_accepted.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.statisticsData.pickedUpOrders, appTr.pickedUpOrders, "store_pin_picked_up.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.statisticsData.droppedOffOrders, appTr.droppedOffOrders, "store_pin_completed.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.statisticsData.cancelledOrders, appTr.cancelledOrders, "store_pin_cancelled.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.freeCaptains, appTr.freeCaptains, "captain_pin.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.captainsWithOneOrder, appTr.captainsWithOneOrder, "captain_one_order_pin.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.captainsWithTwoOrders, appTr.captainsWithTwoOrders, "captain_two_orders_pin.png"),
            const Divider(height: 1),
            getStatisticsRow(
                _store.captainsWithMultipleOrders, appTr.captainsWithMultipleOrders, "captain_multiple_orders_pin.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.companiesCaptains, appTr.companiesCaptains, "company_captain_pin.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.captainsWithSalary, appTr.captainsWithSalary, "salary_captain_pin.png"),
            const Divider(height: 1),
            getStatisticsRow(_store.captainsWithoutSalary, appTr.captainsWithoutSalary, "captain_pin.png"),
            const Divider(height: 1),
            const Spacer(),
            Observer(
              builder: (context) => _store.isConnecting
                  ? const SizedBox(
                      height: 56,
                      width: 56,
                      child: Center(
                        child: CircularProgressIndicator(value: null),
                      ),
                    )
                  : const SizedBox(height: 0),
            )
          ],
        ),
      ),
    );
  }

  Widget getStatisticsRow(int? count, String title, String image) {
    return ListTile(
      trailing: Image.asset("images/$image", width: 32, height: 32),
      title: Text("$title (${count ?? "-"})", style: const TextStyle(fontSize: fontSize)),
      tileColor: AppTheme.greyBackground,
      iconColor: ListTileThemeData(),
    );
  }

  Future<void> getData() async {
    if (_store.isConnecting) {
      return;
    }

    _store.setIsConnecting(true);

    final model = DataFilters(
        notAcceptedOrders: _store.notAcceptedOrders,
        acceptedByCaptain: _store.acceptedByCaptain,
        captainPickedUp: _store.captainPickedUp,
        captainDroppedOff: _store.captainDroppedOff,
        canceledByClient: _store.canceledByClient,
        canceledByCaptain: _store.canceledByCaptain,
        noCaptainsFound: _store.noCaptainsFound,
        ordersTimeFilter: _store.ordersTimeFilter,
        captainsFilter: _store.captainsFilter);

    final ApiResponse apiResponse = await _dataApiService.getData(_appStore.admin!.uid, model);

    if (apiResponse.error) {
      if (apiResponse.code != ApiCodes.connectionFailed) {
        final String message =
            Utils.getErrorMessages(apiResponse, _appStore.navigatorKey.currentContext!).firstOrNull ??
                AppTr.of(_appStore.navigatorKey.currentContext!).errorGeneral;

        await Utils.showAlert(
            _appStore.navigatorKey.currentContext!, AppTr.of(_appStore.navigatorKey.currentContext!).appName, message);
      } else {
        _store.setIsOffline(true);
      }

      _store.setIsConnecting(false);

      return;
    }

    _store.setIsOffline(false);

    _store.setIsConnecting(false);

    final dataModel = DataModel.fromJson(apiResponse.data!);

    _store.setStatisticsData(dataModel.statistics);

    final markers = <Marker>[];

    for (OrderInfo order in dataModel.orders) {
      final String orderStoreId = "order_store_${order.id}_${Utils.generateRandomString(10)}";
      final String orderClientId = "order_client_${order.id}_${Utils.generateRandomString(10)}";

      final BitmapDescriptor storeIcon, clientIcon;

      switch (order.orderStatus) {
        case OrderStatus.confirmed:
          storeIcon = storeConfirmed;
          clientIcon = clientConfirmed;
          break;
        case OrderStatus.accepted:
          storeIcon = storeAccepted;
          clientIcon = clientAccepted;
          break;
        case OrderStatus.captainPickedUp:
          storeIcon = storePickedUp;
          clientIcon = clientPickedUp;
          break;
        case OrderStatus.captainDroppedOff:
          storeIcon = storeCompleted;
          clientIcon = clientCompleted;
          break;
        case OrderStatus.canceledByClient:
        case OrderStatus.canceledByCaptain:
          storeIcon = storeCancelled;
          clientIcon = clientCancelled;
          break;
        case OrderStatus.noCaptainsFound:
          storeIcon = storeNoCaptainFound;
          clientIcon = clientNoCaptainFound;
          break;
        default:
          continue;
      }

      if (_store.orderLocationFilter == OrderLocationFilter.all ||
          _store.orderLocationFilter == OrderLocationFilter.pickUp) {
        final String infoWindowTitle = "${order.pickUpLocation.name ?? "-"} \n${order.serialNumber}";

        final storeMarker = Marker(
          markerId: MarkerId(orderStoreId),
          position: order.pickUpLocation.location,
          infoWindow: InfoWindow(title: infoWindowTitle, onTap: () async => orderWasClicked(order)),
          icon: storeIcon,
        );

        markers.add(storeMarker);
      }

      if (_store.orderLocationFilter == OrderLocationFilter.all ||
          _store.orderLocationFilter == OrderLocationFilter.dropOff) {
        final clientMarker = Marker(
          markerId: MarkerId(orderClientId),
          position: order.dropOffLocation.location,
          infoWindow: InfoWindow(title: order.serialNumber, onTap: () async => orderWasClicked(order)),
          icon: clientIcon,
        );

        markers.add(clientMarker);
      }
    }

    int freeCaptains = 0;
    int captainsWithOneOrder = 0;
    int captainsWithTwoOrders = 0;
    int captainsWithMultipleOrders = 0;
    int companiesCaptains = 0;
    int captainsWithSalary = 0;
    int captainsWithoutSalary = 0;

    for (CaptainInfo captain in dataModel.captains) {
      if (captain.location == null) {
        continue;
      }

      final String captainId = "captain_${captain.id}_${Utils.generateRandomString(10)}";

      final BitmapDescriptor captainIcon;

      if (captain.company != null) {
        companiesCaptains++;

        switch (captain.currentOrders.length) {
          case 0:
            captainIcon = companyCaptain;
            freeCaptains++;
            break;
          case 1:
            captainIcon = companyCaptainOneOrder;
            captainsWithOneOrder++;
            break;
          case 2:
            captainIcon = companyCaptainTwoOrder;
            captainsWithTwoOrders++;
            break;
          default:
            captainIcon = companyCaptainMultipleOrders;
            captainsWithMultipleOrders++;
            break;
        }
      } else if (captain.hasSalary) {
        captainsWithSalary++;

        switch (captain.currentOrders.length) {
          case 0:
            captainIcon = salaryCaptain;
            freeCaptains++;
            break;
          case 1:
            captainIcon = salaryCaptainOneOrder;
            captainsWithOneOrder++;
            break;
          case 2:
            captainIcon = salaryCaptainTwoOrder;
            captainsWithTwoOrders++;
            break;
          default:
            captainIcon = salaryCaptainMultipleOrders;
            captainsWithMultipleOrders++;
            break;
        }
      } else {
        captainsWithoutSalary++;

        switch (captain.currentOrders.length) {
          case 0:
            captainIcon = this.captain;
            freeCaptains++;
            break;
          case 1:
            captainIcon = captainOneOrder;
            captainsWithOneOrder++;
            break;
          case 2:
            captainIcon = captainTwoOrder;
            captainsWithTwoOrders++;
            break;
          default:
            captainIcon = captainMultipleOrders;
            captainsWithMultipleOrders++;
            break;
        }
      }

      String infoWindowTitle = captain.name;

      if (captain.company != null) {
        infoWindowTitle += "\n${captain.company!.name}";
      }

      if (captain.lastLocationUpdate != null) {
        final String formattedLastLocationUpdate =
            displayDateTimeFormatter.format(captain.lastLocationUpdate!.toLocal());

        infoWindowTitle += "\n$formattedLastLocationUpdate";
      }

      final captainMarker = Marker(
        markerId: MarkerId(captainId),
        position: captain.location!,
        infoWindow: InfoWindow(title: infoWindowTitle, onTap: () async => showCaptainDetails(captain)),
        icon: captainIcon,
      );

      markers.add(captainMarker);
    }

    _store.setFreeCaptains(freeCaptains);
    _store.setCaptainsWithOneOrder(captainsWithOneOrder);
    _store.setCaptainsWithTwoOrders(captainsWithTwoOrders);
    _store.setCaptainsWithMultipleOrders(captainsWithMultipleOrders);
    _store.setCompaniesCaptains(companiesCaptains);
    _store.setCaptainsWithSalary(captainsWithSalary);
    _store.setCaptainsWithoutSalary(captainsWithoutSalary);

    _store.setMarkers(Set.from(markers));
  }

  Future<BitmapDescriptor> getPinImage(String name) async {
    return await BitmapDescriptor.fromAssetImage(const ImageConfiguration(devicePixelRatio: 1.5), "images/$name");
  }

  Future<void> orderWasClicked(OrderInfo order) async {
    if (order.orderStatus == OrderStatus.noCaptainsFound ||
        order.orderStatus == OrderStatus.canceledByClient ||
        order.orderStatus == OrderStatus.canceledByCaptain) {
      return await openOrderDetails(order);
    }

    await showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ListTile(
              title: Text(AppTr.of(context).orderDetails),
              onTap: () async => openOrderDetails(order),
            ),
            order.orderStatus == OrderStatus.confirmed
                ? ListTile(
                    title: Text(AppTr.of(context).transferOrder),
                    onTap: () async => transferOrder(order),
                  )
                : ListTile(
                    title: Text(AppTr.of(context).changeCaptain),
                    onTap: () async => changeCaptain(order),
                  ),
          ],
        ),
      ),
    );
  }

  Future<void> openOrderDetails(OrderInfo order) async {
    final url = "https://${Const.domain}/Admins/Orders/OrderDetails?id=${order.id}";

    window.open(url, "_blank");
  }

  Future<void> transferOrder(OrderInfo order) async {
    _appStore.navigatorKey.currentState!.pop();

    return showDialog(
        context: context,
        barrierDismissible: true,
        barrierColor: AppTheme.primary,
        builder: (context) {
          var height = MediaQuery.of(context).size.height * 0.8;
          var width = MediaQuery.of(context).size.width * 0.7;

          return AlertDialog(
            backgroundColor: Colors.transparent,
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              height: height,
              width: width,
              child: TransferOrderScreen(order),
            ),
          );
        });
  }

  Future<void> changeCaptain(OrderInfo order) async {
    _appStore.navigatorKey.currentState!.pop();

    return showDialog(
        context: context,
        barrierDismissible: true,
        barrierColor: AppTheme.primary,
        builder: (context) {
          var height = MediaQuery.of(context).size.height * 0.8;
          var width = MediaQuery.of(context).size.width * 0.7;

          return AlertDialog(
            backgroundColor: Colors.transparent,
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              height: height,
              width: width,
              child: ChangeCaptainScreen(order),
            ),
          );
        });
  }

  Future<void> showCaptainDetails(CaptainInfo captain) async {
    final url = "https://${Const.domain}/Admins/Captains/CaptainDetails?id=${captain.id}";

    window.open(url, "_blank");
  }

  void centerMap() {
    Iterable<LatLng> locations = _store.markers.map((m) => m.position);

    if (locations.isEmpty) {
      _controller.animateCamera(CameraUpdate.newCameraPosition(const CameraPosition(
        target: defaultLocation,
        zoom: 13,
      )));

      return;
    }

    LatLngBounds bounds = _locationService.boundsFromLatLngList(locations);

    _controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
  }

  Future<void> signOut() async {
    _appStore.admin = null;

    window.localStorage[SettingsConst.adminAccount] = "";

    try {
      await FirebaseMessaging.instance.unsubscribeFromTopic(Const.allOperatorsArabicTopic);

      await FirebaseMessaging.instance.unsubscribeFromTopic(Const.allOperatorsEnglishTopic);
    } catch (e) {
      debugPrint(e.toString());
    }

    _appStore.navigatorKey.currentState!.popAndPushNamed(Routes.loginScreen);
  }

  @override
  void dispose() {
    super.dispose();

    if (_timer?.isActive == true) {
      _timer?.cancel();
    }
  }

  @override
  bool get wantKeepAlive => true;

  @override
  String? get restorationId => Routes.homeScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}
}
