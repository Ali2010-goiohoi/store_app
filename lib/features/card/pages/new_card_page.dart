import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../managers/card_cubit.dart';
import '../../../data/models/card/card_model.dart';
import '../../common/widgets/custom_app_bar.dart';

class NewCardPage extends StatefulWidget {
  const NewCardPage({super.key});

  @override
  State<NewCardPage> createState() => _NewCardPageState();
}

class _NewCardPageState extends State<NewCardPage> {
  final _formKey = GlobalKey<FormState>();
  final _numberCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvcCtrl = TextEditingController();

  @override
  void dispose() {
    _numberCtrl.dispose();
    _expiryCtrl.dispose();
    _cvcCtrl.dispose();
    super.dispose();
  }

  void _saveCard() {
    if (_formKey.currentState!.validate()) {
      final newCard = CardModel(
        cardNumber: _numberCtrl.text,
        expiryDate: _expiryCtrl.text,
        securityCode: _cvcCtrl.text,
      );
      context.read<CardCubit>().addCard(newCard);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Card added successfully")),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "New Card", active: 0),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _numberCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Card Number",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                (v == null || v.isEmpty) ? "Enter card number" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _expiryCtrl,
                keyboardType: TextInputType.datetime,
                decoration: const InputDecoration(
                  labelText: "Expiry Date",
                  hintText: "YYYY-MM-DD",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                (v == null || v.isEmpty) ? "Enter expiry date" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cvcCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Security Code (CVC)",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                (v == null || v.isEmpty) ? "Enter security code" : null,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveCard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    "Add Card",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
