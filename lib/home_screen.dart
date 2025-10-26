import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:rezorpay_api/api_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  var amountController = TextEditingController();
  Razorpay?  rezor;

  @override
  void initState() {
    super.initState();
    rezor = Razorpay();

    rezor?.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse success){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("payment data successfully${success.paymentId}")));
    });
    rezor?.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse error){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("payment failed")));
    });
    rezor?.on(Razorpay.EVENT_EXTERNAL_WALLET, (ExternalWalletResponse wallet){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("payment data done by wallet")));
    });

  }

  Widget build(BuildContext context) {
    return SafeArea(
        child:Scaffold(
          appBar:AppBar(
            title:Text("RezorPay"),
          backgroundColor: Colors.blue,),
      body:Column(
        children:[
          TextField(controller: amountController,decoration: InputDecoration(hintText: "enter amount"),),
          ElevatedButton(onPressed:()async {
            var amount = int.parse(amountController.text) *100;
            var orderId=await ApiHelper.createOrderId(amount);
            var options = {
              'key': 'rzp_test_RD0BiIvkAPO6jt',
              'amount': amount,
              'name': 'Acme Corp.',
              "order_id":orderId,
              'description': 'Fine T-Shirt',
              'prefill': {
                'contact': '8888888888',
                'email': 'test@razorpay.com'
              }
            };
              rezor?.open(options);
            }, child:Text("Pay Now"))

        ],
      ),
    ));
  }
}
