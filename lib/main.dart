import 'package:cashconnect_fanancial_suite/Bank/addNewCard.dart';
import 'package:cashconnect_fanancial_suite/Bank/bankPaymentMethod.dart';
import 'package:cashconnect_fanancial_suite/Bank/linkBank.dart';
import 'package:cashconnect_fanancial_suite/Bank/linkPaymentAccount.dart';
import 'package:cashconnect_fanancial_suite/Bank/linkRoutingNumber.dart';
import 'package:cashconnect_fanancial_suite/Bank/transferFund.dart';
import 'package:cashconnect_fanancial_suite/Bussines%20ads%20hub/bussinesAds_page.dart';
import 'package:cashconnect_fanancial_suite/Expense%20Analytics/Expense_analytics_page.dart';
import 'package:cashconnect_fanancial_suite/Expense%20Analytics/analyticsDetailsPage.dart';
import 'package:cashconnect_fanancial_suite/Expense%20Analytics/transactionHistory.dart';
import 'package:cashconnect_fanancial_suite/Messaging%20and%20support/messaging_page.dart';
import 'package:cashconnect_fanancial_suite/Pay/addCard.dart';
import 'package:cashconnect_fanancial_suite/Pay/tapTopay.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/assignPayoutOrderUserDetails.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/assignPayoutorder.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/customSusu_Schedule.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/inviteMembers.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/manageMembers.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/shareLink.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/susuContribution_page.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/susuHub_homepage.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/susuRotation_page.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/susuTransfer.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/tagetPayout.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/ConfirmMultiplepayment.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/RequestScanningPage.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/add_BatchTransfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/add_members.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/cashpay_request_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/confirm_transfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/customSchedulepayment.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/editUserProfile_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/multiple_transfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/scheduleTransfer_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/search_members.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/sucessful_transfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/transfer_Page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/transfer_limit.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/historyPage.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/notificationPage.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/userProfilePage.dart';
import 'package:cashconnect_fanancial_suite/loans%20and%20credit/loan_and_credit.dart';
import 'package:cashconnect_fanancial_suite/login%20and%20signup%20page/bankdetails.dart';
import 'package:cashconnect_fanancial_suite/login%20and%20signup%20page/bankpage.dart';
import 'package:cashconnect_fanancial_suite/login%20and%20signup%20page/verificationPage.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/confirmGoal.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/deposit_fund.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/processingDeposit.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/saving_vault.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/updateGoal.dart';
import 'package:cashconnect_fanancial_suite/splashscreen%20page/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:cashconnect_fanancial_suite/login and signup page/login_page.dart';
import 'package:cashconnect_fanancial_suite/login and signup page/signup_page.dart';
import 'package:cashconnect_fanancial_suite/cashpay Dashboard/cashpay_dashboard.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/cashpayTransferdashboard.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/receiverTransfer_Page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/transferKeyboard_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/receiverTransfer_Page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/scaning_page.dart';
//import 'package:cashconnect_fanancial_suite/TransferPage/multiple_transfer.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/create_susuAccount.dart';
//import 'package:cashconnect_fanancial_suite/TransferPage/sucessful_transfer.dart';
//import 'package:cashconnect_fanancial_suite/TransferPage/confirm_transfer.dart;
import 'package:cashconnect_fanancial_suite/TransferPage/complete_multipleTransfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/confirm_multipleTransfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/splitpayment_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/scheduleAutopay_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/multiple_splitpayment.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/customMultiple_payment.dart';










void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const  Verificationpage(),
    );
  }
}
