import 'package:state_managerment_class/model/order_model.dart';

String orderStatusLabel(OrderStatus status) => switch (status) {
  OrderStatus.pending => '已下單（待接單）',
  OrderStatus.accepted => '店家已接單',
  OrderStatus.preparing => '製作中',
  OrderStatus.ready => '可取餐',
  OrderStatus.delivering => '外送中',
  OrderStatus.completed => '訂單完成',
};
