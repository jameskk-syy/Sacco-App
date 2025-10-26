import 'package:xml/xml.dart';
class SavingRepaymentResponse {
  final String statusCode;
  final String message;


  factory SavingRepaymentResponse.fromXml(XmlDocument document) {
    final responseNode = document.findAllElements('vmt:PaybackLoanSavingResult').first;

    // ignore: deprecated_member_use
    final statusCode = responseNode.findElements('c4:BankResponseCode').first.text;
    // ignore: deprecated_member_use
    final message = responseNode.findElements('c4:AdditionalInformation').first.text;

    return SavingRepaymentResponse(
      statusCode: statusCode,
      message:message
    );
  }

  SavingRepaymentResponse({required this.statusCode, required this.message});

}

