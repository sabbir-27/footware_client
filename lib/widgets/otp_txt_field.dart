import 'package:flutter/cupertino.dart';
import 'package:otp_text_field_v2/otp_field_v2.dart';

class OtpTxtField extends StatelessWidget {
  final OtpFieldControllerV2 otpController;
  final bool visble;
  final Function(String?) otpComplete;

  const OtpTxtField({
    super.key,
    required this.otpController,
    required this.visble,
    required this.otpComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visble,
      child: OTPTextFieldV2(
        controller: otpController,
        length: 4,
        width: MediaQuery.of(context).size.width,
        textFieldAlignment: MainAxisAlignment.spaceAround,
        fieldWidth: 45,
        fieldStyle: FieldStyle.box,
        outlineBorderRadius: 15,
        style: const TextStyle(fontSize: 17),

        // ✅ Corrected callback name
        onCompleted: (pin) {
          otpComplete(pin); // ✅ Call the function passed from parent
          print("Completed: $pin");
        },
      ),
    );
  }
}
