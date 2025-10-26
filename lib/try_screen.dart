import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class TryScreen extends StatefulWidget {
  const TryScreen({super.key});

  @override
  State<TryScreen> createState() => _TryScreenState();
}

class _TryScreenState extends State<TryScreen> {
  var amountController = TextEditingController();
  Razorpay? razorpay;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    razorpay = Razorpay();
    razorpay?.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse success){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("payment data success")));
    });
    razorpay?.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("payment data failed")));
    });
    razorpay?.on(Razorpay.EVENT_EXTERNAL_WALLET, (ExternalWalletResponse){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("payment data done by wallet")));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(
            controller:amountController ,decoration: InputDecoration(hintText: "enter amount"),
          ),
          ElevatedButton(onPressed: () {
            var amount =  int.parse(amountController.text) *100;


          }, child: Text("Pay NOw"))
        ],
      ),
    );
  }
}
