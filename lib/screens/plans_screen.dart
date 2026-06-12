import 'package:flutter/material.dart';

import '../models/plan_model.dart';
import '../services/buy_plan_service.dart';
import '../services/plan_service.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../services/razorpay_service.dart';
import '../services/verify_payment_service.dart';

class PlansScreen extends StatefulWidget {
  final String token;

  const PlansScreen({
    super.key,
    required this.token,
  });

  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  List<PlanModel> plans = [];

  bool isLoading = true;
  late Razorpay razorpay;
  PlanModel? selectedPlan;

  @override
  void initState() {
    super.initState();

    loadPlans();

    razorpay = Razorpay();

    razorpay.on(
      Razorpay.EVENT_PAYMENT_SUCCESS,
      handlePaymentSuccess,
    );

    razorpay.on(
      Razorpay.EVENT_PAYMENT_ERROR,
      handlePaymentError,
    );

    razorpay.on(
      Razorpay.EVENT_EXTERNAL_WALLET,
      handleExternalWallet,
    );
  }

  Future<void> loadPlans() async {
    try {
      final data = await PlanService.getPlans(
        widget.token,
      );

      setState(() {
        plans = data;

        isLoading = false;
      });
    } catch (e) {
      print(e);

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    razorpay.clear();

    super.dispose();
  }

  void handlePaymentSuccess(
      PaymentSuccessResponse response,
      ) async {

    try {

      final result =
      await VerifyPaymentService
          .verifyPayment(

        token: widget.token,

        razorpayOrderId:
        response.orderId!,

        razorpayPaymentId:
        response.paymentId!,

        razorpaySignature:
        response.signature!,

        planId:
        selectedPlan!.id,
      );

      print(result);

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Membership Activated",
          ),
        ),
      );

      Navigator.pop(context);

    } catch (e) {

      print(e);

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text(e.toString()),
        ),
      );
    }
  }

  void handlePaymentError(
      PaymentFailureResponse response,
      ) {
    print("PAYMENT ERROR: ${response.message}");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Payment Failed"),
      ),
    );
  }

  void handleExternalWallet(
      ExternalWalletResponse response,
      ) {
    print("EXTERNAL WALLET: ${response.walletName}");
  }

  void openCheckout(
      PlanModel plan,
      String orderId,
      ) {
    var options = {
      'key': 'rzp_test_SwGqCYoF3WUnQG',
      'amount': plan.price * 100,
      'currency': 'INR',
      'name': 'Gym Management',
      'description': plan.name,
      'order_id': orderId,
      'prefill': {
        'contact': '9876543210',
        'email': 'member@gmail.com',
      },
    };

    try {
      razorpay.open(options);
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: const Text(
          "Membership Plans",
        ),
      ),
      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: plans.length,
        itemBuilder: (
            context,
            index,
            ) {
          final plan = plans[index];

          return Container(
            margin: const EdgeInsets.only(
              bottom: 20,
            ),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  plan.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "₹${plan.price}",
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "${plan.duration} Days",
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 20),
                ...plan.features.map(
                      (feature) => Padding(
                    padding: const EdgeInsets.only(
                      bottom: 10,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            feature.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(

                    // ------------------------------------------
                    // new: BUY BUTTON LOGIC
                    // ------------------------------------------
                    onPressed: () async {
                      try {
                        final response = await RazorpayService.createOrder(
                          token: widget.token,
                          planId: plan.id,
                        );

                        final order = response["order"];
                        selectedPlan = plan;

                        openCheckout(
                          plan,
                          order["id"],
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(e.toString()),
                          ),
                        );
                      }
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: const Text(
                      "Buy Membership",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}