import 'package:flutter/material.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';
import '../widgets/gender_dropdown.dart';
import '../widgets/labeled_text_field.dart';
import '../widgets/submit_button.dart';
class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController(text: "Cody Fisher");
  final emailController = TextEditingController(text: "cody.fisher45@example");
  final dobController = TextEditingController(text: "12/07/1990");
  final phoneController = TextEditingController(text: "+1 234 453 231 506");

  String gender = "Male";

  Future<void> _selectDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(1990, 7, 12),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      setState(() {
        dobController.text =
        "${pickedDate.day.toString().padLeft(2, '0')}/"
            "${pickedDate.month.toString().padLeft(2, '0')}/"
            "${pickedDate.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "My Details", active: 0),
      bottomNavigationBar: const CustomBottomNavBar(isActive: 4),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              LabeledTextField(label: "Full Name", controller: fullNameController),
              const SizedBox(height: 16),

              LabeledTextField(
                label: "Email Address",
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              LabeledTextField(
                label: "Date of Birth",
                controller: dobController,
                readOnly: true,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: _selectDate,
                ),
              ),
              const SizedBox(height: 16),

              GenderDropdown(
                value: gender,
                onChanged: (value) {
                  setState(() => gender = value!);
                },
              ),
              const SizedBox(height: 16),

              LabeledTextField(
                label: "Phone Number",
                controller: phoneController,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 100),

              SubmitButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Details Submitted")),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
