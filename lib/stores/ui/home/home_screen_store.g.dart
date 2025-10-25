// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_screen_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeScreenStore on HomeScreenBase, Store {
  Computed<bool?>? _$allOrdersFiltersComputed;

  @override
  bool? get allOrdersFilters => (_$allOrdersFiltersComputed ??= Computed<bool?>(
          () => super.allOrdersFilters,
          name: 'HomeScreenBase.allOrdersFilters'))
      .value;

  late final _$isConnectingAtom =
      Atom(name: 'HomeScreenBase.isConnecting', context: context);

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

  late final _$isOfflineAtom =
      Atom(name: 'HomeScreenBase.isOffline', context: context);

  @override
  bool get isOffline {
    _$isOfflineAtom.reportRead();
    return super.isOffline;
  }

  @override
  set isOffline(bool value) {
    _$isOfflineAtom.reportWrite(value, super.isOffline, () {
      super.isOffline = value;
    });
  }

  late final _$notAcceptedOrdersAtom =
      Atom(name: 'HomeScreenBase.notAcceptedOrders', context: context);

  @override
  bool get notAcceptedOrders {
    _$notAcceptedOrdersAtom.reportRead();
    return super.notAcceptedOrders;
  }

  @override
  set notAcceptedOrders(bool value) {
    _$notAcceptedOrdersAtom.reportWrite(value, super.notAcceptedOrders, () {
      super.notAcceptedOrders = value;
    });
  }

  late final _$acceptedByCaptainAtom =
      Atom(name: 'HomeScreenBase.acceptedByCaptain', context: context);

  @override
  bool get acceptedByCaptain {
    _$acceptedByCaptainAtom.reportRead();
    return super.acceptedByCaptain;
  }

  @override
  set acceptedByCaptain(bool value) {
    _$acceptedByCaptainAtom.reportWrite(value, super.acceptedByCaptain, () {
      super.acceptedByCaptain = value;
    });
  }

  late final _$captainPickedUpAtom =
      Atom(name: 'HomeScreenBase.captainPickedUp', context: context);

  @override
  bool get captainPickedUp {
    _$captainPickedUpAtom.reportRead();
    return super.captainPickedUp;
  }

  @override
  set captainPickedUp(bool value) {
    _$captainPickedUpAtom.reportWrite(value, super.captainPickedUp, () {
      super.captainPickedUp = value;
    });
  }

  late final _$captainDroppedOffAtom =
      Atom(name: 'HomeScreenBase.captainDroppedOff', context: context);

  @override
  bool get captainDroppedOff {
    _$captainDroppedOffAtom.reportRead();
    return super.captainDroppedOff;
  }

  @override
  set captainDroppedOff(bool value) {
    _$captainDroppedOffAtom.reportWrite(value, super.captainDroppedOff, () {
      super.captainDroppedOff = value;
    });
  }

  late final _$canceledByClientAtom =
      Atom(name: 'HomeScreenBase.canceledByClient', context: context);

  @override
  bool get canceledByClient {
    _$canceledByClientAtom.reportRead();
    return super.canceledByClient;
  }

  @override
  set canceledByClient(bool value) {
    _$canceledByClientAtom.reportWrite(value, super.canceledByClient, () {
      super.canceledByClient = value;
    });
  }

  late final _$canceledByCaptainAtom =
      Atom(name: 'HomeScreenBase.canceledByCaptain', context: context);

  @override
  bool get canceledByCaptain {
    _$canceledByCaptainAtom.reportRead();
    return super.canceledByCaptain;
  }

  @override
  set canceledByCaptain(bool value) {
    _$canceledByCaptainAtom.reportWrite(value, super.canceledByCaptain, () {
      super.canceledByCaptain = value;
    });
  }

  late final _$noCaptainsFoundAtom =
      Atom(name: 'HomeScreenBase.noCaptainsFound', context: context);

  @override
  bool get noCaptainsFound {
    _$noCaptainsFoundAtom.reportRead();
    return super.noCaptainsFound;
  }

  @override
  set noCaptainsFound(bool value) {
    _$noCaptainsFoundAtom.reportWrite(value, super.noCaptainsFound, () {
      super.noCaptainsFound = value;
    });
  }

  late final _$ordersTimeFilterAtom =
      Atom(name: 'HomeScreenBase.ordersTimeFilter', context: context);

  @override
  OrderTimeFilter get ordersTimeFilter {
    _$ordersTimeFilterAtom.reportRead();
    return super.ordersTimeFilter;
  }

  @override
  set ordersTimeFilter(OrderTimeFilter value) {
    _$ordersTimeFilterAtom.reportWrite(value, super.ordersTimeFilter, () {
      super.ordersTimeFilter = value;
    });
  }

  late final _$orderLocationFilterAtom =
      Atom(name: 'HomeScreenBase.orderLocationFilter', context: context);

  @override
  OrderLocationFilter get orderLocationFilter {
    _$orderLocationFilterAtom.reportRead();
    return super.orderLocationFilter;
  }

  @override
  set orderLocationFilter(OrderLocationFilter value) {
    _$orderLocationFilterAtom.reportWrite(value, super.orderLocationFilter, () {
      super.orderLocationFilter = value;
    });
  }

  late final _$freeCaptainsAtom =
      Atom(name: 'HomeScreenBase.freeCaptains', context: context);

  @override
  int? get freeCaptains {
    _$freeCaptainsAtom.reportRead();
    return super.freeCaptains;
  }

  @override
  set freeCaptains(int? value) {
    _$freeCaptainsAtom.reportWrite(value, super.freeCaptains, () {
      super.freeCaptains = value;
    });
  }

  late final _$captainsWithOneOrderAtom =
      Atom(name: 'HomeScreenBase.captainsWithOneOrder', context: context);

  @override
  int? get captainsWithOneOrder {
    _$captainsWithOneOrderAtom.reportRead();
    return super.captainsWithOneOrder;
  }

  @override
  set captainsWithOneOrder(int? value) {
    _$captainsWithOneOrderAtom.reportWrite(value, super.captainsWithOneOrder,
        () {
      super.captainsWithOneOrder = value;
    });
  }

  late final _$captainsWithTwoOrdersAtom =
      Atom(name: 'HomeScreenBase.captainsWithTwoOrders', context: context);

  @override
  int? get captainsWithTwoOrders {
    _$captainsWithTwoOrdersAtom.reportRead();
    return super.captainsWithTwoOrders;
  }

  @override
  set captainsWithTwoOrders(int? value) {
    _$captainsWithTwoOrdersAtom.reportWrite(value, super.captainsWithTwoOrders,
        () {
      super.captainsWithTwoOrders = value;
    });
  }

  late final _$captainsWithMultipleOrdersAtom =
      Atom(name: 'HomeScreenBase.captainsWithMultipleOrders', context: context);

  @override
  int? get captainsWithMultipleOrders {
    _$captainsWithMultipleOrdersAtom.reportRead();
    return super.captainsWithMultipleOrders;
  }

  @override
  set captainsWithMultipleOrders(int? value) {
    _$captainsWithMultipleOrdersAtom
        .reportWrite(value, super.captainsWithMultipleOrders, () {
      super.captainsWithMultipleOrders = value;
    });
  }

  late final _$companiesCaptainsAtom =
      Atom(name: 'HomeScreenBase.companiesCaptains', context: context);

  @override
  int? get companiesCaptains {
    _$companiesCaptainsAtom.reportRead();
    return super.companiesCaptains;
  }

  @override
  set companiesCaptains(int? value) {
    _$companiesCaptainsAtom.reportWrite(value, super.companiesCaptains, () {
      super.companiesCaptains = value;
    });
  }

  late final _$captainsWithSalaryAtom =
      Atom(name: 'HomeScreenBase.captainsWithSalary', context: context);

  @override
  int? get captainsWithSalary {
    _$captainsWithSalaryAtom.reportRead();
    return super.captainsWithSalary;
  }

  @override
  set captainsWithSalary(int? value) {
    _$captainsWithSalaryAtom.reportWrite(value, super.captainsWithSalary, () {
      super.captainsWithSalary = value;
    });
  }

  late final _$captainsWithoutSalaryAtom =
      Atom(name: 'HomeScreenBase.captainsWithoutSalary', context: context);

  @override
  int? get captainsWithoutSalary {
    _$captainsWithoutSalaryAtom.reportRead();
    return super.captainsWithoutSalary;
  }

  @override
  set captainsWithoutSalary(int? value) {
    _$captainsWithoutSalaryAtom.reportWrite(value, super.captainsWithoutSalary,
        () {
      super.captainsWithoutSalary = value;
    });
  }

  late final _$captainsFilterAtom =
      Atom(name: 'HomeScreenBase.captainsFilter', context: context);

  @override
  CaptainFilter get captainsFilter {
    _$captainsFilterAtom.reportRead();
    return super.captainsFilter;
  }

  @override
  set captainsFilter(CaptainFilter value) {
    _$captainsFilterAtom.reportWrite(value, super.captainsFilter, () {
      super.captainsFilter = value;
    });
  }

  late final _$markersAtom =
      Atom(name: 'HomeScreenBase.markers', context: context);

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

  late final _$statisticsDataAtom =
      Atom(name: 'HomeScreenBase.statisticsData', context: context);

  @override
  StatisticsModel get statisticsData {
    _$statisticsDataAtom.reportRead();
    return super.statisticsData;
  }

  @override
  set statisticsData(StatisticsModel value) {
    _$statisticsDataAtom.reportWrite(value, super.statisticsData, () {
      super.statisticsData = value;
    });
  }

  late final _$HomeScreenBaseActionController =
      ActionController(name: 'HomeScreenBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setIsOffline(bool isOffline) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setIsOffline');
    try {
      return super.setIsOffline(isOffline);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNotAcceptedOrders(bool notAcceptedOrders) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setNotAcceptedOrders');
    try {
      return super.setNotAcceptedOrders(notAcceptedOrders);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setAcceptedByCaptain(bool acceptedByCaptain) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setAcceptedByCaptain');
    try {
      return super.setAcceptedByCaptain(acceptedByCaptain);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCaptainPickedUp(bool captainPickedUp) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCaptainPickedUp');
    try {
      return super.setCaptainPickedUp(captainPickedUp);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCaptainDroppedOff(bool captainDroppedOff) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCaptainDroppedOff');
    try {
      return super.setCaptainDroppedOff(captainDroppedOff);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCanceledByClient(bool canceledByClient) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCanceledByClient');
    try {
      return super.setCanceledByClient(canceledByClient);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCanceledByCaptain(bool canceledByCaptain) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCanceledByCaptain');
    try {
      return super.setCanceledByCaptain(canceledByCaptain);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNoCaptainsFound(bool noCaptainsFound) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setNoCaptainsFound');
    try {
      return super.setNoCaptainsFound(noCaptainsFound);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setOrderTimeFilter(OrderTimeFilter orderTimeFilter) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setOrderTimeFilter');
    try {
      return super.setOrderTimeFilter(orderTimeFilter);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setOrderLocationFilter(OrderLocationFilter orderLocationFilter) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setOrderLocationFilter');
    try {
      return super.setOrderLocationFilter(orderLocationFilter);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setAllOrdersFilters(bool value) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setAllOrdersFilters');
    try {
      return super.setAllOrdersFilters(value);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCaptainFilter(CaptainFilter captainsFilter) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCaptainFilter');
    try {
      return super.setCaptainFilter(captainsFilter);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMarkers(Set<Marker> markers) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setMarkers');
    try {
      return super.setMarkers(markers);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addMarker(Marker marker) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.addMarker');
    try {
      return super.addMarker(marker);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeMarker(String markerId) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.removeMarker');
    try {
      return super.removeMarker(markerId);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setStatisticsData(StatisticsModel statisticsData) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setStatisticsData');
    try {
      return super.setStatisticsData(statisticsData);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFreeCaptains(int? freeCaptains) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setFreeCaptains');
    try {
      return super.setFreeCaptains(freeCaptains);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCaptainsWithOneOrder(int? captainsWithOneOrder) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCaptainsWithOneOrder');
    try {
      return super.setCaptainsWithOneOrder(captainsWithOneOrder);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCaptainsWithTwoOrders(int? captainsWithTwoOrders) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCaptainsWithTwoOrders');
    try {
      return super.setCaptainsWithTwoOrders(captainsWithTwoOrders);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCaptainsWithMultipleOrders(int? captainsWithMultipleOrders) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCaptainsWithMultipleOrders');
    try {
      return super.setCaptainsWithMultipleOrders(captainsWithMultipleOrders);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCompaniesCaptains(int? companiesCaptains) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCompaniesCaptains');
    try {
      return super.setCompaniesCaptains(companiesCaptains);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCaptainsWithSalary(int? captainsWithSalary) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCaptainsWithSalary');
    try {
      return super.setCaptainsWithSalary(captainsWithSalary);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCaptainsWithoutSalary(int? captainsWithoutSalary) {
    final _$actionInfo = _$HomeScreenBaseActionController.startAction(
        name: 'HomeScreenBase.setCaptainsWithoutSalary');
    try {
      return super.setCaptainsWithoutSalary(captainsWithoutSalary);
    } finally {
      _$HomeScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting},
isOffline: ${isOffline},
notAcceptedOrders: ${notAcceptedOrders},
acceptedByCaptain: ${acceptedByCaptain},
captainPickedUp: ${captainPickedUp},
captainDroppedOff: ${captainDroppedOff},
canceledByClient: ${canceledByClient},
canceledByCaptain: ${canceledByCaptain},
noCaptainsFound: ${noCaptainsFound},
ordersTimeFilter: ${ordersTimeFilter},
orderLocationFilter: ${orderLocationFilter},
freeCaptains: ${freeCaptains},
captainsWithOneOrder: ${captainsWithOneOrder},
captainsWithTwoOrders: ${captainsWithTwoOrders},
captainsWithMultipleOrders: ${captainsWithMultipleOrders},
companiesCaptains: ${companiesCaptains},
captainsWithSalary: ${captainsWithSalary},
captainsWithoutSalary: ${captainsWithoutSalary},
captainsFilter: ${captainsFilter},
markers: ${markers},
statisticsData: ${statisticsData},
allOrdersFilters: ${allOrdersFilters}
    ''';
  }
}
