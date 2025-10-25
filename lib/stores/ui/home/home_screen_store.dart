import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_admin/models/api/captains/captain_filter.dart';
import 'package:humhum_admin/models/api/orders/order_time_filter.dart';
import 'package:humhum_admin/models/api/statistics_model.dart';
import 'package:mobx/mobx.dart';

part 'home_screen_store.g.dart';

class HomeScreenStore = HomeScreenBase with _$HomeScreenStore;

abstract class HomeScreenBase with Store {
  @observable
  bool isConnecting;

  @observable
  bool isOffline = false;

  //Orders filters observables
  @observable
  bool notAcceptedOrders = true;

  @observable
  bool acceptedByCaptain = false;

  @observable
  bool captainPickedUp = false;

  @observable
  bool captainDroppedOff = false;

  @observable
  bool canceledByClient = false;

  @observable
  bool canceledByCaptain = false;

  @observable
  bool noCaptainsFound = false;

  @observable
  OrderTimeFilter ordersTimeFilter = OrderTimeFilter.twoHours;

  @observable
  OrderLocationFilter orderLocationFilter = OrderLocationFilter.all;

  @observable
  int? freeCaptains;

  @observable
  int? captainsWithOneOrder;

  @observable
  int? captainsWithTwoOrders;

  @observable
  int? captainsWithMultipleOrders;

  @observable
  int? companiesCaptains;

  @observable
  int? captainsWithSalary;

  @observable
  int? captainsWithoutSalary;

  @computed
  bool? get allOrdersFilters {
    if (notAcceptedOrders &&
        acceptedByCaptain &&
        captainPickedUp &&
        captainDroppedOff &&
        canceledByClient &&
        canceledByCaptain &&
        noCaptainsFound) {
      return true;
    }

    if (!notAcceptedOrders &&
        !acceptedByCaptain &&
        !captainPickedUp &&
        !captainDroppedOff &&
        !canceledByClient &&
        !canceledByCaptain &&
        !noCaptainsFound) {
      return false;
    }

    return null;
  }

  @observable
  CaptainFilter captainsFilter = CaptainFilter.all;

  //Markers observables
  @observable
  Set<Marker> markers = {};

  //Statistics data
  @observable
  StatisticsModel statisticsData = StatisticsModel();

  HomeScreenBase(this.isConnecting);

  @action
  void setIsConnecting(bool isConnecting) {
    this.isConnecting = isConnecting;
  }

  @action
  void setIsOffline(bool isOffline) {
    this.isOffline = isOffline;
  }

  //Orders filters actions
  @action
  void setNotAcceptedOrders(bool notAcceptedOrders) {
    this.notAcceptedOrders = notAcceptedOrders;
  }

  @action
  void setAcceptedByCaptain(bool acceptedByCaptain) {
    this.acceptedByCaptain = acceptedByCaptain;
  }

  @action
  void setCaptainPickedUp(bool captainPickedUp) {
    this.captainPickedUp = captainPickedUp;
  }

  @action
  void setCaptainDroppedOff(bool captainDroppedOff) {
    this.captainDroppedOff = captainDroppedOff;
  }

  @action
  void setCanceledByClient(bool canceledByClient) {
    this.canceledByClient = canceledByClient;
  }

  @action
  void setCanceledByCaptain(bool canceledByCaptain) {
    this.canceledByCaptain = canceledByCaptain;
  }

  @action
  void setNoCaptainsFound(bool noCaptainsFound) {
    this.noCaptainsFound = noCaptainsFound;
  }

  @action
  void setOrderTimeFilter(OrderTimeFilter ordersTimeFilter) {
    this.ordersTimeFilter = ordersTimeFilter;
  }

  @action
  void setOrderLocationFilter(OrderLocationFilter orderLocationFilter) {
    this.orderLocationFilter = orderLocationFilter;
  }

  @action
  void setAllOrdersFilters(bool value) {
    notAcceptedOrders = acceptedByCaptain =
        captainPickedUp = captainDroppedOff = canceledByClient = canceledByCaptain = noCaptainsFound = value;
  }

  @action
  void setCaptainFilter(CaptainFilter captainsFilter) {
    this.captainsFilter = captainsFilter;
  }

  //Markers actions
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

  //Statistics data
  @action
  void setStatisticsData(StatisticsModel statisticsData) {
    this.statisticsData = statisticsData;
  }

  @action
  void setFreeCaptains(int? freeCaptains) {
    this.freeCaptains = freeCaptains;
  }

  @action
  void setCaptainsWithOneOrder(int? captainsWithOneOrder) {
    this.captainsWithOneOrder = captainsWithOneOrder;
  }

  @action
  void setCaptainsWithTwoOrders(int? captainsWithTwoOrders) {
    this.captainsWithTwoOrders = captainsWithTwoOrders;
  }

  @action
  void setCaptainsWithMultipleOrders(int? captainsWithMultipleOrders) {
    this.captainsWithMultipleOrders = captainsWithMultipleOrders;
  }

  @action
  void setCompaniesCaptains(int? companiesCaptains) {
    this.companiesCaptains = companiesCaptains;
  }

  @action
  void setCaptainsWithSalary(int? captainsWithSalary) {
    this.captainsWithSalary = captainsWithSalary;
  }

  @action
  void setCaptainsWithoutSalary(int? captainsWithoutSalary) {
    this.captainsWithoutSalary = captainsWithoutSalary;
  }
}

enum OrderLocationFilter {
  all,
  pickUp,
  dropOff,
}
