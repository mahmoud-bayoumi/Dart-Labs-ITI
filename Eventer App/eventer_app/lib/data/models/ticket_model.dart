/// Plain data model for a Ticket.
class TicketModel {
  const TicketModel({
    required this.id,
    required this.eventId,
    required this.ticketType,
    required this.price,
    required this.quantity,
    required this.qrCodeData,
    this.holderName = '',
    this.isUsed = false,
  });

  final String id;
  final String eventId;
  final String ticketType;
  final double price;
  final int quantity;
  final String qrCodeData;
  final String holderName;
  final bool isUsed;
}
