enum NotificationType {
  booking,
  payment,
  promotional,
  system;

  static NotificationType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'booking':
      case 'order':
        return NotificationType.booking;
      case 'payment':
      case 'transaction':
        return NotificationType.payment;
      case 'promo':
      case 'promotional':
      case 'discount':
        return NotificationType.promotional;
      case 'system':
      case 'alert':
      default:
        return NotificationType.system;
    }
  }
}
