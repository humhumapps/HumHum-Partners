import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_partner/models/api/app_settings.dart';
import 'package:intl/intl.dart';

class AppColors {
  static const primary = Colors.black;
  static const accent = Color(0xFFFFF930);
  static const textColor = Colors.white;
  static const backgroundColor = Colors.black;
  static const greyBackground = Color(0xFF373C40);
  static const darkGreyBackground = Color(0xFF0C0E0F);
  static const statusBarColor = Color(0xFF4D4A47);
  static const appBarColor = Color(0xFF1F2124);
  static const greyTextColor = Color(0xFF676060);
  static const chatBubbleColor = Color(0xFF202020);
  static const chatBubbleBorderColor = Color(0x42C9C909);
}

class Fonts {
  static const poppins = "Poppins";
  static const balooBhaijaan2 = "BalooBhaijaan2";

  static const humhumUser = 'HumHumPartner';

  static const IconData wallet = IconData(0xe801, fontFamily: humhumUser);
  static const IconData twitter = IconData(0xf099, fontFamily: humhumUser);
  static const IconData instagram = IconData(0xf16d, fontFamily: humhumUser);
  static const IconData snapchat = IconData(0xf2ac, fontFamily: humhumUser);
  static const IconData facebook = IconData(0xf39e, fontFamily: humhumUser);
}

class Data {
  static String language = Const.arabic;
  static String fontFamily = Fonts.poppins;

  static AppSettings? appSettings;
  static String sessionToken = "";
  static LatLng? userLocation;

  static final dateFormatter = DateFormat("d-M-yyyy", "en_US");
  static final dateTimeFormatter = DateFormat("d-M-yyyy H:mm:ss zzz", "en_US");
  static final dateTimeWithoutTimeZoneFormatter =
      DateFormat("d-M-yyyy H:mm:ss", "en_US");
  static final displayDateTimeFormatter =
      DateFormat("d-M-yyyy hh:mm a", "en_US");
  static final timeFormatter = DateFormat("hh:mm a", Data.language);
}

class Const {
/*  static const String domain = "humhum.app";
  static const String serverUrl = "https://humhum.app/%s/%s/%s";
  static const String supportChatHubUrl =
      "https://humhum.app/Hub/PartnersEmployeesSupportChat";
  static const httpTimeOut = 30;*/

  static const String domain = "192.168.100.178:5001";
  static const String serverUrl = "https://192.168.100.178:5001/%s/%s/%s";
  static const String supportChatHubUrl =
      "https://192.168.100.178:5001/Hub/PartnersEmployeesSupportChat";
  static const httpTimeOut = 300;

  static const appTelegramChannel = "https://t.me/Hum_service";
  static const arabic = "ar";
  static const english = "en";

  static const appMethodChannel =
      MethodChannel("com.humhum.partner/method_channel");

  static String googleApiKey = Platform.isAndroid
      ? "AIzaSyCRrLxWI9Uo1nlOCmX7b68n46fpREb6LaM"
      : "AIzaSyAvPj7DQtMBjAu0qTdQcr-43uLTkyC2YD8";
  static String googleDirectionsAndGeocodingApiKey =
      "AIzaSyAxtit7_Yk7x2Tk3pATbPN3Qfq-Rs2yhwI";
}

class Areas {
  static const String partners = "Partners";
}

class Controllers {
  static const String account = "Account";
  static const String general = "General";
  static const String stores = "Stores";
  static const String orders = "Orders";
  static const String transactions = "Transactions";
  static const String technicalSupport = "TechnicalSupport";
  static const String profile = "Profile";
  static const String notifications = "Notifications";
}

class ApiActions {
  static const String getEmployee = "GetEmployee";
  static const String logIn = "LogIn";
  static const String resendVerificationSms = "ResendVerificationSms";
  static const String verify = "Verify";
  static const String forgotPassword = "ForgotPassword";
  static const String forgotPasswordVerification = "ForgotPasswordVerification";
  static const String changeMobileNumber = "ChangeMobileNumber";
  static const String verifyNewMobileNumber = "VerifyNewMobileNumber";
  static const String changePassword = "ChangePassword";
  static const String signUp = "SignUp";
  static const String updateProfile = "UpdateProfile";
  static const String getSettings = "GetSettings";
  static const String getBranches = "GetBranches";
  static const String updateBranchesAvailability = "UpdateBranchesAvailability";
  static const String getBranchesProducts = "GetBranchesProducts";
  static const String saveBranchProducts = "SaveBranchProducts";
  static const String getOngoingOrders = "GetOngoingOrders";
  static const String getPreviousOrder = "GetPreviousOrder";
  static const String getOrderDetails = "GetOrderDetails";
  static const String finishOrder = "FinishOrder";
  static const String sendSupportChatImageMessage =
      "SendSupportChatImageMessage";
  static const String getTransactions = "GetTransactions";
  static const String changeLanguage = "ChangeLanguage";
  static const String changeSettings = "ChangeSettings";
  static const String signOut = "SignOut";
}

class Codes {
  static const int success = 1;
  static const int connectionFailed = -1;
  static const int invalidFile = -2;
  static const int exceededMaxSize = -3;
  static const int incorrectParameters = -4;
  static const int accountDoesNotExist = -5;
  static const int incorrectCredentials = -6;
  static const int outdatedAppVersion = -7;
  static const int accountIsBlocked = -8;
  static const int accountIsPending = -9;
  static const int invalidMobileNumber = -11;
  static const int duplicateAccount = -12;
  static const int exceededSmsLimit = -13;
  static const int incorrectVerificationCode = -14;
  static const int unVerifiedMobileNumber = -15;
  static const int incompleteCaptainDocuments = -16;
  static const int uploadError = -17;
  static const int storeNotFound = -18;
  static const int couponNotFound = -19;
  static const int clientUsedCoupon = -20;
  static const int couponExceededUsageLimit = -21;
  static const int couponForNewClients = -22;
  static const int couponUsedBeforeBeginningDate = -23;
  static const int expiredCoupon = -24;
  static const int unTargetedStoreByCoupon = -25;
  static const int alreadyUsedCouponForOrder = -26;
  static const int orderNotFound = -27;
  static const int otherClientOrder = -28;
  static const int invalidOrderStatus = -29;
  static const int otherCaptainOrder = -30;
  static const int ongoingOrder = -31;
  static const int alreadyPaidForOrder = -32;
  static const int insufficientWalletCredit = -33;
  static const int alreadyUsedWalletCredit = -34;
  static const int notAuthorizedEmployee = -35;
  static const int otherEmployeeOrder = -36;
  static const int positiveWalletCredit = -37;
  static const int paymentNotFound = -38;
  static const int walletIsUsedInActiveOrder = -39;
  static const int supportTicketNotFound = -40;
  static const int openSupportTicket = -41;
  static const int alreadyClosedSupportTicket = -42;
  static const int cartProductNotFound = -43;
  static const int cartIsEmpty = -44;
  static const int noNearbyBranchWasFound = -45;
  static const int walletAmountExceededDeliveryPrice = -46;
  static const int unsupportedLanguage = -47;
  static const int freezedCaptainAccount = -48;
  static const int captainReachedWalletLimit = -49;
  static const int locationOutsideServiceZone = -50;
  static const int offerWasAppliedOnOrder = -51;
  static const int clientNotFound = -52;
  static const int couponMustUsedWithCartOrder = -53;
  static const int cartIsLessThanCouponPurchaseAmount = -54;
  static const int minimumOrderAmount = -55;
  static const int didNotPayOrder = -56;
  static const int contactSupportToCancelOrder = -57;
  static const int unavailableCartProduct = -58;
  static const int accountDeletionNotAvailable = -59;
  static const int accountDeletionReasonNotFound = -60;
  static const int accountHasDues = -61;
  static const int accountHasWalletCredit = -62;
  static const int supportTicketCategoryNotFound = -63;
  static const int supportTicketSubcategoryNotFound = -64;
  static const int orderCancellationReasonNotFound = -65;
  static const int inactiveCoupon = -66;
  static const int inactiveOffer = -67;
  static const int branchNotFound = -68;

  static const int unknownError = -1000;
}

class Parameters {
  static const image = "image";
  static const search = "search";

  static const model = "Model";
  static const languageHeader = "X-App-Language";
  static const uidHeader = "X-Uid";
  static const profilePhoto = "ProfilePhoto";
  static const sessionToken = "SessionToken";
  static const page = "page";
  static const orderId = "orderId";
  static const language = "Language";
  static const enableNotifications = "EnableNotifications";
  static const token = "Token";

  static const branchId = "BranchId";
  static const branchProducts = "BranchProducts";
}

class Routes {
  static const splashScreen = "splash_screen";
  static const loginScreen = "login_screen";
  static const forgotPasswordScreen = "forgot_password_screen";
  static const forgotPasswordVerificationScreen =
      "forgot_password_verification_screen";
  static const changeMobileNumberScreen = "change_mobile_number_screen";
  static const changePasswordScreen = "change_password_screen";
  static const smsVerificationScreen = "sms_verification_screen";
  static const termsAndConditionsScreen = "terms_and_conditions_page";
  static const privacyPolicyScreen = "privacy_policy_screen";
  static const mainScreen = "main_screen";
  static const productsScreen = "products_screen";
  static const profileScreen = "profile_screen";
  static const technicalSupportScreen = "technical_support_screen";
  static const settingsScreen = "settings_screen";
  static const notificationsScreen = "notifications_screen";
  static const orderDetailsScreen = "order_details_screen";
  static const chatScreen = "chat_screen";
  static const displayImageScreen = "display_image_screen";
  static const pickLocationScreen = "pick_location_screen";
}

class Notifications {
  static const notifyAllEvent = "notify_all_event";
  static const notifyAllCaptainsEvent = "notify_all_captains_event";
  static const notifyAllClientsEvent = "notify_all_clients_event";
  static const notifyCaptainsEvent = "notify_captains_event";
  static const notifyClientsEvent = "notify_clients_event";

  static const captainAcceptedOrderEvent = "captain_accepted_order_event";
  static const captainPickedUpOrderEvent = "captain_picked_up_order_event";
  static const captainIssuedInvoiceEvent = "captain_issued_invoice_event";
  static const captainFinishedOrderEvent = "captain_finished_order_event";
  static const captainCancelledOrderEvent = "captain_cancelled_order_event";
  static const clientCancelledOrderEvent = "client_cancelled_order_event";
  static const employeeNewSupportChatMessageEvent =
      "employee_new_support_chat_message_event";
}
