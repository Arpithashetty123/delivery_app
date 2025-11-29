// ignore_for_file: constant_identifier_names

enum PartialDeliveryReason {
  damaged,
  rejected,
  other,
}

enum RescheduleReason { customerUnavailable, couldNotDeliver, other }

enum CancelReason {
  rejected,
  unpaid,
  multipleDelivery,
  other,
}

// enum PartialPickupReason {
//   in_use,
//   damaged,
//   other,
//     bottle_unavailable,
//   report_individual_issue,
// }

// enum BottleCollectionIssue {
//   in_use,
//     bottle_unavailable,
//   customer_unavailable,
//   damaged,
//   other,
// }

enum ReportAnIssue {
  customerUnavailable,
  damaged,
  other,
}
