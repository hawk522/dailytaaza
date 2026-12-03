import 'package:flutter/material.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/address_form_fields.dart';
import '../widgets/common_widgets.dart';
import 'cart_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fullNameCtrl;
  late final TextEditingController _mobileCtrl;
  late final TextEditingController _houseCtrl;
  late final TextEditingController _areaCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _pincodeCtrl;

  String _paymentMethod = 'Cash on delivery';
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final state = AppStateScope.of(context);
    final addr = state.address;
    _fullNameCtrl = TextEditingController(
      text: addr.fullName.isNotEmpty ? addr.fullName : (state.user?.name ?? ''),
    );
    _mobileCtrl = TextEditingController(text: addr.mobile);
    _houseCtrl = TextEditingController(text: addr.house);
    _areaCtrl = TextEditingController(text: addr.area);
    _cityCtrl = TextEditingController(text: addr.city);
    _pincodeCtrl = TextEditingController(text: addr.pincode);
  }

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _mobileCtrl.dispose();
    _houseCtrl.dispose();
    _areaCtrl.dispose();
    _cityCtrl.dispose();
    _pincodeCtrl.dispose();
    super.dispose();
  }

  void _submitOrder(AppState state) {
    if (!(_formKey.currentState?.validate() ?? false)) {
      showAppFeedback(
        context,
        'Please complete all delivery address fields accurately.',
        isError: true,
      );
      return;
    }

    final address = DeliveryAddress(
      fullName: _fullNameCtrl.text.trim(),
      mobile: _mobileCtrl.text.trim(),
      house: _houseCtrl.text.trim(),
      area: _areaCtrl.text.trim(),
      city: _cityCtrl.text.trim(),
      pincode: _pincodeCtrl.text.trim(),
    );

    final order = state.placeOrder(
      deliveryAddress: address,
      paymentMethod: _paymentMethod,
    );
    Navigator.of(context).pop(order);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final items = state.cartItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.card),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Delivery address',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  AddressFormFields(
                    fullNameController: _fullNameCtrl,
                    mobileController: _mobileCtrl,
                    houseController: _houseCtrl,
                    areaController: _areaCtrl,
                    cityController: _cityCtrl,
                    pincodeController: _pincodeCtrl,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Material(
              color: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.card),
                side: const BorderSide(color: AppColors.border),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Payment method',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    RadioGroup<String>(
                      groupValue: _paymentMethod,
                      onChanged: (v) {
                        if (v != null) setState(() => _paymentMethod = v);
                      },
                      child: Column(
                        children: [
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            value: 'Cash on delivery',
                            activeColor: AppColors.forestGreen,
                            title: const Text(
                              'Cash on delivery',
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                            ),
                            subtitle: const Text(
                              'Pay by cash when your groceries arrive',
                              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                            ),
                          ),
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            value: 'UPI on delivery',
                            activeColor: AppColors.forestGreen,
                            title: const Text(
                              'UPI on delivery',
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                            ),
                            subtitle: const Text(
                              'Scan QR with your delivery partner at the door',
                              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.card),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order summary (${itemCountLabel(state.totalItemCount)})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${item.product.name} × ${item.quantity}',
                              style: const TextStyle(fontSize: 13.5),
                            ),
                          ),
                          Text(
                            '₹${item.lineTotal}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            BillDetailsCard(state: state),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: items.isEmpty ? null : () => _submitOrder(state),
              child: Text('Place order · ₹${state.grandTotal}'),
            ),
          ],
        ),
      ),
    );
  }
}
