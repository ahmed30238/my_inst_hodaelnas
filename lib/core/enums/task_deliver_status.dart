enum DeliverStatus { deliverDone, pending, notDelivered }

extension DeliveryStatusExtension on DeliverStatus {
  String get title {
    return switch (this) {
      DeliverStatus.deliverDone => "تم التسليم",
      DeliverStatus.pending => "قيد المراجعة",
      DeliverStatus.notDelivered => "لم يتم التسليم",
    };
  }

  String get requestValue {
    return switch (this) {
      DeliverStatus.deliverDone => "تم التسليم",
      DeliverStatus.pending => "pending",
      DeliverStatus.notDelivered => "لم يتم التسليم",
    };
  }
}
