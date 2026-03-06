import 'package:flutter/material.dart';
import 'PatientScheduleAppointmentPage.dart';
import 'PatientCareTeam.dart';
import 'PatientFindLocation.dart';
import 'PatientPersonalInfo.dart';
import 'PatientSecurity.dart';
import 'PatientPersonalize.dart';
import 'PatientSharingHub.dart';
import "PatientShareEverywhere.dart";
import 'PatientLinkAccounts.dart';
import 'PatientInsuranceSummary.dart';
import 'PatientCoverageDetails.dart';
import 'PatientInsuranceReferral.dart';
import 'PatientBillingEstimates.dart';
import 'PatientBilling.dart';
import 'PatientCovid.dart';
import 'PatientFinancialAssistance.dart';
import 'PatientMessages.dart';
import 'PatientToDo.dart';
import 'PatientProviderList.dart';
import 'PatientAskQuestion.dart';
import 'PatientLetters.dart';
import 'PatientReferral.dart';
import 'RegisterPatientPage.dart';
import 'ShowAppointments.dart';
import 'StaffQuestions.dart';
import 'StaffReferrals.dart';


class BeginStaffPage extends StatelessWidget {
  void _showMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SingleChildScrollView(
          child: Column(
            children: [
              // Define sections and their options here, including image URLs
              _buildMenuSection(context, 'Patient Management', [
                {'text': 'Register Patient Account', 'imageUrl': 'https://static.thenounproject.com/png/6478-200.png', 'page': RegisterPatientPage(pageTitle: 'Register Patient Account')},
                {'text': 'Upcoming Appointments', 'imageUrl': 'https://cdn.vectorstock.com/i/preview-1x/02/83/calendar-or-appointment-line-icon-vector-43290283.jpg', 'page': ShowAppointments(pageTitle: 'Upcoming Appointments')},
                {'text': 'Pending Referrals', 'imageUrl': 'https://www.shutterstock.com/shutterstock/photos/2130996611/display_1500/stock-vector-patent-pending-vector-icon-wirth-tick-mark-line-art-black-in-color-2130996611.jpg', 'page': StaffReferrals(pageTitle: 'Pending Referrals')},
                {'text': 'Patient Questions', 'imageUrl': 'https://www.qminder.com/resources/img/blog/ask-customer-feedback.png', 'page': StaffQuestions(pageTitle: 'Patient Questions')},
              ]),
              // Add more sections with their respective options as needed
              _buildMenuSection(context, 'Communication', [
                {'text': 'Messages', 'imageUrl': 'https://cdn0.iconfinder.com/data/icons/most-usable-logos/120/Email-512.png', 'page': PatientMessages(pageTitle: 'Messages')},
                // {'text': 'Ask a Question', 'imageUrl': 'https://i.pngimg.me/thumb/f/720/m2i8b1K9H7i8Z5d3.jpg', 'page': PatientAskQuestion(pageTitle: 'Ask a Question')},
                {'text': 'Letters/Procedure Instructions', 'imageUrl': 'https://cdn.vectorstock.com/i/preview-1x/90/55/instruction-icon-vector-44549055.jpg', 'page': PatientLetters(pageTitle: 'Letters/Procedure Instructions')},
                // {'text': 'Request a Referral', 'imageUrl': 'https://static.thenounproject.com/png/3439875-200.png', 'page': PatientReferral(pageTitle: 'Request a Referral')},
              ]),
              // My Record Section
              _buildMenuSection(context, 'My Record', [
                {'text': 'Covid-19', 'imageUrl': 'https://www.deltacountyco.gov/ImageRepository/Document?documentId=14989', 'page': PatientCovid(pageTitle: 'Covid-19')},
                {'text': 'To Do', 'imageUrl': 'https://cdn1.vectorstock.com/i/1000x1000/97/25/to-do-list-or-checklist-icon-can-be-used-as-logo-vector-8849725.jpg', 'page': PatientToDo(pageTitle: 'To Do')},
                // Add more options as needed
              ]),
              // My Billing Section
              _buildMenuSection(context, 'Billing', [
                {'text': 'Billing Summary', 'imageUrl': 'https://static.vecteezy.com/system/resources/previews/010/577/272/original/invoice-icon-logo-illustration-bill-payment-symbol-template-for-graphic-and-web-design-collection-free-vector.jpg', 'page': PatientBilling(pageTitle: 'Billing Summary')},
                {'text': 'Financial Assistance', 'imageUrl': 'https://acme.invoicehome.com/assets/splash/estimate_icon-a321fe0d15414f5130d0cbeeb7dd6114b40af2f66621e21e24390a2c2bb6772a.png', 'page': PatientFinancialAssistance(pageTitle: 'Donation')},
                {'text': 'Estimates', 'imageUrl': 'https://cdn1.iconfinder.com/data/icons/finance-368/103/Business_Services-512.png', 'page': PatientBillingEstimates(pageTitle: 'Billing Estimate')},
                // Add more options as needed
              ]),
              // My Insurance Section
              _buildMenuSection(context, 'Insurance', [
                {'text': 'Insurance Summary', 'imageUrl': 'https://previews.123rf.com/images/mantinov/mantinov1808/mantinov180800075/106917297-health-insurance-icon-logo-vector-graphic-design-hands-and-red-cross.jpg', 'page': PatientInsuranceSummary(pageTitle: 'Insurance Summary')},
                {'text': 'Coverage Details', 'imageUrl': 'https://www.korvia.com/wp-content/uploads/2015/03/image-header-guides-benefits-medinsure.jpg', 'page': PatientCoverageDetails(pageTitle: 'Coverage Details')},
                {'text': 'Referrals', 'imageUrl': 'https://as2.ftcdn.net/v2/jpg/02/78/10/21/1000_F_278102165_Qi3jlSRCrce8m0D3IsqQXHbk1y0az0VG.jpg', 'page': PatientInsuranceReferral(pageTitle: 'Insurance Referrals')},
                // Add more options as needed
              ]),
              // My Sharing Section
              _buildMenuSection(context, 'Sharing', [
                {'text': 'Sharing Hub', 'imageUrl': 'https://static.vecteezy.com/system/resources/previews/029/156/321/non_2x/networking-icon-sharing-global-business-network-logo-structure-element-hub-businessman-team-connection-teamwork-share-interaction-solid-style-illustration-design-on-white-background-eps-10-vector.jpg', 'page': PatientSharingHubPage(pageTitle: 'Patient Sharing Hub')},
                {'text': 'Share Everywhere', 'imageUrl': 'https://static-00.iconduck.com/assets.00/share-icon-1024x955-481hdzwc.png', 'page': PatientShareEverywhere(pageTitle: 'Patient Share Everywhere',)},
                {'text': 'Link my Accounts', 'imageUrl': 'https://t3.ftcdn.net/jpg/03/32/17/60/360_F_332176014_d8gjmNycNpwqK7H5MxObvJf2MsRIKzKo.jpg', 'page': PatientLinkAccounts(pageTitle: "Link my Accounts",)},
                // Add more options as needed
              ]),
              // My Account Settings Section
              _buildMenuSection(context, 'Account Settings', [
                {'text': 'Personal Information', 'imageUrl': 'https://icons.iconarchive.com/icons/custom-icon-design/pretty-office-2/256/personal-information-icon.png', 'page': PatientPersonalInfo(pageTitle: 'Patient Personal Info')},
                {'text': 'Security Settings', 'imageUrl': 'https://cdn-icons-png.flaticon.com/512/159/159447.png', 'page': PatientSecurity(pageTitle: 'Patient Security Settings')},
                {'text': 'Personalize', 'imageUrl': 'https://icons.veryicon.com/png/o/object/material-design-icons/settings-88.png', 'page': PatientPersonalize(pageTitle: 'Patient Personalize Page')},
                // Add more options as needed
              ]),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuSection(BuildContext context, String title, List<Map<String, dynamic>> options) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(title, style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold, color: Colors.blue)),
          ),
          ...options.map((option) => ListTile(
            leading: Image.network(option['imageUrl']!, width: 40, height: 40, errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.error); // Fallback icon in case of an error loading the image
            }),
            title: Text(option['text']!),
            onTap: () {
              // Navigate to the specific page for each option
              Navigator.push(context, MaterialPageRoute(builder: (context) => option['page']));
            },
          )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Patient Home'),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.menu),
            onPressed: () => _showMenu(context),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage("https://i.pinimg.com/736x/20/e9/16/20e9161545733d0568855b940961994a.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Text(
            'Welcome to your portal!',
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              backgroundColor: Colors.black.withOpacity(0.5),
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(home: BeginStaffPage()));
}