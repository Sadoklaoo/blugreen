enum CardType {
  masterCard,
  visa,
  verve,
  others, // Any other card issuer
  invalid // We'll use this when the card is invalid
}

class PaymentCard {
  CardType? type;
  String? number;
  String? name;
  String? email;
  int? month;
  int? year;
  int? cvv;

  PaymentCard(
      { this.type,
       this.number,
       this.name,
       this.email,
       this.month,
       this.year,
       this.cvv});

  @override
  String toString() {
    return '[Type: $type, Number: $number, Name: $name, Month: $month, Year: $year, CVV: $cvv]';
  }
}
