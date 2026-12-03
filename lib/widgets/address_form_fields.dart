import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/models.dart';

/// Reusable 6-field delivery address form shared between Profile and Checkout.
class AddressFormFields extends StatelessWidget {
  const AddressFormFields({
    super.key,
    required this.fullNameController,
    required this.mobileController,
    required this.houseController,
    required this.areaController,
    required this.cityController,
    required this.pincodeController,
  });

  final TextEditingController fullNameController;
  final TextEditingController mobileController;
  final TextEditingController houseController;
  final TextEditingController areaController;
  final TextEditingController cityController;
  final TextEditingController pincodeController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: fullNameController,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Full name'),
          validator: (v) => DeliveryAddress.validateRequired(v, 'Full name'),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: mobileController,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          decoration: const InputDecoration(
            labelText: 'Mobile number',
            hintText: '10-digit mobile number',
          ),
          validator: DeliveryAddress.validateMobile,
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: houseController,
          decoration: const InputDecoration(labelText: 'House / flat and building'),
          validator: (v) =>
              DeliveryAddress.validateRequired(v, 'House / flat and building'),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: areaController,
          decoration: const InputDecoration(labelText: 'Area / locality'),
          validator: (v) =>
              DeliveryAddress.validateRequired(v, 'Area / locality'),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: cityController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'City'),
                validator: (v) => DeliveryAddress.validateRequired(v, 'City'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextFormField(
                controller: pincodeController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],
                decoration: const InputDecoration(
                  labelText: 'Pincode',
                  hintText: '6 digits',
                ),
                validator: DeliveryAddress.validatePincode,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
