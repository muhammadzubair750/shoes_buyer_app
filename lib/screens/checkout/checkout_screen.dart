import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/widgets/custom_button.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// DELIVERY ADDRESS
                  _sectionTitle("Delivery Address"),
                  const SizedBox(height: 12),
                  _addressCard(),

                  const SizedBox(height: 24),

                  /// PAYMENT METHOD
                  _sectionTitle("Payment Method"),
                  const SizedBox(height: 12),
                  _paymentCard(),

                  const SizedBox(height: 24),

                  /// ORDER SUMMARY
                  _sectionTitle("Order Summary"),
                  const SizedBox(height: 12),
                  _orderSummaryCard(),
                ],
              ),
            ),
          ),

          /// BOTTOM TOTAL + BUTTON
          _bottomCheckoutSection(),
        ],
      ),
    );
  }

  /////////////////////////////////////////////////
  /// SECTION TITLE
  /////////////////////////////////////////////////
  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  /////////////////////////////////////////////////
  /// ADDRESS CARD
  /////////////////////////////////////////////////
  Widget _addressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.location_on, color: Color(0xFF5B9EE1)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "John Doe",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "3517 W. Gray St. Utica, Pennsylvania 57867",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "+1 202 555 0136",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.edit, size: 18, color: Colors.grey),
        ],
      ),
    );
  }

  /////////////////////////////////////////////////
  /// PAYMENT CARD
  /////////////////////////////////////////////////
  Widget _paymentCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 60,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.credit_card, color: Colors.black54),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "**** **** **** 2512",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
          const Icon(Icons.keyboard_arrow_right, color: Colors.grey),
        ],
      ),
    );
  }

  /////////////////////////////////////////////////
  /// ORDER SUMMARY CARD
  /////////////////////////////////////////////////
  Widget _orderSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        children: const [
          _SummaryRow(title: "Subtotal", value: "\$240.00"),
          SizedBox(height: 10),
          _SummaryRow(title: "Shipping", value: "\$10.00"),
          Divider(height: 25),
          _SummaryRow(
            title: "Total",
            value: "\$250.00",
            isTotal: true,
          ),
        ],
      ),
    );
  }

  /////////////////////////////////////////////////
  /// BOTTOM SECTION
  /////////////////////////////////////////////////
  Widget _bottomCheckoutSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
          )
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _SummaryRow(
              title: "Total Amount",
              value: "\$250.00",
              isTotal: true,
            ),
            const SizedBox(height: 16),
            CustomButton(text: 'Confirm & Pay', onPressed: (){
            })
          ],
        ),
      ),
    );
  }

  /////////////////////////////////////////////////
  /// COMMON CARD DECORATION
  /////////////////////////////////////////////////
  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.08),
          blurRadius: 12,
          spreadRadius: 2,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////////////////
// SUMMARY ROW WIDGET
//////////////////////////////////////////////////////////

class _SummaryRow extends StatelessWidget {
  final String title;
  final String value;
  final bool isTotal;

  const _SummaryRow({
    required this.title,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            color: isTotal ? Colors.black : Colors.grey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: FontWeight.bold,
            color:
            isTotal ? const Color(0xFF5B9EE1) : Colors.black,
          ),
        ),
      ],
    );
  }
}
