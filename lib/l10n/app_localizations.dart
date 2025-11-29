import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @abandonedCarts.
  ///
  /// In en, this message translates to:
  /// **'Abandoned Carts'**
  String get abandonedCarts;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @addBrand.
  ///
  /// In en, this message translates to:
  /// **'Add Brand'**
  String get addBrand;

  /// No description provided for @addBrands.
  ///
  /// In en, this message translates to:
  /// **'Add Brands'**
  String get addBrands;

  /// No description provided for @addFilter.
  ///
  /// In en, this message translates to:
  /// **'Add filter'**
  String get addFilter;

  /// No description provided for @addFilterValue.
  ///
  /// In en, this message translates to:
  /// **'Add filter value'**
  String get addFilterValue;

  /// No description provided for @addACustomFilterToYourProducts.
  ///
  /// In en, this message translates to:
  /// **'Add a custom filter to your products to ease the product-finding process.'**
  String get addACustomFilterToYourProducts;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get addCategory;

  /// No description provided for @addMoreFilterValues.
  ///
  /// In en, this message translates to:
  /// **'+Add more filter values'**
  String get addMoreFilterValues;

  /// No description provided for @addProductBrand.
  ///
  /// In en, this message translates to:
  /// **'Add product brand'**
  String get addProductBrand;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @addCustomCommissionPrice.
  ///
  /// In en, this message translates to:
  /// **'+Add Custom Commission Price for Specific products'**
  String get addCustomCommissionPrice;

  /// No description provided for @addCustomCommission.
  ///
  /// In en, this message translates to:
  /// **'+Add Custom Commission'**
  String get addCustomCommission;

  /// No description provided for @addFilters.
  ///
  /// In en, this message translates to:
  /// **'Add Filters'**
  String get addFilters;

  /// No description provided for @additionalDiscount.
  ///
  /// In en, this message translates to:
  /// **'Additional Discount'**
  String get additionalDiscount;

  /// No description provided for @addNewSection.
  ///
  /// In en, this message translates to:
  /// **'Add New Section'**
  String get addNewSection;

  /// No description provided for @addMoreProducts.
  ///
  /// In en, this message translates to:
  /// **'Add more products'**
  String get addMoreProducts;

  /// No description provided for @app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// No description provided for @applyCoupon.
  ///
  /// In en, this message translates to:
  /// **'Apply Coupon'**
  String get applyCoupon;

  /// No description provided for @addMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Add marketplace'**
  String get addMarketplace;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProduct;

  /// No description provided for @addNewItem.
  ///
  /// In en, this message translates to:
  /// **'Add new Item'**
  String get addNewItem;

  /// No description provided for @addSection.
  ///
  /// In en, this message translates to:
  /// **'Add Section'**
  String get addSection;

  /// No description provided for @addBillingAddress.
  ///
  /// In en, this message translates to:
  /// **'Add billing address'**
  String get addBillingAddress;

  /// No description provided for @areYouSureYouWantToDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}?'**
  String areYouSureYouWantToDelete(String name);

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @acceptCashPayments.
  ///
  /// In en, this message translates to:
  /// **'Accept cash payments upon delivery.'**
  String get acceptCashPayments;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get accountNumber;

  /// No description provided for @accountHolderName.
  ///
  /// In en, this message translates to:
  /// **'Account Holder name'**
  String get accountHolderName;

  /// No description provided for @activateAllTheAvailableMarketplaces.
  ///
  /// In en, this message translates to:
  /// **'Activate all the available marketplaces in your multivendor store'**
  String get activateAllTheAvailableMarketplaces;

  /// No description provided for @addDiscountPrice.
  ///
  /// In en, this message translates to:
  /// **'Add Discount Price'**
  String get addDiscountPrice;

  /// No description provided for @addYourFirstProduct.
  ///
  /// In en, this message translates to:
  /// **'Add your first product'**
  String get addYourFirstProduct;

  /// No description provided for @addFirstProductWithPrice.
  ///
  /// In en, this message translates to:
  /// **'Add first product with price. Photos and It\'s description that you want to sell'**
  String get addFirstProductWithPrice;

  /// No description provided for @addStoreInformation.
  ///
  /// In en, this message translates to:
  /// **'Add store information, including store name and store type'**
  String get addStoreInformation;

  /// No description provided for @addDeliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'Add Delivery location'**
  String get addDeliveryLocation;

  /// No description provided for @addNewProduct.
  ///
  /// In en, this message translates to:
  /// **'Add new product'**
  String get addNewProduct;

  /// No description provided for @addNewCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add new customer'**
  String get addNewCustomer;

  /// No description provided for @addNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Add new address'**
  String get addNewAddress;

  /// No description provided for @addMore.
  ///
  /// In en, this message translates to:
  /// **'Add More'**
  String get addMore;

  /// No description provided for @addHeight.
  ///
  /// In en, this message translates to:
  /// **'Add Height'**
  String get addHeight;

  /// No description provided for @addWidth.
  ///
  /// In en, this message translates to:
  /// **'Add Width'**
  String get addWidth;

  /// No description provided for @allBranch.
  ///
  /// In en, this message translates to:
  /// **'All Branch'**
  String get allBranch;

  /// No description provided for @allProductPricesAre.
  ///
  /// In en, this message translates to:
  /// **'All product prices are'**
  String get allProductPricesAre;

  /// No description provided for @addItems.
  ///
  /// In en, this message translates to:
  /// **'Add Items'**
  String get addItems;

  /// No description provided for @addSubVariation.
  ///
  /// In en, this message translates to:
  /// **'Add Sub Variation'**
  String get addSubVariation;

  /// No description provided for @annually.
  ///
  /// In en, this message translates to:
  /// **'Annually'**
  String get annually;

  /// No description provided for @apartmentSuiteEtc.
  ///
  /// In en, this message translates to:
  /// **'Apartment, suite, etc.'**
  String get apartmentSuiteEtc;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available balance: {balance}'**
  String availableBalance(num balance);

  /// No description provided for @subVariation.
  ///
  /// In en, this message translates to:
  /// **'Sub Variation'**
  String get subVariation;

  /// No description provided for @alreadyHaveAnAccounts.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAccounts;

  /// No description provided for @brands.
  ///
  /// In en, this message translates to:
  /// **'Brands'**
  String get brands;

  /// No description provided for @brandDeletedSucessfully.
  ///
  /// In en, this message translates to:
  /// **'Brand deleted sucessfully'**
  String get brandDeletedSucessfully;

  /// No description provided for @brandName.
  ///
  /// In en, this message translates to:
  /// **'Brand name'**
  String get brandName;

  /// No description provided for @brandType.
  ///
  /// In en, this message translates to:
  /// **'Brand Type'**
  String get brandType;

  /// No description provided for @brandingSimplicity.
  ///
  /// In en, this message translates to:
  /// **'Branding Simplicity: Upload Your Favicon Here'**
  String get brandingSimplicity;

  /// No description provided for @businessName.
  ///
  /// In en, this message translates to:
  /// **'Business  name'**
  String get businessName;

  /// No description provided for @businessLocation.
  ///
  /// In en, this message translates to:
  /// **'Business  Location'**
  String get businessLocation;

  /// No description provided for @afterEditingTheItems.
  ///
  /// In en, this message translates to:
  /// **'After editing the items, select the exported Excel sheet'**
  String get afterEditingTheItems;

  /// No description provided for @businessType.
  ///
  /// In en, this message translates to:
  /// **'Business  Type'**
  String get businessType;

  /// No description provided for @businessDetails.
  ///
  /// In en, this message translates to:
  /// **'Business Details'**
  String get businessDetails;

  /// No description provided for @basicInformation.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basicInformation;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get branch;

  /// No description provided for @buyOrConnectADomain.
  ///
  /// In en, this message translates to:
  /// **'Buy or connect a domain'**
  String get buyOrConnectADomain;

  /// No description provided for @buyNewDomain.
  ///
  /// In en, this message translates to:
  /// **'Buy new domain'**
  String get buyNewDomain;

  /// No description provided for @categoriesType.
  ///
  /// In en, this message translates to:
  /// **'Categories Type'**
  String get categoriesType;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @categoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Category Description'**
  String get categoryDescription;

  /// No description provided for @colorsAFonts.
  ///
  /// In en, this message translates to:
  /// **'Colors & Fonts'**
  String get colorsAFonts;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'COMING SOON'**
  String get comingSoon;

  /// No description provided for @completeKYC.
  ///
  /// In en, this message translates to:
  /// **'Complete KYC'**
  String get completeKYC;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @barCode.
  ///
  /// In en, this message translates to:
  /// **'Bar Code'**
  String get barCode;

  /// No description provided for @brandDescription.
  ///
  /// In en, this message translates to:
  /// **'Brand description'**
  String get brandDescription;

  /// No description provided for @branchName.
  ///
  /// In en, this message translates to:
  /// **'Branch Name'**
  String get branchName;

  /// No description provided for @bankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get bankTransfer;

  /// No description provided for @bulkUpdate.
  ///
  /// In en, this message translates to:
  /// **'Bulk Update'**
  String get bulkUpdate;

  /// No description provided for @billingAddress.
  ///
  /// In en, this message translates to:
  /// **'Billing address'**
  String get billingAddress;

  /// No description provided for @buyDomain.
  ///
  /// In en, this message translates to:
  /// **'Buy domain'**
  String get buyDomain;

  /// No description provided for @checkYourSpam.
  ///
  /// In en, this message translates to:
  /// **'check your spam'**
  String get checkYourSpam;

  /// No description provided for @configure.
  ///
  /// In en, this message translates to:
  /// **'Configure'**
  String get configure;

  /// No description provided for @commissionFeeForAllProducts.
  ///
  /// In en, this message translates to:
  /// **'Commission Fee for All Products (%)'**
  String get commissionFeeForAllProducts;

  /// No description provided for @commissionFee.
  ///
  /// In en, this message translates to:
  /// **'Commission fee (%)'**
  String get commissionFee;

  /// No description provided for @customize.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get customize;

  /// No description provided for @customCommissionPrice.
  ///
  /// In en, this message translates to:
  /// **'Custom Commission Price(%)'**
  String get customCommissionPrice;

  /// No description provided for @customCommission.
  ///
  /// In en, this message translates to:
  /// **'Custom Commission Price'**
  String get customCommission;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @customers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customers;

  /// No description provided for @customerNote.
  ///
  /// In en, this message translates to:
  /// **'Customer note'**
  String get customerNote;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @continueto.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueto;

  /// No description provided for @createFilterGroup.
  ///
  /// In en, this message translates to:
  /// **'Create Filter Group'**
  String get createFilterGroup;

  /// No description provided for @createProductVariations.
  ///
  /// In en, this message translates to:
  /// **'Create product variations effortlessly: sizes, colors, features & more'**
  String get createProductVariations;

  /// No description provided for @createFiltersThatWillHelp.
  ///
  /// In en, this message translates to:
  /// **'Create filters that will help you sort the vendors'**
  String get createFiltersThatWillHelp;

  /// No description provided for @chooseTheOption.
  ///
  /// In en, this message translates to:
  /// **'Choose the option from which you would like to receive your payment'**
  String get chooseTheOption;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get currentPlan;

  /// No description provided for @variationName.
  ///
  /// In en, this message translates to:
  /// **'Variation Name'**
  String get variationName;

  /// No description provided for @clickToAddMedia.
  ///
  /// In en, this message translates to:
  /// **'Click to add media'**
  String get clickToAddMedia;

  /// No description provided for @createProduct.
  ///
  /// In en, this message translates to:
  /// **'Create Product'**
  String get createProduct;

  /// No description provided for @createCustomer.
  ///
  /// In en, this message translates to:
  /// **'Create Customer'**
  String get createCustomer;

  /// No description provided for @chooseYourPreferred.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred selling method seamlessly-whether by unit for quantities or by weight for flexible selling options.'**
  String get chooseYourPreferred;

  /// No description provided for @customerName.
  ///
  /// In en, this message translates to:
  /// **'Customer Name'**
  String get customerName;

  /// No description provided for @columnCount.
  ///
  /// In en, this message translates to:
  /// **'Column {columnCount}'**
  String columnCount(int columnCount);

  /// No description provided for @columnHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Column Header Title'**
  String get columnHeaderTitle;

  /// No description provided for @customizeYourComfort.
  ///
  /// In en, this message translates to:
  /// **'Customize Your Comfort: Banner Exclusive Configurations'**
  String get customizeYourComfort;

  /// No description provided for @customizeYourInvoiceInformation.
  ///
  /// In en, this message translates to:
  /// **'Customize your invoice information'**
  String get customizeYourInvoiceInformation;

  /// No description provided for @createYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account and start using Ordrio'**
  String get createYourAccount;

  /// No description provided for @customerDetails.
  ///
  /// In en, this message translates to:
  /// **'Customer  Details'**
  String get customerDetails;

  /// No description provided for @couponDiscount.
  ///
  /// In en, this message translates to:
  /// **'Coupon Discount'**
  String get couponDiscount;

  /// No description provided for @customizeYourStore.
  ///
  /// In en, this message translates to:
  /// **'Customize Your Store'**
  String get customizeYourStore;

  /// No description provided for @contactDetails.
  ///
  /// In en, this message translates to:
  /// **'Contact details'**
  String get contactDetails;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @configurePickupAddress.
  ///
  /// In en, this message translates to:
  /// **'Configure pickup address, delivery type, and delivery charge'**
  String get configurePickupAddress;

  /// No description provided for @cashOnDelivery.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery'**
  String get cashOnDelivery;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPassword;

  /// No description provided for @clickBelowtToLogIn.
  ///
  /// In en, this message translates to:
  /// **'click below to log in'**
  String get clickBelowtToLogIn;

  /// No description provided for @currentStoreLink.
  ///
  /// In en, this message translates to:
  /// **'Current store link'**
  String get currentStoreLink;

  /// No description provided for @connectExistingDomain.
  ///
  /// In en, this message translates to:
  /// **'Connect existing domain'**
  String get connectExistingDomain;

  /// No description provided for @customizeYourStoreLink.
  ///
  /// In en, this message translates to:
  /// **'Customize your store link'**
  String get customizeYourStoreLink;

  /// No description provided for @checkAvailability.
  ///
  /// In en, this message translates to:
  /// **'Check availability'**
  String get checkAvailability;

  /// No description provided for @connectingYourDomain.
  ///
  /// In en, this message translates to:
  /// **'Connecting your domain'**
  String get connectingYourDomain;

  /// No description provided for @checkThatYouveEenteredTheRequiredValuesAndVerifyYourConnectionAgain.
  ///
  /// In en, this message translates to:
  /// **'Check that you\'ve entered the required values, and verify your connection again.'**
  String get checkThatYouveEenteredTheRequiredValuesAndVerifyYourConnectionAgain;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @companyNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Company name(optional)'**
  String get companyNameOptional;

  /// No description provided for @companyName.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get companyName;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @countryName.
  ///
  /// In en, this message translates to:
  /// **'Country name'**
  String get countryName;

  /// No description provided for @cityOptional.
  ///
  /// In en, this message translates to:
  /// **'City ( optional )'**
  String get cityOptional;

  /// No description provided for @cityName.
  ///
  /// In en, this message translates to:
  /// **'City name'**
  String get cityName;

  /// No description provided for @dashboardPluginsDtdc.
  ///
  /// In en, this message translates to:
  /// **'Dashboard > Plugins> DTDC'**
  String get dashboardPluginsDtdc;

  /// No description provided for @downloadYourCatalog.
  ///
  /// In en, this message translates to:
  /// **'Download your catalog in the Excel format'**
  String get downloadYourCatalog;

  /// No description provided for @didntGetThe.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t get the code?|Resend OTP'**
  String get didntGetThe;

  /// No description provided for @discountedPrice.
  ///
  /// In en, this message translates to:
  /// **'Discounted Price'**
  String get discountedPrice;

  /// No description provided for @dragAnddrop.
  ///
  /// In en, this message translates to:
  /// **'Drag & drop your files here'**
  String get dragAnddrop;

  /// No description provided for @didntGetTheInSec.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t get the code? Resend OTP in {sec} sec'**
  String didntGetTheInSec(Object sec);

  /// No description provided for @desktopUsers.
  ///
  /// In en, this message translates to:
  /// **'Desktop users'**
  String get desktopUsers;

  /// No description provided for @dontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAnAccount;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @dashboardPluginsFilters.
  ///
  /// In en, this message translates to:
  /// **'Dashboard > Plugins> Filters'**
  String get dashboardPluginsFilters;

  /// No description provided for @discountApplied.
  ///
  /// In en, this message translates to:
  /// **'Discount Applied'**
  String get discountApplied;

  /// No description provided for @deliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get deliveryAddress;

  /// No description provided for @deliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Delivery Fee'**
  String get deliveryFee;

  /// No description provided for @deliveryBlock.
  ///
  /// In en, this message translates to:
  /// **'Delivery Block'**
  String get deliveryBlock;

  /// No description provided for @deliveryInstructions.
  ///
  /// In en, this message translates to:
  /// **'Delivery instructions'**
  String get deliveryInstructions;

  /// No description provided for @deliveryTime.
  ///
  /// In en, this message translates to:
  /// **'Delivery time'**
  String get deliveryTime;

  /// No description provided for @deliverytype.
  ///
  /// In en, this message translates to:
  /// **'Delivery type'**
  String get deliverytype;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter Name'**
  String get enterName;

  /// No description provided for @deliveryCharge.
  ///
  /// In en, this message translates to:
  /// **'Delivery charge'**
  String get deliveryCharge;

  /// No description provided for @deliveryNote.
  ///
  /// In en, this message translates to:
  /// **'Delivery note'**
  String get deliveryNote;

  /// No description provided for @discountOnSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Discount on Subtotal'**
  String get discountOnSubtotal;

  /// No description provided for @dtdc.
  ///
  /// In en, this message translates to:
  /// **'DTDC'**
  String get dtdc;

  /// No description provided for @dunzoShipment.
  ///
  /// In en, this message translates to:
  /// **'Dunzo Shipment'**
  String get dunzoShipment;

  /// No description provided for @elevateYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Elevate Your Experience: Unravel the World of Renowned Brands'**
  String get elevateYourExperience;

  /// No description provided for @elevatingDigitalPresenceEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Elevating Digital Presence, Everywhere'**
  String get elevatingDigitalPresenceEverywhere;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @downloadSampleExcelTemplate.
  ///
  /// In en, this message translates to:
  /// **'Download sample excel template to add your items'**
  String get downloadSampleExcelTemplate;

  /// No description provided for @domainNameConnectionVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Domain name connection verification failed'**
  String get domainNameConnectionVerificationFailed;

  /// No description provided for @domainNameConnectionSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Domain name connection successful'**
  String get domainNameConnectionSuccessful;

  /// No description provided for @domainName.
  ///
  /// In en, this message translates to:
  /// **'Domain name'**
  String get domainName;

  /// No description provided for @dateAdded.
  ///
  /// In en, this message translates to:
  /// **'Date added'**
  String get dateAdded;

  /// No description provided for @enterDeliveryNote.
  ///
  /// In en, this message translates to:
  /// **'Enter Delivery note'**
  String get enterDeliveryNote;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailVerification.
  ///
  /// In en, this message translates to:
  /// **'Email Verification'**
  String get emailVerification;

  /// No description provided for @eCommerce.
  ///
  /// In en, this message translates to:
  /// **'E-commerce'**
  String get eCommerce;

  /// No description provided for @editBrand.
  ///
  /// In en, this message translates to:
  /// **'Edit Brand'**
  String get editBrand;

  /// No description provided for @editCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get editCategory;

  /// No description provided for @editCustomer.
  ///
  /// In en, this message translates to:
  /// **'Edit Customer'**
  String get editCustomer;

  /// No description provided for @editFilterValue.
  ///
  /// In en, this message translates to:
  /// **'Edit filter value'**
  String get editFilterValue;

  /// No description provided for @editGroupName.
  ///
  /// In en, this message translates to:
  /// **'Edit group name'**
  String get editGroupName;

  /// No description provided for @edited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get edited;

  /// No description provided for @editedOn.
  ///
  /// In en, this message translates to:
  /// **'Edited on'**
  String get editedOn;

  /// No description provided for @egChinese.
  ///
  /// In en, this message translates to:
  /// **'Eg.Chinese'**
  String get egChinese;

  /// No description provided for @elevatingDigitalPresence.
  ///
  /// In en, this message translates to:
  /// **'Elevating Digital Presence, Everywhere'**
  String get elevatingDigitalPresence;

  /// No description provided for @effortlesslyManageYourStock.
  ///
  /// In en, this message translates to:
  /// **'Effortlessly manage your stock with precision and control, ensuring optimal product availability'**
  String get effortlesslyManageYourStock;

  /// No description provided for @effortlesslyManageYourStockWithControl.
  ///
  /// In en, this message translates to:
  /// **'Effortlessly manage your stock with control,optimal product availability'**
  String get effortlesslyManageYourStockWithControl;

  /// No description provided for @enhancingThProductSearchAndFilter.
  ///
  /// In en, this message translates to:
  /// **'Enhancing the product search and filter capabilities for customers'**
  String get enhancingThProductSearchAndFilter;

  /// No description provided for @enterAdditionalDiscount.
  ///
  /// In en, this message translates to:
  /// **'Enter Additional Discount'**
  String get enterAdditionalDiscount;

  /// No description provided for @enterBrandDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter brand description'**
  String get enterBrandDescription;

  /// No description provided for @enterBrandName.
  ///
  /// In en, this message translates to:
  /// **'Enter brand name'**
  String get enterBrandName;

  /// No description provided for @enterIncrementValue.
  ///
  /// In en, this message translates to:
  /// **'Enter Increment Value'**
  String get enterIncrementValue;

  /// No description provided for @enterGSTNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter GST number'**
  String get enterGSTNumber;

  /// No description provided for @enterCommissionPercentage.
  ///
  /// In en, this message translates to:
  /// **'Enter commission percentage'**
  String get enterCommissionPercentage;

  /// No description provided for @enterCouponCode.
  ///
  /// In en, this message translates to:
  /// **'Enter coupon code'**
  String get enterCouponCode;

  /// No description provided for @exPackedItems.
  ///
  /// In en, this message translates to:
  /// **'Ex. Packed items ( Pieces, Box)'**
  String get exPackedItems;

  /// No description provided for @expressDelivery.
  ///
  /// In en, this message translates to:
  /// **'Express delivery'**
  String get expressDelivery;

  /// No description provided for @exVegetablesFruits.
  ///
  /// In en, this message translates to:
  /// **'Ex.Vegetables, Fruits that are sold in Weight (KG, ML etc)'**
  String get exVegetablesFruits;

  /// No description provided for @enterGroupName.
  ///
  /// In en, this message translates to:
  /// **'Enter group name'**
  String get enterGroupName;

  /// No description provided for @enterFilterValues.
  ///
  /// In en, this message translates to:
  /// **'Enter filter values'**
  String get enterFilterValues;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get enterYourEmail;

  /// No description provided for @enterBusinessDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter Business Details'**
  String get enterBusinessDetails;

  /// No description provided for @enterCustomerName.
  ///
  /// In en, this message translates to:
  /// **'Enter Customer Name'**
  String get enterCustomerName;

  /// No description provided for @enterBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Enter Business Name'**
  String get enterBusinessName;

  /// No description provided for @enterColumnHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Column Header Title'**
  String get enterColumnHeaderTitle;

  /// No description provided for @enterHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Header Title'**
  String get enterHeaderTitle;

  /// No description provided for @enterSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Sub Title'**
  String get enterSubTitle;

  /// No description provided for @enterCategoryName.
  ///
  /// In en, this message translates to:
  /// **'Enter Category Name'**
  String get enterCategoryName;

  /// No description provided for @enterUserName.
  ///
  /// In en, this message translates to:
  /// **'Enter user name'**
  String get enterUserName;

  /// No description provided for @footer.
  ///
  /// In en, this message translates to:
  /// **'Footer'**
  String get footer;

  /// No description provided for @enterNameAndHit.
  ///
  /// In en, this message translates to:
  /// **'Enter Name and Hit Enter On Keyboard'**
  String get enterNameAndHit;

  /// No description provided for @enterProductName.
  ///
  /// In en, this message translates to:
  /// **'Enter Product name'**
  String get enterProductName;

  /// No description provided for @enterLegalName.
  ///
  /// In en, this message translates to:
  /// **'Enter Legal Name'**
  String get enterLegalName;

  /// No description provided for @eg10000001.
  ///
  /// In en, this message translates to:
  /// **'Eg. 10000001'**
  String get eg10000001;

  /// No description provided for @enhanceProductVisibility.
  ///
  /// In en, this message translates to:
  /// **'Enhance product visibility and appeal with detailed descriptions, making your offerings more compelling'**
  String get enhanceProductVisibility;

  /// No description provided for @eg10.
  ///
  /// In en, this message translates to:
  /// **'Eg. 10'**
  String get eg10;

  /// No description provided for @eg18.
  ///
  /// In en, this message translates to:
  /// **'Eg. 18%'**
  String get eg18;

  /// No description provided for @exportAll.
  ///
  /// In en, this message translates to:
  /// **'Export all'**
  String get exportAll;

  /// No description provided for @exportCSV.
  ///
  /// In en, this message translates to:
  /// **'Export  CSV'**
  String get exportCSV;

  /// No description provided for @egOrdrioHdfc.
  ///
  /// In en, this message translates to:
  /// **'Eg.ordrio@hdfc'**
  String get egOrdrioHdfc;

  /// No description provided for @egProductDetails.
  ///
  /// In en, this message translates to:
  /// **'E.g. Product Details'**
  String get egProductDetails;

  /// No description provided for @enterProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter Product Description'**
  String get enterProductDescription;

  /// No description provided for @enterBarcode.
  ///
  /// In en, this message translates to:
  /// **'Enter Barcode'**
  String get enterBarcode;

  /// No description provided for @enterAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Account number'**
  String get enterAccountNumber;

  /// No description provided for @enterYourEmailAddressAndWeWillSendResetInstructions.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we\'ll send reset instructions'**
  String get enterYourEmailAddressAndWeWillSendResetInstructions;

  /// No description provided for @emailForPasswordResetSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'E-mail for password reset sent successfully'**
  String get emailForPasswordResetSentSuccessfully;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get enterNewPassword;

  /// No description provided for @everyPlanIncludesEveryFeatureAndCanScaleAsYourBusinessDoes.
  ///
  /// In en, this message translates to:
  /// **'Every plan includes every feature, and can scale as your business does.'**
  String get everyPlanIncludesEveryFeatureAndCanScaleAsYourBusinessDoes;

  /// No description provided for @enterThedomainyouwanttoconnect.
  ///
  /// In en, this message translates to:
  /// **'Enter the domain you want to connect.'**
  String get enterThedomainyouwanttoconnect;

  /// No description provided for @enterApartmentSuiteEtc.
  ///
  /// In en, this message translates to:
  /// **'Enter apartment, suite, etc.'**
  String get enterApartmentSuiteEtc;

  /// No description provided for @exclusiveOfGST.
  ///
  /// In en, this message translates to:
  /// **'Exclusive of GST'**
  String get exclusiveOfGST;

  /// No description provided for @enterPinCode.
  ///
  /// In en, this message translates to:
  /// **'Enter pin code'**
  String get enterPinCode;

  /// No description provided for @enterFirstName.
  ///
  /// In en, this message translates to:
  /// **'Enter first name'**
  String get enterFirstName;

  /// No description provided for @enterLastName.
  ///
  /// In en, this message translates to:
  /// **'Enter last name'**
  String get enterLastName;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterPhoneNumber;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password ?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordTitle;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get facebook;

  /// No description provided for @finishSettingUp.
  ///
  /// In en, this message translates to:
  /// **'Finish setting up your store'**
  String get finishSettingUp;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @filterName.
  ///
  /// In en, this message translates to:
  /// **'Filter name'**
  String get filterName;

  /// No description provided for @featuredImage.
  ///
  /// In en, this message translates to:
  /// **'Featured Image'**
  String get featuredImage;

  /// No description provided for @fileDownload.
  ///
  /// In en, this message translates to:
  /// **'File Download in Progress'**
  String get fileDownload;

  /// No description provided for @filterGroupName.
  ///
  /// In en, this message translates to:
  /// **'Filter group name'**
  String get filterGroupName;

  /// No description provided for @filterValue.
  ///
  /// In en, this message translates to:
  /// **'Filter value'**
  String get filterValue;

  /// No description provided for @filterValues.
  ///
  /// In en, this message translates to:
  /// **'Filter values'**
  String get filterValues;

  /// No description provided for @forGettingStartedWithOrdrio.
  ///
  /// In en, this message translates to:
  /// **'For getting started with ordrio'**
  String get forGettingStartedWithOrdrio;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @fulfillAndShipYourBTwoBOrders.
  ///
  /// In en, this message translates to:
  /// **'Fulfill and ship your B2B orders in bulk and on time with our end-to-end solution'**
  String get fulfillAndShipYourBTwoBOrders;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get google;

  /// No description provided for @grocery.
  ///
  /// In en, this message translates to:
  /// **'Grocery'**
  String get grocery;

  /// No description provided for @groupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get groupName;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @grocbayThemeSections.
  ///
  /// In en, this message translates to:
  /// **'{appName} - Theme Sections'**
  String grocbayThemeSections(String appName);

  /// No description provided for @gSTIN.
  ///
  /// In en, this message translates to:
  /// **'GSTIN*'**
  String get gSTIN;

  /// No description provided for @gstNumber.
  ///
  /// In en, this message translates to:
  /// **'GST Number'**
  String get gstNumber;

  /// No description provided for @gstState.
  ///
  /// In en, this message translates to:
  /// **'GST State'**
  String get gstState;

  /// No description provided for @gstPercentage.
  ///
  /// In en, this message translates to:
  /// **'GST Percentage'**
  String get gstPercentage;

  /// No description provided for @gstHint.
  ///
  /// In en, this message translates to:
  /// **'Eg - RXAL2324243 2324242 4242'**
  String get gstHint;

  /// No description provided for @vatNumber.
  ///
  /// In en, this message translates to:
  /// **'VAT Number'**
  String get vatNumber;

  /// No description provided for @vatPercentage.
  ///
  /// In en, this message translates to:
  /// **'VAT Percentage'**
  String get vatPercentage;

  /// No description provided for @enterVATNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter VAT Number'**
  String get enterVATNumber;

  /// No description provided for @header.
  ///
  /// In en, this message translates to:
  /// **'Header'**
  String get header;

  /// No description provided for @headerTitle.
  ///
  /// In en, this message translates to:
  /// **'Header Title'**
  String get headerTitle;

  /// No description provided for @headerMenuitems.
  ///
  /// In en, this message translates to:
  /// **'Header Menu items'**
  String get headerMenuitems;

  /// No description provided for @homeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Home delivery'**
  String get homeDelivery;

  /// No description provided for @host.
  ///
  /// In en, this message translates to:
  /// **'Host:'**
  String get host;

  /// No description provided for @ifscCode.
  ///
  /// In en, this message translates to:
  /// **'IFSC code'**
  String get ifscCode;

  /// No description provided for @iAcceptTerms.
  ///
  /// In en, this message translates to:
  /// **'I accept Terms and Conditions'**
  String get iAcceptTerms;

  /// No description provided for @inclusiveOfAllTaxes.
  ///
  /// In en, this message translates to:
  /// **'[ Inclusive of all taxes ]'**
  String get inclusiveOfAllTaxes;

  /// No description provided for @inclusiveOfGST.
  ///
  /// In en, this message translates to:
  /// **'Inclusive of GST'**
  String get inclusiveOfGST;

  /// No description provided for @inStore.
  ///
  /// In en, this message translates to:
  /// **'In store'**
  String get inStore;

  /// No description provided for @indiaGST.
  ///
  /// In en, this message translates to:
  /// **'India GST'**
  String get indiaGST;

  /// No description provided for @itemTotal.
  ///
  /// In en, this message translates to:
  /// **'Item total'**
  String get itemTotal;

  /// No description provided for @itemName.
  ///
  /// In en, this message translates to:
  /// **'Item Name'**
  String get itemName;

  /// No description provided for @itemsOrWeight.
  ///
  /// In en, this message translates to:
  /// **'Items | Weight'**
  String get itemsOrWeight;

  /// No description provided for @justClickOnTheLink.
  ///
  /// In en, this message translates to:
  /// **'Just click on the link in that email to complete your signup. If you don\'t see it, you may need to check your spam folder.'**
  String get justClickOnTheLink;

  /// No description provided for @landscapeBanner.
  ///
  /// In en, this message translates to:
  /// **'Landscape Banner'**
  String get landscapeBanner;

  /// No description provided for @liftTheOverallLookOfYourStore.
  ///
  /// In en, this message translates to:
  /// **'Lift the overall look of your store with Ordrio Themes'**
  String get liftTheOverallLookOfYourStore;

  /// No description provided for @link.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// No description provided for @incrementValue.
  ///
  /// In en, this message translates to:
  /// **'Increment Value'**
  String get incrementValue;

  /// No description provided for @inventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventory;

  /// No description provided for @invoiceTemplate.
  ///
  /// In en, this message translates to:
  /// **'Invoice template'**
  String get invoiceTemplate;

  /// No description provided for @inventoryOrders.
  ///
  /// In en, this message translates to:
  /// **'Inventory & Orders'**
  String get inventoryOrders;

  /// No description provided for @itemDetails.
  ///
  /// In en, this message translates to:
  /// **'Item Details'**
  String get itemDetails;

  /// No description provided for @insights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insights;

  /// No description provided for @domainIsAvailable.
  ///
  /// In en, this message translates to:
  /// **'{doaminName}  is available'**
  String domainIsAvailable(String doaminName);

  /// No description provided for @domainIsUnAvailable.
  ///
  /// In en, this message translates to:
  /// **'{doaminName}  is unavailable'**
  String domainIsUnAvailable(String doaminName);

  /// No description provided for @kycRequiredToReleaseSettlementAmount.
  ///
  /// In en, this message translates to:
  /// **'KYC verification is required to release your settlement amount'**
  String get kycRequiredToReleaseSettlementAmount;

  /// No description provided for @kYCVerificationRequired.
  ///
  /// In en, this message translates to:
  /// **'KYC Verification Required'**
  String get kYCVerificationRequired;

  /// No description provided for @kYcVerificationInProgress.
  ///
  /// In en, this message translates to:
  /// **'KYC Verification in Progress'**
  String get kYcVerificationInProgress;

  /// No description provided for @kYCVerificationSuccessful.
  ///
  /// In en, this message translates to:
  /// **'KYC Verification successful'**
  String get kYCVerificationSuccessful;

  /// No description provided for @kYCVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'KYC Verification failed'**
  String get kYCVerificationFailed;

  /// No description provided for @kYcVerificationFailedPleaseResubmitWithValidDocuments.
  ///
  /// In en, this message translates to:
  /// **'KYC verification failed. Please resubmit with valid documents.'**
  String get kYcVerificationFailedPleaseResubmitWithValidDocuments;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @logInNowToEnjoy.
  ///
  /// In en, this message translates to:
  /// **'Log in now to enjoy a tailored experience'**
  String get logInNowToEnjoy;

  /// No description provided for @loyaltyPoints.
  ///
  /// In en, this message translates to:
  /// **'Loyalty  Points'**
  String get loyaltyPoints;

  /// No description provided for @legalName.
  ///
  /// In en, this message translates to:
  /// **'Legal Name'**
  String get legalName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @marketplaceType.
  ///
  /// In en, this message translates to:
  /// **'Marketplace Type'**
  String get marketplaceType;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @minimumOrderQuantity.
  ///
  /// In en, this message translates to:
  /// **'Minimum  Order Quantity'**
  String get minimumOrderQuantity;

  /// No description provided for @manageInventory.
  ///
  /// In en, this message translates to:
  /// **'Manage Inventory'**
  String get manageInventory;

  /// No description provided for @makePayment.
  ///
  /// In en, this message translates to:
  /// **'Make Payment'**
  String get makePayment;

  /// No description provided for @maximumOrderQuantity.
  ///
  /// In en, this message translates to:
  /// **'Maximum Order Quantity'**
  String get maximumOrderQuantity;

  /// No description provided for @mobileUsers.
  ///
  /// In en, this message translates to:
  /// **'Mobile users'**
  String get mobileUsers;

  /// No description provided for @modules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get modules;

  /// No description provided for @modifyItemsInBulk.
  ///
  /// In en, this message translates to:
  /// **'Modify items in bulk'**
  String get modifyItemsInBulk;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// No description provided for @modifyCSV.
  ///
  /// In en, this message translates to:
  /// **'Modify CSV'**
  String get modifyCSV;

  /// No description provided for @moneySettled.
  ///
  /// In en, this message translates to:
  /// **'Money settled'**
  String get moneySettled;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @myStore.
  ///
  /// In en, this message translates to:
  /// **'My store'**
  String get myStore;

  /// No description provided for @newOrders.
  ///
  /// In en, this message translates to:
  /// **'New Orders'**
  String get newOrders;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @onClickAction.
  ///
  /// In en, this message translates to:
  /// **'On click Action'**
  String get onClickAction;

  /// No description provided for @newCustomer.
  ///
  /// In en, this message translates to:
  /// **'New Customer'**
  String get newCustomer;

  /// No description provided for @newestOrdersFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest orders first'**
  String get newestOrdersFirst;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **' Name'**
  String get name;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @nVendors.
  ///
  /// In en, this message translates to:
  /// **'{count} vendors'**
  String nVendors(int count);

  /// No description provided for @noItemFound.
  ///
  /// In en, this message translates to:
  /// **'No item found!'**
  String get noItemFound;

  /// No description provided for @noOfTransactions.
  ///
  /// In en, this message translates to:
  /// **'No of transactions'**
  String get noOfTransactions;

  /// No description provided for @noOfRefunds.
  ///
  /// In en, this message translates to:
  /// **'No of refunds'**
  String get noOfRefunds;

  /// No description provided for @noteSomeProvidersTakeAFewMinutesToUpdateSettingsYouCanCheckLaterForConnectionUpdates.
  ///
  /// In en, this message translates to:
  /// **'Note: Some providers take a few minutes to update settings. You can check later for connection updates.'**
  String get noteSomeProvidersTakeAFewMinutesToUpdateSettingsYouCanCheckLaterForConnectionUpdates;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// No description provided for @oldestOrderFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest order first'**
  String get oldestOrderFirst;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'Otp Verification'**
  String get otpVerification;

  /// No description provided for @otherStoreDetails.
  ///
  /// In en, this message translates to:
  /// **'Other Store details'**
  String get otherStoreDetails;

  /// No description provided for @otherVariants.
  ///
  /// In en, this message translates to:
  /// **'Other  Variants'**
  String get otherVariants;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get orderDetails;

  /// No description provided for @orderedOn.
  ///
  /// In en, this message translates to:
  /// **'Ordered On'**
  String get orderedOn;

  /// No description provided for @orderModifiedDetails.
  ///
  /// In en, this message translates to:
  /// **'Order Modified Details'**
  String get orderModifiedDetails;

  /// No description provided for @originalOrder.
  ///
  /// In en, this message translates to:
  /// **'Original order'**
  String get originalOrder;

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'Order summary'**
  String get orderSummary;

  /// No description provided for @ordriocom.
  ///
  /// In en, this message translates to:
  /// **'.ordrio.com'**
  String get ordriocom;

  /// No description provided for @oneHour.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get oneHour;

  /// No description provided for @oneOfIndiasLeadingIntegrated.
  ///
  /// In en, this message translates to:
  /// **'One Of India’s Leading Integrated Express Logistics Provider'**
  String get oneOfIndiasLeadingIntegrated;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @productsType.
  ///
  /// In en, this message translates to:
  /// **'Products Type'**
  String get productsType;

  /// No description provided for @brandsType.
  ///
  /// In en, this message translates to:
  /// **'Brands Type'**
  String get brandsType;

  /// No description provided for @orderType.
  ///
  /// In en, this message translates to:
  /// **'Order type'**
  String get orderType;

  /// No description provided for @orderWeight.
  ///
  /// In en, this message translates to:
  /// **'Order Weight'**
  String get orderWeight;

  /// No description provided for @orderStatus.
  ///
  /// In en, this message translates to:
  /// **'Order Status'**
  String get orderStatus;

  /// No description provided for @orderNo.
  ///
  /// In en, this message translates to:
  /// **'Order  No'**
  String get orderNo;

  /// No description provided for @orderHistory.
  ///
  /// In en, this message translates to:
  /// **'Order History'**
  String get orderHistory;

  /// No description provided for @orderLogs.
  ///
  /// In en, this message translates to:
  /// **'Order Logs'**
  String get orderLogs;

  /// No description provided for @otherDetails.
  ///
  /// In en, this message translates to:
  /// **'Other Details'**
  String get otherDetails;

  /// No description provided for @ordrioSwipe.
  ///
  /// In en, this message translates to:
  /// **'Ordrio Swipe'**
  String get ordrioSwipe;

  /// No description provided for @ordrioSwipeBalance.
  ///
  /// In en, this message translates to:
  /// **'Ordrio swipe balance'**
  String get ordrioSwipeBalance;

  /// No description provided for @outOf.
  ///
  /// In en, this message translates to:
  /// **'out of'**
  String get outOf;

  /// No description provided for @outForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Out for delivery'**
  String get outForDelivery;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get or;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @paymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Payment Details'**
  String get paymentDetails;

  /// No description provided for @productPrice.
  ///
  /// In en, this message translates to:
  /// **'Product  Price'**
  String get productPrice;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @personalizeYourInvoiceDetails.
  ///
  /// In en, this message translates to:
  /// **'Personalize your invoice details.'**
  String get personalizeYourInvoiceDetails;

  /// No description provided for @pharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get pharmacy;

  /// No description provided for @pickThePerfectFonts.
  ///
  /// In en, this message translates to:
  /// **'Pick the perfect fonts to elevate visual style of your store'**
  String get pickThePerfectFonts;

  /// No description provided for @pickThePerfectColors.
  ///
  /// In en, this message translates to:
  /// **'Pick the perfect Colors to elevate visual style of your store'**
  String get pickThePerfectColors;

  /// No description provided for @pleaseVerifyYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Please verify your email'**
  String get pleaseVerifyYourEmail;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @primaryColor.
  ///
  /// In en, this message translates to:
  /// **'Primary Color'**
  String get primaryColor;

  /// No description provided for @primaryFontColor.
  ///
  /// In en, this message translates to:
  /// **'Primary Font Color'**
  String get primaryFontColor;

  /// No description provided for @recommendedSizeHeader.
  ///
  /// In en, this message translates to:
  /// **'Recommended size (360px*151px)'**
  String get recommendedSizeHeader;

  /// No description provided for @productCommission.
  ///
  /// In en, this message translates to:
  /// **'Product Commission'**
  String get productCommission;

  /// No description provided for @productBrand.
  ///
  /// In en, this message translates to:
  /// **'Product brand'**
  String get productBrand;

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productName;

  /// No description provided for @productCategory.
  ///
  /// In en, this message translates to:
  /// **'Product Category'**
  String get productCategory;

  /// No description provided for @productInformation.
  ///
  /// In en, this message translates to:
  /// **'Product Information'**
  String get productInformation;

  /// No description provided for @productMedia.
  ///
  /// In en, this message translates to:
  /// **'Product Media'**
  String get productMedia;

  /// No description provided for @productWeight.
  ///
  /// In en, this message translates to:
  /// **'Product Weight'**
  String get productWeight;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @phonePay.
  ///
  /// In en, this message translates to:
  /// **'Phone pay'**
  String get phonePay;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @packaging.
  ///
  /// In en, this message translates to:
  /// **'Packaging'**
  String get packaging;

  /// No description provided for @provideaccurateinformation.
  ///
  /// In en, this message translates to:
  /// **'Provide accurate information and streamline logistics with precise product weight details for shipping and handling'**
  String get provideaccurateinformation;

  /// No description provided for @poweredBy.
  ///
  /// In en, this message translates to:
  /// **'Powered by'**
  String get poweredBy;

  /// No description provided for @passwordResetSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Password reset successful'**
  String get passwordResetSuccessful;

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get payNow;

  /// No description provided for @pointTo.
  ///
  /// In en, this message translates to:
  /// **'Point to:'**
  String get pointTo;

  /// No description provided for @pleaseEnterYourPersonalDetailsAndBillingInformationtoCheckout.
  ///
  /// In en, this message translates to:
  /// **'Please enter your personal details and billing information to checkout.'**
  String get pleaseEnterYourPersonalDetailsAndBillingInformationtoCheckout;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @pincode.
  ///
  /// In en, this message translates to:
  /// **'Pin code'**
  String get pincode;

  /// No description provided for @pan.
  ///
  /// In en, this message translates to:
  /// **'PAN*'**
  String get pan;

  /// No description provided for @panHint.
  ///
  /// In en, this message translates to:
  /// **'EG- AAAPLA12312322'**
  String get panHint;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @resendOTP.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOTP;

  /// No description provided for @revolutionizeYourPayment.
  ///
  /// In en, this message translates to:
  /// **'Revolutionize your payment experience with Ordrio swipe feature'**
  String get revolutionizeYourPayment;

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @requestedOn.
  ///
  /// In en, this message translates to:
  /// **'Requested on'**
  String get requestedOn;

  /// No description provided for @requestedType.
  ///
  /// In en, this message translates to:
  /// **'Requested type'**
  String get requestedType;

  /// No description provided for @scheduledDelivery.
  ///
  /// In en, this message translates to:
  /// **'Scheduled delivery'**
  String get scheduledDelivery;

  /// No description provided for @searchForFilter.
  ///
  /// In en, this message translates to:
  /// **'Search for filter'**
  String get searchForFilter;

  /// No description provided for @searchForTheProducts.
  ///
  /// In en, this message translates to:
  /// **'Search for the products'**
  String get searchForTheProducts;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @selectMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Select menu item'**
  String get selectMenuItem;

  /// No description provided for @selectCategories.
  ///
  /// In en, this message translates to:
  /// **'Select Categories'**
  String get selectCategories;

  /// No description provided for @selectOptions.
  ///
  /// In en, this message translates to:
  /// **'Select Options'**
  String get selectOptions;

  /// No description provided for @sections.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get sections;

  /// No description provided for @selectGroupName.
  ///
  /// In en, this message translates to:
  /// **'Select group name'**
  String get selectGroupName;

  /// No description provided for @socialLinks.
  ///
  /// In en, this message translates to:
  /// **'Social Links'**
  String get socialLinks;

  /// No description provided for @selectAndCustomizeYourTheme.
  ///
  /// In en, this message translates to:
  /// **'Select and Customize your theme'**
  String get selectAndCustomizeYourTheme;

  /// No description provided for @selectProducts.
  ///
  /// In en, this message translates to:
  /// **'Select Products'**
  String get selectProducts;

  /// No description provided for @selectBrand.
  ///
  /// In en, this message translates to:
  /// **'Select brand'**
  String get selectBrand;

  /// No description provided for @selectBrands.
  ///
  /// In en, this message translates to:
  /// **'Select Brands'**
  String get selectBrands;

  /// No description provided for @selectColumn.
  ///
  /// In en, this message translates to:
  /// **'Select Column'**
  String get selectColumn;

  /// No description provided for @selectColumnItem.
  ///
  /// In en, this message translates to:
  /// **'Select Column item'**
  String get selectColumnItem;

  /// No description provided for @secondaryColor.
  ///
  /// In en, this message translates to:
  /// **'Secondary Color'**
  String get secondaryColor;

  /// No description provided for @secondaryFontColor.
  ///
  /// In en, this message translates to:
  /// **'Secondary Font Color'**
  String get secondaryFontColor;

  /// No description provided for @searchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by name, email, phone number'**
  String get searchByName;

  /// No description provided for @selectMarketPlaceType.
  ///
  /// In en, this message translates to:
  /// **'Select market Place type'**
  String get selectMarketPlaceType;

  /// No description provided for @sortOrdersBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Orders By'**
  String get sortOrdersBy;

  /// No description provided for @stillCantFindTheEmail.
  ///
  /// In en, this message translates to:
  /// **'Still can\'t find the email? No problem.'**
  String get stillCantFindTheEmail;

  /// No description provided for @savePercent.
  ///
  /// In en, this message translates to:
  /// **'Save {percentageValue}%'**
  String savePercent(double percentageValue);

  /// No description provided for @secureThePerfectDomainForYourStore.
  ///
  /// In en, this message translates to:
  /// **'Secure the perfect domain for your store that customers can trust and find easily. Buy a new domain from Ordrio, or connect a domain already purchased from a third-party providers'**
  String get secureThePerfectDomainForYourStore;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @selectState.
  ///
  /// In en, this message translates to:
  /// **'Select state'**
  String get selectState;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @resultPerPage.
  ///
  /// In en, this message translates to:
  /// **'Result per page'**
  String get resultPerPage;

  /// No description provided for @returned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get returned;

  /// No description provided for @restaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get restaurant;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @refundValue.
  ///
  /// In en, this message translates to:
  /// **'Refund value'**
  String get refundValue;

  /// No description provided for @refunds.
  ///
  /// In en, this message translates to:
  /// **'Refunds'**
  String get refunds;

  /// No description provided for @refundStatus.
  ///
  /// In en, this message translates to:
  /// **'Refund  status'**
  String get refundStatus;

  /// No description provided for @refundTransactionID.
  ///
  /// In en, this message translates to:
  /// **'Refund transaction ID'**
  String get refundTransactionID;

  /// No description provided for @record1.
  ///
  /// In en, this message translates to:
  /// **'Record 1'**
  String get record1;

  /// No description provided for @record2.
  ///
  /// In en, this message translates to:
  /// **'Record 2'**
  String get record2;

  /// No description provided for @settlement.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get settlement;

  /// No description provided for @settlementTransactionID.
  ///
  /// In en, this message translates to:
  /// **'Settlement transaction ID'**
  String get settlementTransactionID;

  /// No description provided for @settledAmount.
  ///
  /// In en, this message translates to:
  /// **'Settled amount'**
  String get settledAmount;

  /// No description provided for @settlementDate.
  ///
  /// In en, this message translates to:
  /// **'Settlement date'**
  String get settlementDate;

  /// No description provided for @sellerCommission.
  ///
  /// In en, this message translates to:
  /// **'Seller Commission'**
  String get sellerCommission;

  /// No description provided for @setUpPayments.
  ///
  /// In en, this message translates to:
  /// **'Set up payments'**
  String get setUpPayments;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchProduct.
  ///
  /// In en, this message translates to:
  /// **'Search Product'**
  String get searchProduct;

  /// No description provided for @searchVendors.
  ///
  /// In en, this message translates to:
  /// **'Search vendors'**
  String get searchVendors;

  /// No description provided for @setUp.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get setUp;

  /// No description provided for @selectMarketplaceType.
  ///
  /// In en, this message translates to:
  /// **'Select Marketplace Type'**
  String get selectMarketplaceType;

  /// No description provided for @selectType.
  ///
  /// In en, this message translates to:
  /// **'Select Type'**
  String get selectType;

  /// No description provided for @shipRocketBTwoCFulfillment.
  ///
  /// In en, this message translates to:
  /// **'Ship rocket B2C fulfillment'**
  String get shipRocketBTwoCFulfillment;

  /// No description provided for @standardDelivery.
  ///
  /// In en, this message translates to:
  /// **'Standard delivery'**
  String get standardDelivery;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @streamlineTheirCustomer.
  ///
  /// In en, this message translates to:
  /// **'Streamline their customer journey-from shipping to returns and beyond'**
  String get streamlineTheirCustomer;

  /// No description provided for @storePickup.
  ///
  /// In en, this message translates to:
  /// **'Store pickup'**
  String get storePickup;

  /// No description provided for @subTotal.
  ///
  /// In en, this message translates to:
  /// **'Sub total'**
  String get subTotal;

  /// No description provided for @subTitle.
  ///
  /// In en, this message translates to:
  /// **'Sub Title'**
  String get subTitle;

  /// No description provided for @storeDesign.
  ///
  /// In en, this message translates to:
  /// **'Store Design'**
  String get storeDesign;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @submitKYCDocuments.
  ///
  /// In en, this message translates to:
  /// **'Submit KYC documents'**
  String get submitKYCDocuments;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @sKU.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get sKU;

  /// No description provided for @sKUID.
  ///
  /// In en, this message translates to:
  /// **'SKU ID'**
  String get sKUID;

  /// No description provided for @stock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get stock;

  /// No description provided for @setAsFeatured.
  ///
  /// In en, this message translates to:
  /// **'Set as featured'**
  String get setAsFeatured;

  /// No description provided for @setUpTaxDetails.
  ///
  /// In en, this message translates to:
  /// **'Set up tax details to ensure transparent pricing.'**
  String get setUpTaxDetails;

  /// No description provided for @setUpVatDetails.
  ///
  /// In en, this message translates to:
  /// **'Set up VAT details to ensure transparent pricing.'**
  String get setUpVatDetails;

  /// No description provided for @setAsPrimary.
  ///
  /// In en, this message translates to:
  /// **'Set as primary'**
  String get setAsPrimary;

  /// No description provided for @stockNotify.
  ///
  /// In en, this message translates to:
  /// **'Stock Notify'**
  String get stockNotify;

  /// No description provided for @sellingMethod.
  ///
  /// In en, this message translates to:
  /// **'Selling Method'**
  String get sellingMethod;

  /// No description provided for @shippingAddress.
  ///
  /// In en, this message translates to:
  /// **'Shipping Address'**
  String get shippingAddress;

  /// No description provided for @selectBusinessType.
  ///
  /// In en, this message translates to:
  /// **'Select Business Type'**
  String get selectBusinessType;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get selectLocation;

  /// No description provided for @selectCurrency.
  ///
  /// In en, this message translates to:
  /// **'Select Currency'**
  String get selectCurrency;

  /// No description provided for @searchForFileName.
  ///
  /// In en, this message translates to:
  /// **'Search for File Name'**
  String get searchForFileName;

  /// No description provided for @searchForProducts.
  ///
  /// In en, this message translates to:
  /// **'Search for products'**
  String get searchForProducts;

  /// No description provided for @searchForCustomerNameNumber.
  ///
  /// In en, this message translates to:
  /// **'Search for customer name, number'**
  String get searchForCustomerNameNumber;

  /// No description provided for @selectMarketplaces.
  ///
  /// In en, this message translates to:
  /// **'Select marketplaces'**
  String get selectMarketplaces;

  /// No description provided for @selectedOnly.
  ///
  /// In en, this message translates to:
  /// **'Selected only'**
  String get selectedOnly;

  /// No description provided for @shipOrder.
  ///
  /// In en, this message translates to:
  /// **'Ship order'**
  String get shipOrder;

  /// No description provided for @selectPlan.
  ///
  /// In en, this message translates to:
  /// **'Select plan'**
  String get selectPlan;

  /// No description provided for @startFreeTrial.
  ///
  /// In en, this message translates to:
  /// **'Start a Free Trial'**
  String get startFreeTrial;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Signup'**
  String get signup;

  /// No description provided for @squareBanners.
  ///
  /// In en, this message translates to:
  /// **'Square Banners'**
  String get squareBanners;

  /// No description provided for @setupGuide.
  ///
  /// In en, this message translates to:
  /// **'Setup guide'**
  String get setupGuide;

  /// No description provided for @searchForDomainName.
  ///
  /// In en, this message translates to:
  /// **'Search for domain name '**
  String get searchForDomainName;

  /// No description provided for @tailorYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Tailor Your Experience: Configure Your Ideal Products'**
  String get tailorYourExperience;

  /// No description provided for @showingResults.
  ///
  /// In en, this message translates to:
  /// **'Showing {count} of {totalcount} Results'**
  String showingResults(int count, int totalcount);

  /// No description provided for @thisProductIsCurrentlyListedUnderBrand.
  ///
  /// In en, this message translates to:
  /// **'This product is currently listed under brand {name}. Would you like to change it to this brand instead?'**
  String thisProductIsCurrentlyListedUnderBrand(String name);

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type:'**
  String get type;

  /// No description provided for @ttl.
  ///
  /// In en, this message translates to:
  /// **'TTL:'**
  String get ttl;

  /// No description provided for @thanksForYourKYCWeWillReviewItSoonApprovalMayTakeTime.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your KYC! We\'ll review it soon. Approval may take time.'**
  String get thanksForYourKYCWeWillReviewItSoonApprovalMayTakeTime;

  /// No description provided for @successful.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get successful;

  /// No description provided for @theProductQuantityWill.
  ///
  /// In en, this message translates to:
  /// **'The product quantity will increase by the specified value each time it is added to the cart.'**
  String get theProductQuantityWill;

  /// No description provided for @transactionID.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get transactionID;

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total  price'**
  String get totalPrice;

  /// No description provided for @totalsSales.
  ///
  /// In en, this message translates to:
  /// **'Totals Sales: ₹{sales}'**
  String totalsSales(double sales);

  /// No description provided for @tax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get tax;

  /// No description provided for @taxandInvoice.
  ///
  /// In en, this message translates to:
  /// **'Tax & Invoice'**
  String get taxandInvoice;

  /// No description provided for @timeZone.
  ///
  /// In en, this message translates to:
  /// **'Time Zone'**
  String get timeZone;

  /// No description provided for @selectTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Select Time Zone'**
  String get selectTimeZone;

  /// No description provided for @toIntegrateWithPhonePe.
  ///
  /// In en, this message translates to:
  /// **'To integrate with the PhonePe payment gateway'**
  String get toIntegrateWithPhonePe;

  /// No description provided for @theEnteredPrice.
  ///
  /// In en, this message translates to:
  /// **'The entered price will be applicable across all branches.'**
  String get theEnteredPrice;

  /// No description provided for @totalOrders.
  ///
  /// In en, this message translates to:
  /// **'Total Orders:{count}'**
  String totalOrders(int count);

  /// No description provided for @taxGST.
  ///
  /// In en, this message translates to:
  /// **'Tax GST : {count}%'**
  String taxGST(double count);

  /// No description provided for @totalOrdersValue.
  ///
  /// In en, this message translates to:
  /// **'Total orders value'**
  String get totalOrdersValue;

  /// No description provided for @themeFonts.
  ///
  /// In en, this message translates to:
  /// **'Theme Fonts'**
  String get themeFonts;

  /// No description provided for @themeColors.
  ///
  /// In en, this message translates to:
  /// **'Theme Colors'**
  String get themeColors;

  /// No description provided for @unleashthePowerofPersonalization.
  ///
  /// In en, this message translates to:
  /// **'Unleash the Power of Personalization with Our Store Customization Options!'**
  String get unleashthePowerofPersonalization;

  /// No description provided for @uploadBanner.
  ///
  /// In en, this message translates to:
  /// **'Upload Banner'**
  String get uploadBanner;

  /// No description provided for @upgradeNowforPremium.
  ///
  /// In en, this message translates to:
  /// **'🚀 Upgrade Now for Premium Features at Unbeatable Prices!'**
  String get upgradeNowforPremium;

  /// No description provided for @upgradeMyPlan.
  ///
  /// In en, this message translates to:
  /// **'Upgrade My Plan'**
  String get upgradeMyPlan;

  /// No description provided for @yourProPlanEndsOn.
  ///
  /// In en, this message translates to:
  /// **'Your pro plan ends on {endDate}'**
  String yourProPlanEndsOn(String endDate);

  /// No description provided for @uploadStorefavicon.
  ///
  /// In en, this message translates to:
  /// **'Upload Store favicon'**
  String get uploadStorefavicon;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @uploadStoreLogo.
  ///
  /// In en, this message translates to:
  /// **'Upload  Store logo'**
  String get uploadStoreLogo;

  /// No description provided for @uploadStoreLogoAuth.
  ///
  /// In en, this message translates to:
  /// **'Upload  Store login logo'**
  String get uploadStoreLogoAuth;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @uPI.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get uPI;

  /// No description provided for @uPITransfer.
  ///
  /// In en, this message translates to:
  /// **'UPI transfer'**
  String get uPITransfer;

  /// No description provided for @uPIID.
  ///
  /// In en, this message translates to:
  /// **'UPI ID'**
  String get uPIID;

  /// No description provided for @updateItems.
  ///
  /// In en, this message translates to:
  /// **'Update Items'**
  String get updateItems;

  /// No description provided for @uploadProductsFromAnExcel.
  ///
  /// In en, this message translates to:
  /// **'Upload products from an Excel file'**
  String get uploadProductsFromAnExcel;

  /// No description provided for @uploadItemsInBulk.
  ///
  /// In en, this message translates to:
  /// **'Upload items in bulk'**
  String get uploadItemsInBulk;

  /// No description provided for @uploadCSV.
  ///
  /// In en, this message translates to:
  /// **'Upload CSV'**
  String get uploadCSV;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'User name'**
  String get userName;

  /// No description provided for @updateBothTheRecordInsideDomainProviderToTheFollowingSettings.
  ///
  /// In en, this message translates to:
  /// **'Update both the record inside domain provider to the following settings. '**
  String get updateBothTheRecordInsideDomainProviderToTheFollowingSettings;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @verifyNow.
  ///
  /// In en, this message translates to:
  /// **'Verify Now'**
  String get verifyNow;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @verifyAgain.
  ///
  /// In en, this message translates to:
  /// **'Verify again'**
  String get verifyAgain;

  /// No description provided for @variations.
  ///
  /// In en, this message translates to:
  /// **'Variations'**
  String get variations;

  /// No description provided for @variantValues.
  ///
  /// In en, this message translates to:
  /// **'Variant Values'**
  String get variantValues;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @weightProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Weight Product Details'**
  String get weightProductDetails;

  /// No description provided for @walletBalances.
  ///
  /// In en, this message translates to:
  /// **'Wallet Balances'**
  String get walletBalances;

  /// No description provided for @welcomeToTheOrdrio.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Ordrio!'**
  String get welcomeToTheOrdrio;

  /// No description provided for @wehaveSentAVerification.
  ///
  /// In en, this message translates to:
  /// **'We have sent a verification code to'**
  String get wehaveSentAVerification;

  /// No description provided for @yourExcelFileIsCurrently.
  ///
  /// In en, this message translates to:
  /// **'Your Excel file is currently being Exported. Please wait'**
  String get yourExcelFileIsCurrently;

  /// No description provided for @yourPasswordHasBeenSuccessfullyReset.
  ///
  /// In en, this message translates to:
  /// **'Your password has been successfully reset.'**
  String get yourPasswordHasBeenSuccessfullyReset;

  /// No description provided for @youAreAlmostThereWeSentOnEmailTo.
  ///
  /// In en, this message translates to:
  /// **'You\'re almost there! We sent on email to \n | {email}'**
  String youAreAlmostThereWeSentOnEmailTo(String email);

  /// No description provided for @youDontHaveAnyTransactions.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any transactions'**
  String get youDontHaveAnyTransactions;

  /// No description provided for @youDontHaveAnyOrders.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any orders'**
  String get youDontHaveAnyOrders;

  /// No description provided for @promocode.
  ///
  /// In en, this message translates to:
  /// **'Promocode :{code}'**
  String promocode(String code);

  /// No description provided for @stayInformedWithCustomisable.
  ///
  /// In en, this message translates to:
  /// **'Stay informed with customisable alerts and notifications for important events.'**
  String get stayInformedWithCustomisable;

  /// No description provided for @languages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languages;

  /// No description provided for @logs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get logs;

  /// No description provided for @multiLanguage.
  ///
  /// In en, this message translates to:
  /// **'Multi Language'**
  String get multiLanguage;

  /// No description provided for @connectWithAudiences.
  ///
  /// In en, this message translates to:
  /// **'Connect with audiences worldwide by effortlessly translating your content into multiple languages.'**
  String get connectWithAudiences;

  /// No description provided for @offerAMultilingual.
  ///
  /// In en, this message translates to:
  /// **'Offer a multilingual experience to cater to a diverse customer base'**
  String get offerAMultilingual;

  /// No description provided for @manageAndAdjustTax.
  ///
  /// In en, this message translates to:
  /// **'Manage and adjust tax settings to comply with local regulations and streamline transactions'**
  String get manageAndAdjustTax;

  /// No description provided for @grantSpecificEmployeesTailored.
  ///
  /// In en, this message translates to:
  /// **'Grant specific employees tailored access to your store panel for efficient management'**
  String get grantSpecificEmployeesTailored;

  /// No description provided for @customizeYourOrderfulfillment.
  ///
  /// In en, this message translates to:
  /// **'Customize your order fulfillment: choose standard, express, or in-store pickup.'**
  String get customizeYourOrderfulfillment;

  /// No description provided for @tailorAndConfigure.
  ///
  /// In en, this message translates to:
  /// **'Tailor and configure preferences, permissions, and communication options to optimize the customer'**
  String get tailorAndConfigure;

  /// No description provided for @customizeCart.
  ///
  /// In en, this message translates to:
  /// **'Customize Cart'**
  String get customizeCart;

  /// No description provided for @tailorTheShopping.
  ///
  /// In en, this message translates to:
  /// **'Tailor the shopping cart experience to enhance user engagement and satisfaction. Order Policy'**
  String get tailorTheShopping;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @accessControl.
  ///
  /// In en, this message translates to:
  /// **'Access Control'**
  String get accessControl;

  /// No description provided for @defineAndCommunicate.
  ///
  /// In en, this message translates to:
  /// **'Define and communicate your store policies to customers clearly.'**
  String get defineAndCommunicate;

  /// No description provided for @seamlesslyHandleVarious.
  ///
  /// In en, this message translates to:
  /// **'Seamlessly handle various payment methods for a smooth checkout experience.'**
  String get seamlesslyHandleVarious;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'payments'**
  String get payments;

  /// No description provided for @locationsOrBranch.
  ///
  /// In en, this message translates to:
  /// **'Locations | Branch'**
  String get locationsOrBranch;

  /// No description provided for @setUpAndCustomize.
  ///
  /// In en, this message translates to:
  /// **'Set up and customize delivery options and associated charges.'**
  String get setUpAndCustomize;

  /// No description provided for @deliveryCharges.
  ///
  /// In en, this message translates to:
  /// **'Delivery Charges'**
  String get deliveryCharges;

  /// No description provided for @freeDeliveryfor.
  ///
  /// In en, this message translates to:
  /// **'Free Delivery for all orders'**
  String get freeDeliveryfor;

  /// No description provided for @freeDeliveryAbove.
  ///
  /// In en, this message translates to:
  /// **'Free delivery above a certain bill amount'**
  String get freeDeliveryAbove;

  /// No description provided for @enterMinimumAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter minimum amount for free delivery'**
  String get enterMinimumAmount;

  /// No description provided for @enterChargesBelow.
  ///
  /// In en, this message translates to:
  /// **'Enter delivery charges below minimum amount'**
  String get enterChargesBelow;

  /// No description provided for @enterAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter address'**
  String get enterAddress;

  /// No description provided for @fixedDeliveryCharge.
  ///
  /// In en, this message translates to:
  /// **'Fixed delivery charge for all orders'**
  String get fixedDeliveryCharge;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// No description provided for @doYouOfferLocal.
  ///
  /// In en, this message translates to:
  /// **'Do you offer local delivery ?'**
  String get doYouOfferLocal;

  /// No description provided for @provideHandDeliveryServices.
  ///
  /// In en, this message translates to:
  /// **'Provide hand-delivery services to locations within this region'**
  String get provideHandDeliveryServices;

  /// No description provided for @defineTheRadiusAround.
  ///
  /// In en, this message translates to:
  /// **'Define the radius around the address you deliver from'**
  String get defineTheRadiusAround;

  /// No description provided for @selectRange.
  ///
  /// In en, this message translates to:
  /// **'Select Range'**
  String get selectRange;

  /// No description provided for @doYouDeliver.
  ///
  /// In en, this message translates to:
  /// **'Do you deliver all over India?'**
  String get doYouDeliver;

  /// No description provided for @deliveringNationwide.
  ///
  /// In en, this message translates to:
  /// **'Delivering nationwide, right to your doorstep'**
  String get deliveringNationwide;

  /// No description provided for @yesSetDelivery.
  ///
  /// In en, this message translates to:
  /// **'Yes, set delivery charges'**
  String get yesSetDelivery;

  /// No description provided for @noNotYet.
  ///
  /// In en, this message translates to:
  /// **'No not yet'**
  String get noNotYet;

  /// No description provided for @weHaveSent.
  ///
  /// In en, this message translates to:
  /// **'We have sent a verification code to'**
  String get weHaveSent;

  /// No description provided for @slider.
  ///
  /// In en, this message translates to:
  /// **'Slider'**
  String get slider;

  /// No description provided for @dealOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Deal of the day'**
  String get dealOfTheDay;

  /// No description provided for @excitingDealsCurated.
  ///
  /// In en, this message translates to:
  /// **'Exciting deals curated just for you'**
  String get excitingDealsCurated;

  /// No description provided for @specificProduct.
  ///
  /// In en, this message translates to:
  /// **'Specific Product'**
  String get specificProduct;

  /// No description provided for @variable.
  ///
  /// In en, this message translates to:
  /// **'Variable'**
  String get variable;

  /// No description provided for @usefullLink.
  ///
  /// In en, this message translates to:
  /// **'Usefull link'**
  String get usefullLink;

  /// No description provided for @customLink.
  ///
  /// In en, this message translates to:
  /// **'Custom Link'**
  String get customLink;

  /// No description provided for @selectPages.
  ///
  /// In en, this message translates to:
  /// **'Select Pages'**
  String get selectPages;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategory;

  /// No description provided for @yesSetupLocalDelivery.
  ///
  /// In en, this message translates to:
  /// **'Yes, setup Local Delivery'**
  String get yesSetupLocalDelivery;

  /// No description provided for @setLocalDeliveryArea.
  ///
  /// In en, this message translates to:
  /// **'Set Local Delivery Area'**
  String get setLocalDeliveryArea;

  /// No description provided for @setLocalDeliveryRange.
  ///
  /// In en, this message translates to:
  /// **'Set local delivery range'**
  String get setLocalDeliveryRange;

  /// No description provided for @marketPlace.
  ///
  /// In en, this message translates to:
  /// **'Market Place'**
  String get marketPlace;

  /// No description provided for @createADelightfulOnline.
  ///
  /// In en, this message translates to:
  /// **'Create a delightful online journey by optimizing your shipping process and everything surrounding it.'**
  String get createADelightfulOnline;

  /// No description provided for @wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @shareYourUnique.
  ///
  /// In en, this message translates to:
  /// **'Share your unique link, and both you and your friends can enjoy exclusive benefits'**
  String get shareYourUnique;

  /// No description provided for @loyalty.
  ///
  /// In en, this message translates to:
  /// **'Loyalty'**
  String get loyalty;

  /// No description provided for @referAndEarn.
  ///
  /// In en, this message translates to:
  /// **'Refer and Earn'**
  String get referAndEarn;

  /// No description provided for @installed.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get installed;

  /// No description provided for @allPlugins.
  ///
  /// In en, this message translates to:
  /// **'All Plugins'**
  String get allPlugins;

  /// No description provided for @customerSupport.
  ///
  /// In en, this message translates to:
  /// **'Customer Support'**
  String get customerSupport;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @marketing.
  ///
  /// In en, this message translates to:
  /// **'Marketing'**
  String get marketing;

  /// No description provided for @sellerCommissionSetup.
  ///
  /// In en, this message translates to:
  /// **'Seller Commission Setup'**
  String get sellerCommissionSetup;

  /// No description provided for @shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get shipping;

  /// No description provided for @billing.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get billing;

  /// No description provided for @storeManagement.
  ///
  /// In en, this message translates to:
  /// **'Store Management'**
  String get storeManagement;

  /// No description provided for @installedPlugins.
  ///
  /// In en, this message translates to:
  /// **'Installed plugins'**
  String get installedPlugins;

  /// No description provided for @availablePlugins.
  ///
  /// In en, this message translates to:
  /// **'Available plugins'**
  String get availablePlugins;

  /// No description provided for @seamlessIntegrations.
  ///
  /// In en, this message translates to:
  /// **'Seamless Integrations, Limitless Possibilities'**
  String get seamlessIntegrations;

  /// No description provided for @plugins.
  ///
  /// In en, this message translates to:
  /// **'Plugins'**
  String get plugins;

  /// No description provided for @thereIsNoAccountAssociatedWithThisEmail.
  ///
  /// In en, this message translates to:
  /// **'There is no account associated with this email.'**
  String get thereIsNoAccountAssociatedWithThisEmail;

  /// No description provided for @storePolicy.
  ///
  /// In en, this message translates to:
  /// **'Store Policy'**
  String get storePolicy;

  /// No description provided for @editStoreDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Store Details'**
  String get editStoreDetails;

  /// No description provided for @setUpDomain.
  ///
  /// In en, this message translates to:
  /// **'Set Up domain'**
  String get setUpDomain;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @squareBanner.
  ///
  /// In en, this message translates to:
  /// **'Square Banner'**
  String get squareBanner;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @fileSize.
  ///
  /// In en, this message translates to:
  /// **'{count}KB'**
  String fileSize(String count);

  /// No description provided for @fileDownloadInProgress.
  ///
  /// In en, this message translates to:
  /// **'File Download in Progress'**
  String get fileDownloadInProgress;

  /// No description provided for @yourExcelFileIs.
  ///
  /// In en, this message translates to:
  /// **'Your Excel file is currently being Exported. Please wait'**
  String get yourExcelFileIs;

  /// No description provided for @coustomLink.
  ///
  /// In en, this message translates to:
  /// **'Coustom Link'**
  String get coustomLink;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'{kiloMeter}'**
  String distance(String kiloMeter);

  /// No description provided for @device.
  ///
  /// In en, this message translates to:
  /// **'Device:{deviceName}'**
  String device(String deviceName);

  /// No description provided for @joinedOn.
  ///
  /// In en, this message translates to:
  /// **'Joined on:{joinedDate}'**
  String joinedOn(String joinedDate);

  /// No description provided for @firstOrderOn.
  ///
  /// In en, this message translates to:
  /// **'First order on'**
  String get firstOrderOn;

  /// No description provided for @lastOrderOn.
  ///
  /// In en, this message translates to:
  /// **'Last order on'**
  String get lastOrderOn;

  /// No description provided for @customerType.
  ///
  /// In en, this message translates to:
  /// **'Customer type'**
  String get customerType;

  /// No description provided for @customerId.
  ///
  /// In en, this message translates to:
  /// **'Customer id'**
  String get customerId;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @addAddress.
  ///
  /// In en, this message translates to:
  /// **'Add address'**
  String get addAddress;

  /// No description provided for @editCustomerType.
  ///
  /// In en, this message translates to:
  /// **'Edit customer type'**
  String get editCustomerType;

  /// No description provided for @totalProducts.
  ///
  /// In en, this message translates to:
  /// **'{productCount} Products'**
  String totalProducts(String productCount);

  /// No description provided for @addSubcategory.
  ///
  /// In en, this message translates to:
  /// **'Add Subcategory'**
  String get addSubcategory;

  /// No description provided for @mainCategory.
  ///
  /// In en, this message translates to:
  /// **'Main Category'**
  String get mainCategory;

  /// No description provided for @enterSubcategoryName.
  ///
  /// In en, this message translates to:
  /// **'Enter Subcategory Name'**
  String get enterSubcategoryName;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @loyaltyCustomers.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Customers'**
  String get loyaltyCustomers;

  /// No description provided for @configuration.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get configuration;

  /// No description provided for @rules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get rules;

  /// No description provided for @setupLoyalty.
  ///
  /// In en, this message translates to:
  /// **'Setup Loyalty'**
  String get setupLoyalty;

  /// No description provided for @uploadLoyaltyIcon.
  ///
  /// In en, this message translates to:
  /// **'Upload  Loyalty Icon'**
  String get uploadLoyaltyIcon;

  /// No description provided for @enhanceBrandingWith.
  ///
  /// In en, this message translates to:
  /// **'Enhance Branding with a Unique Loyalty Icon'**
  String get enhanceBrandingWith;

  /// No description provided for @loyaltyPointName.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Point Name'**
  String get loyaltyPointName;

  /// No description provided for @enterThePoints.
  ///
  /// In en, this message translates to:
  /// **'Enter the points'**
  String get enterThePoints;

  /// No description provided for @loyaltyEarning.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Earning'**
  String get loyaltyEarning;

  /// No description provided for @selectLoyaltyPoint.
  ///
  /// In en, this message translates to:
  /// **'Select Loyalty Point Earning Methods'**
  String get selectLoyaltyPoint;

  /// No description provided for @againstTheProduct.
  ///
  /// In en, this message translates to:
  /// **'Against the product'**
  String get againstTheProduct;

  /// No description provided for @againstTheCartValue.
  ///
  /// In en, this message translates to:
  /// **'Against the Cart value'**
  String get againstTheCartValue;

  /// No description provided for @customerWillEarnLoyalty.
  ///
  /// In en, this message translates to:
  /// **'Customer will earn loyalty point  for each products '**
  String get customerWillEarnLoyalty;

  /// No description provided for @customerWillEarnLoyaltyPointOnTotalCart.
  ///
  /// In en, this message translates to:
  /// **'Customer will earn loyalty point  on total cart value'**
  String get customerWillEarnLoyaltyPointOnTotalCart;

  /// No description provided for @customerHasnotPlacedanyOrdersYet.
  ///
  /// In en, this message translates to:
  /// **'Customer hasn’t placed any orders yet'**
  String get customerHasnotPlacedanyOrdersYet;

  /// No description provided for @earningType.
  ///
  /// In en, this message translates to:
  /// **'Earning Type'**
  String get earningType;

  /// No description provided for @percentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get percentage;

  /// No description provided for @flat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get flat;

  /// No description provided for @maximumPointsEarned.
  ///
  /// In en, this message translates to:
  /// **'Maximum points Earned per order'**
  String get maximumPointsEarned;

  /// No description provided for @minimumOrderAmount.
  ///
  /// In en, this message translates to:
  /// **'Minimum order amount'**
  String get minimumOrderAmount;

  /// No description provided for @enterTheMaximumPoints.
  ///
  /// In en, this message translates to:
  /// **'Enter the maximum points per order'**
  String get enterTheMaximumPoints;

  /// No description provided for @enterTheMinimumOrder.
  ///
  /// In en, this message translates to:
  /// **'Enter the minimum order amount'**
  String get enterTheMinimumOrder;

  /// No description provided for @enterThePointPerProduct.
  ///
  /// In en, this message translates to:
  /// **'Enter the point per product '**
  String get enterThePointPerProduct;

  /// No description provided for @excludedProducts.
  ///
  /// In en, this message translates to:
  /// **'Excluded products'**
  String get excludedProducts;

  /// No description provided for @enterProductNameAnd.
  ///
  /// In en, this message translates to:
  /// **'Enter Product name and Hit Enter On Keyboard'**
  String get enterProductNameAnd;

  /// No description provided for @excludeProducts.
  ///
  /// In en, this message translates to:
  /// **'Exclude Products'**
  String get excludeProducts;

  /// No description provided for @exampleCom.
  ///
  /// In en, this message translates to:
  /// **'Example.com'**
  String get exampleCom;

  /// No description provided for @conversion.
  ///
  /// In en, this message translates to:
  /// **'Conversion'**
  String get conversion;

  /// No description provided for @maximumRedeemPoints.
  ///
  /// In en, this message translates to:
  /// **'Maximum Redeem points per order'**
  String get maximumRedeemPoints;

  /// No description provided for @enterTheMinimumOrderAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter the Minimum order amount'**
  String get enterTheMinimumOrderAmount;

  /// No description provided for @enterTheMaximumRedeem.
  ///
  /// In en, this message translates to:
  /// **'Enter the Maximum redeem amount'**
  String get enterTheMaximumRedeem;

  /// No description provided for @requiredPoints.
  ///
  /// In en, this message translates to:
  /// **'Required points for ₹{points} Conversion'**
  String requiredPoints(double points);

  /// No description provided for @theEnteredPoints.
  ///
  /// In en, this message translates to:
  /// **'The entered points will be applicable all the products.'**
  String get theEnteredPoints;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String points(String count);

  /// No description provided for @loyaltyDetails.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Details'**
  String get loyaltyDetails;

  /// No description provided for @remainingPoints.
  ///
  /// In en, this message translates to:
  /// **'Remaining Points: {points}'**
  String remainingPoints(String points);

  /// No description provided for @pointsUsed.
  ///
  /// In en, this message translates to:
  /// **'Points used: {points}'**
  String pointsUsed(String points);

  /// No description provided for @setupReferAndEarn.
  ///
  /// In en, this message translates to:
  /// **'Setup Refer and Earn'**
  String get setupReferAndEarn;

  /// No description provided for @earning.
  ///
  /// In en, this message translates to:
  /// **'Earning'**
  String get earning;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @firstOrder.
  ///
  /// In en, this message translates to:
  /// **'First order'**
  String get firstOrder;

  /// No description provided for @allOrders.
  ///
  /// In en, this message translates to:
  /// **'All orders'**
  String get allOrders;

  /// No description provided for @maximumReferralPerUser.
  ///
  /// In en, this message translates to:
  /// **'Maximum referral per user'**
  String get maximumReferralPerUser;

  /// No description provided for @amountsPerReferral.
  ///
  /// In en, this message translates to:
  /// **'Amounts per referral'**
  String get amountsPerReferral;

  /// No description provided for @creditTheEarningAmount.
  ///
  /// In en, this message translates to:
  /// **'Credit the earning amount to'**
  String get creditTheEarningAmount;

  /// No description provided for @referral.
  ///
  /// In en, this message translates to:
  /// **'Referral'**
  String get referral;

  /// No description provided for @both.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get both;

  /// No description provided for @referrer.
  ///
  /// In en, this message translates to:
  /// **'Referrer'**
  String get referrer;

  /// No description provided for @walletCustomers.
  ///
  /// In en, this message translates to:
  /// **'Wallet Customers'**
  String get walletCustomers;

  /// No description provided for @setupYourWallet.
  ///
  /// In en, this message translates to:
  /// **'Setup your wallet'**
  String get setupYourWallet;

  /// No description provided for @customWalletName.
  ///
  /// In en, this message translates to:
  /// **'Custom wallet name'**
  String get customWalletName;

  /// No description provided for @allowCustomersToAdd.
  ///
  /// In en, this message translates to:
  /// **'Allow Customers to Add Money to Wallet'**
  String get allowCustomersToAdd;

  /// No description provided for @grantYourCustomers.
  ///
  /// In en, this message translates to:
  /// **'Grant your customers the freedom to easily top up their wallet balance for seamless'**
  String get grantYourCustomers;

  /// No description provided for @cappedAmount.
  ///
  /// In en, this message translates to:
  /// **'Capped Amount'**
  String get cappedAmount;

  /// No description provided for @setRestrictionsOnThe.
  ///
  /// In en, this message translates to:
  /// **'Set restrictions on the maximum wallet amount that can be used per order'**
  String get setRestrictionsOnThe;

  /// No description provided for @walletDetails.
  ///
  /// In en, this message translates to:
  /// **'Wallet Details'**
  String get walletDetails;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @balanceUsed.
  ///
  /// In en, this message translates to:
  /// **'Balance used: {balance}'**
  String balanceUsed(String balance);

  /// No description provided for @resendVerificationEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend Verification Email'**
  String get resendVerificationEmail;

  /// No description provided for @remainingBalance.
  ///
  /// In en, this message translates to:
  /// **'Remaining Balance: {balance}'**
  String remainingBalance(String balance);

  /// No description provided for @enterCappedAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Capped Amount'**
  String get enterCappedAmount;

  /// No description provided for @pointsEarned.
  ///
  /// In en, this message translates to:
  /// **'Point Earned against every ₹ {points} Spent'**
  String pointsEarned(double points);

  /// No description provided for @enterThePercentage.
  ///
  /// In en, this message translates to:
  /// **'Enter the percentage'**
  String get enterThePercentage;

  /// No description provided for @earningOn.
  ///
  /// In en, this message translates to:
  /// **'Earning on'**
  String get earningOn;

  /// No description provided for @perfectForEnsuring.
  ///
  /// In en, this message translates to:
  /// **'Perfect for ensuring seamless and convenient scheduling for your customers'**
  String get perfectForEnsuring;

  /// No description provided for @storeTimings.
  ///
  /// In en, this message translates to:
  /// **'Store Timings'**
  String get storeTimings;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @weightProductDetail.
  ///
  /// In en, this message translates to:
  /// **'Weight Product Details '**
  String get weightProductDetail;

  /// No description provided for @theProductQuantityWillIncrease.
  ///
  /// In en, this message translates to:
  /// **'The product quantity will increase by the specified value each time it is added to the cart.'**
  String get theProductQuantityWillIncrease;

  /// No description provided for @colour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get colour;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @material.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get material;

  /// No description provided for @style.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get style;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @sellers.
  ///
  /// In en, this message translates to:
  /// **'Sellers'**
  String get sellers;

  /// No description provided for @requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// No description provided for @commission.
  ///
  /// In en, this message translates to:
  /// **'Commission'**
  String get commission;

  /// No description provided for @structure.
  ///
  /// In en, this message translates to:
  /// **'Structure'**
  String get structure;

  /// No description provided for @vendorName.
  ///
  /// In en, this message translates to:
  /// **'Vendor Name'**
  String get vendorName;

  /// No description provided for @vendorDetails.
  ///
  /// In en, this message translates to:
  /// **'Vendor Details'**
  String get vendorDetails;

  /// No description provided for @newSeller.
  ///
  /// In en, this message translates to:
  /// **'New Seller'**
  String get newSeller;

  /// No description provided for @uploadStoreBanner.
  ///
  /// In en, this message translates to:
  /// **'Upload Store Banner'**
  String get uploadStoreBanner;

  /// No description provided for @basicDetails.
  ///
  /// In en, this message translates to:
  /// **'Basic Details'**
  String get basicDetails;

  /// No description provided for @enterStoreLoaction.
  ///
  /// In en, this message translates to:
  /// **'Enter Store Loaction'**
  String get enterStoreLoaction;

  /// No description provided for @storeLocationDetails.
  ///
  /// In en, this message translates to:
  /// **'Store location Details'**
  String get storeLocationDetails;

  /// No description provided for @sellerName.
  ///
  /// In en, this message translates to:
  /// **'Seller name'**
  String get sellerName;

  /// No description provided for @egMail.
  ///
  /// In en, this message translates to:
  /// **'eg.mail@gmail.com'**
  String get egMail;

  /// No description provided for @preparationTime.
  ///
  /// In en, this message translates to:
  /// **'Preparation time'**
  String get preparationTime;

  /// No description provided for @paymentType.
  ///
  /// In en, this message translates to:
  /// **'Payment Type'**
  String get paymentType;

  /// No description provided for @setUpPreparation.
  ///
  /// In en, this message translates to:
  /// **'Set up preparation time for the food'**
  String get setUpPreparation;

  /// No description provided for @deliverySettings.
  ///
  /// In en, this message translates to:
  /// **'Delivery Settings'**
  String get deliverySettings;

  /// No description provided for @setUpDeliveryProcedures.
  ///
  /// In en, this message translates to:
  /// **'Set up delivery procedures to streamline the delivery process'**
  String get setUpDeliveryProcedures;

  /// No description provided for @setUpStoreTimings.
  ///
  /// In en, this message translates to:
  /// **'Set up Store Timings'**
  String get setUpStoreTimings;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get to;

  /// No description provided for @addADateOverride.
  ///
  /// In en, this message translates to:
  /// **'Add a date override'**
  String get addADateOverride;

  /// No description provided for @dateOverride.
  ///
  /// In en, this message translates to:
  /// **'Date Override'**
  String get dateOverride;

  /// No description provided for @reasonForRejection.
  ///
  /// In en, this message translates to:
  /// **'Reason for Rejection'**
  String get reasonForRejection;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @addBranch.
  ///
  /// In en, this message translates to:
  /// **'Add Branch'**
  String get addBranch;

  /// No description provided for @deliverySettingsAnd.
  ///
  /// In en, this message translates to:
  /// **'Delivery Settings and Charges'**
  String get deliverySettingsAnd;

  /// No description provided for @defineDeliveryChargesForPan.
  ///
  /// In en, this message translates to:
  /// **'Define Delivery Charges for Pan-India Orders'**
  String get defineDeliveryChargesForPan;

  /// No description provided for @provideHandDelivery.
  ///
  /// In en, this message translates to:
  /// **'Provide hand-delivery services to locations within this region'**
  String get provideHandDelivery;

  /// No description provided for @createBranch.
  ///
  /// In en, this message translates to:
  /// **'Create branch'**
  String get createBranch;

  /// No description provided for @enterBranchName.
  ///
  /// In en, this message translates to:
  /// **'Enter Branch Name'**
  String get enterBranchName;

  /// No description provided for @deliverySettingsAndCharges.
  ///
  /// In en, this message translates to:
  /// **'Delivery Settings And Charges'**
  String get deliverySettingsAndCharges;

  /// No description provided for @acrossIndia.
  ///
  /// In en, this message translates to:
  /// **'Across India'**
  String get acrossIndia;

  /// No description provided for @defineDeliveryForPanIndiaOrder.
  ///
  /// In en, this message translates to:
  /// **'Define Delivery Charges for Pan-India Orders'**
  String get defineDeliveryForPanIndiaOrder;

  /// No description provided for @acrossManglore.
  ///
  /// In en, this message translates to:
  /// **'Across Manglore'**
  String get acrossManglore;

  /// No description provided for @provideHandDeliveryServiceToLocationWithinThisRegion.
  ///
  /// In en, this message translates to:
  /// **'Provide hand-delivery service to location within this region'**
  String get provideHandDeliveryServiceToLocationWithinThisRegion;

  /// No description provided for @addUser.
  ///
  /// In en, this message translates to:
  /// **'Add User'**
  String get addUser;

  /// No description provided for @createRole.
  ///
  /// In en, this message translates to:
  /// **'Create Role'**
  String get createRole;

  /// No description provided for @userDetails.
  ///
  /// In en, this message translates to:
  /// **'User Details'**
  String get userDetails;

  /// No description provided for @addUserAccounts.
  ///
  /// In en, this message translates to:
  /// **'Add User Accounts'**
  String get addUserAccounts;

  /// No description provided for @enterNameOfUser.
  ///
  /// In en, this message translates to:
  /// **'Enter name of user'**
  String get enterNameOfUser;

  /// No description provided for @selectBranch.
  ///
  /// In en, this message translates to:
  /// **'Select branch'**
  String get selectBranch;

  /// No description provided for @selectRole.
  ///
  /// In en, this message translates to:
  /// **'Select role'**
  String get selectRole;

  /// No description provided for @simpleFlexiblePricing.
  ///
  /// In en, this message translates to:
  /// **'Simple, Flexible Pricing'**
  String get simpleFlexiblePricing;

  /// No description provided for @userLogin.
  ///
  /// In en, this message translates to:
  /// **'User Login'**
  String get userLogin;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get enterPassword;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get enterEmail;

  /// No description provided for @rolename.
  ///
  /// In en, this message translates to:
  /// **'Role name'**
  String get rolename;

  /// No description provided for @enterRoleName.
  ///
  /// In en, this message translates to:
  /// **'Enter role name'**
  String get enterRoleName;

  /// No description provided for @availableUserAccess.
  ///
  /// In en, this message translates to:
  /// **'Available user access'**
  String get availableUserAccess;

  /// No description provided for @productSetting.
  ///
  /// In en, this message translates to:
  /// **'Product Setting'**
  String get productSetting;

  /// No description provided for @ordersSettings.
  ///
  /// In en, this message translates to:
  /// **'Orders Settings'**
  String get ordersSettings;

  /// No description provided for @createOrders.
  ///
  /// In en, this message translates to:
  /// **'Create orders'**
  String get createOrders;

  /// No description provided for @editOrders.
  ///
  /// In en, this message translates to:
  /// **'Edit Orders'**
  String get editOrders;

  /// No description provided for @viewOrders.
  ///
  /// In en, this message translates to:
  /// **'View Orders'**
  String get viewOrders;

  /// No description provided for @addRole.
  ///
  /// In en, this message translates to:
  /// **'Add Role'**
  String get addRole;

  /// No description provided for @addCommissions.
  ///
  /// In en, this message translates to:
  /// **'Add Commissions'**
  String get addCommissions;

  /// No description provided for @contactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get contactNumber;

  /// No description provided for @inr.
  ///
  /// In en, this message translates to:
  /// **'INR'**
  String get inr;

  /// No description provided for @aud.
  ///
  /// In en, this message translates to:
  /// **'AUD'**
  String get aud;

  /// No description provided for @aed.
  ///
  /// In en, this message translates to:
  /// **'AED'**
  String get aed;

  /// No description provided for @sar.
  ///
  /// In en, this message translates to:
  /// **'SAR'**
  String get sar;

  /// No description provided for @asia.
  ///
  /// In en, this message translates to:
  /// **'Asia'**
  String get asia;

  /// No description provided for @asiaKolkata.
  ///
  /// In en, this message translates to:
  /// **'Asia/Kolkata'**
  String get asiaKolkata;

  /// No description provided for @australiaSydney.
  ///
  /// In en, this message translates to:
  /// **'Australia/Sydney'**
  String get australiaSydney;

  /// No description provided for @asiaDubai.
  ///
  /// In en, this message translates to:
  /// **'Asia/Dubai'**
  String get asiaDubai;

  /// No description provided for @asiaRiyadh.
  ///
  /// In en, this message translates to:
  /// **'Asia/Riyadh'**
  String get asiaRiyadh;

  /// No description provided for @digital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get digital;

  /// No description provided for @enterLink.
  ///
  /// In en, this message translates to:
  /// **'Enter Link'**
  String get enterLink;

  /// No description provided for @clothingAndAccessories.
  ///
  /// In en, this message translates to:
  /// **'Clothing & Accessories'**
  String get clothingAndAccessories;

  /// No description provided for @supermarketAndGroceryStores.
  ///
  /// In en, this message translates to:
  /// **'Supermarket & Grocery Stores'**
  String get supermarketAndGroceryStores;

  /// No description provided for @restaurants.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get restaurants;

  /// No description provided for @wholesale.
  ///
  /// In en, this message translates to:
  /// **'Wholesale'**
  String get wholesale;

  /// No description provided for @electronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get electronics;

  /// No description provided for @homeAndGarden.
  ///
  /// In en, this message translates to:
  /// **'Home And Garden'**
  String get homeAndGarden;

  /// No description provided for @petfoodAndAccessories.
  ///
  /// In en, this message translates to:
  /// **'Petfood And Accessories'**
  String get petfoodAndAccessories;

  /// No description provided for @beautyAndCosmetics.
  ///
  /// In en, this message translates to:
  /// **'Beauty And Cosmetics'**
  String get beautyAndCosmetics;

  /// No description provided for @healthAndWellness.
  ///
  /// In en, this message translates to:
  /// **'Health And Wellness'**
  String get healthAndWellness;

  /// No description provided for @toysAndGames.
  ///
  /// In en, this message translates to:
  /// **'Toys And Games'**
  String get toysAndGames;

  /// No description provided for @booksAndStationery.
  ///
  /// In en, this message translates to:
  /// **'Books And Stationery'**
  String get booksAndStationery;

  /// No description provided for @travelAndExperiences.
  ///
  /// In en, this message translates to:
  /// **'Travel And Experiences'**
  String get travelAndExperiences;

  /// No description provided for @automotive.
  ///
  /// In en, this message translates to:
  /// **'Automotive'**
  String get automotive;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @jewellery.
  ///
  /// In en, this message translates to:
  /// **'Jewellery'**
  String get jewellery;

  /// No description provided for @marketplace.
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get marketplace;

  /// No description provided for @customerAdded.
  ///
  /// In en, this message translates to:
  /// **'Customer added sucessfully'**
  String get customerAdded;

  /// No description provided for @enterFixedDeliveryCharges.
  ///
  /// In en, this message translates to:
  /// **'Enter Fixed delivery charges'**
  String get enterFixedDeliveryCharges;

  /// No description provided for @updatedProducts.
  ///
  /// In en, this message translates to:
  /// **'Updated Products'**
  String get updatedProducts;

  /// No description provided for @pleaseCheckTheBelowList.
  ///
  /// In en, this message translates to:
  /// **'Please check the below list before confirming the order'**
  String get pleaseCheckTheBelowList;

  /// No description provided for @itemName_.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get itemName_;

  /// No description provided for @originalQuantity.
  ///
  /// In en, this message translates to:
  /// **'Original quantity'**
  String get originalQuantity;

  /// No description provided for @originalPrice.
  ///
  /// In en, this message translates to:
  /// **'Original price'**
  String get originalPrice;

  /// No description provided for @editedQuantity.
  ///
  /// In en, this message translates to:
  /// **'Edited quantity'**
  String get editedQuantity;

  /// No description provided for @editedPrice.
  ///
  /// In en, this message translates to:
  /// **'Edited price'**
  String get editedPrice;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @refundMethod.
  ///
  /// In en, this message translates to:
  /// **'Refund Method'**
  String get refundMethod;

  /// No description provided for @paymentMode.
  ///
  /// In en, this message translates to:
  /// **'Payment Mode'**
  String get paymentMode;

  /// No description provided for @orderValue.
  ///
  /// In en, this message translates to:
  /// **'Order Value'**
  String get orderValue;

  /// No description provided for @editedOrderValue.
  ///
  /// In en, this message translates to:
  /// **'Edited Order Value'**
  String get editedOrderValue;

  /// No description provided for @refundAmount.
  ///
  /// In en, this message translates to:
  /// **'Refund Amount'**
  String get refundAmount;

  /// No description provided for @refundMode.
  ///
  /// In en, this message translates to:
  /// **'Refund mode'**
  String get refundMode;

  /// No description provided for @onlinePayment.
  ///
  /// In en, this message translates to:
  /// **'Online Payment'**
  String get onlinePayment;

  /// No description provided for @originalPaymentMode.
  ///
  /// In en, this message translates to:
  /// **'Original Payment Mode'**
  String get originalPaymentMode;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note : {note}'**
  String note(String note);

  /// No description provided for @noLogsFound.
  ///
  /// In en, this message translates to:
  /// **'No logs found'**
  String get noLogsFound;

  /// No description provided for @noTransactionsFound.
  ///
  /// In en, this message translates to:
  /// **'No transactions found'**
  String get noTransactionsFound;

  /// No description provided for @noDeliverAaddressFound.
  ///
  /// In en, this message translates to:
  /// **'No delivery address found'**
  String get noDeliverAaddressFound;

  /// No description provided for @updateOrder.
  ///
  /// In en, this message translates to:
  /// **'Update order'**
  String get updateOrder;

  /// No description provided for @socialLogins.
  ///
  /// In en, this message translates to:
  /// **'Social Logins'**
  String get socialLogins;

  /// No description provided for @integrateDeferentSocialLogin.
  ///
  /// In en, this message translates to:
  /// **'Integrate deferent social login options for customer convenience.'**
  String get integrateDeferentSocialLogin;

  /// No description provided for @setUpSocialLogins.
  ///
  /// In en, this message translates to:
  /// **'Set up social logins'**
  String get setUpSocialLogins;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// No description provided for @appleId.
  ///
  /// In en, this message translates to:
  /// **'Apple ID'**
  String get appleId;

  /// No description provided for @xLoginId.
  ///
  /// In en, this message translates to:
  /// **'X'**
  String get xLoginId;

  /// No description provided for @facebookAppId.
  ///
  /// In en, this message translates to:
  /// **'Facebook app ID'**
  String get facebookAppId;

  /// No description provided for @facebookAppSecret.
  ///
  /// In en, this message translates to:
  /// **'Facebook app secret'**
  String get facebookAppSecret;

  /// No description provided for @enterClinetId.
  ///
  /// In en, this message translates to:
  /// **'Enter client id'**
  String get enterClinetId;

  /// No description provided for @enterClientSecret.
  ///
  /// In en, this message translates to:
  /// **'Enter client secret'**
  String get enterClientSecret;

  /// No description provided for @googleClientId.
  ///
  /// In en, this message translates to:
  /// **'Google client ID'**
  String get googleClientId;

  /// No description provided for @googleClientSecret.
  ///
  /// In en, this message translates to:
  /// **'Google client secret'**
  String get googleClientSecret;

  /// No description provided for @serviceId.
  ///
  /// In en, this message translates to:
  /// **'Service ID'**
  String get serviceId;

  /// No description provided for @enterServiceId.
  ///
  /// In en, this message translates to:
  /// **' Enter service id'**
  String get enterServiceId;

  /// No description provided for @enterAppleTeamId.
  ///
  /// In en, this message translates to:
  /// **'Enter Apple team id'**
  String get enterAppleTeamId;

  /// No description provided for @enterKeyId.
  ///
  /// In en, this message translates to:
  /// **'Enter key id'**
  String get enterKeyId;

  /// No description provided for @enterPrivateKey.
  ///
  /// In en, this message translates to:
  /// **'Enter private key'**
  String get enterPrivateKey;

  /// No description provided for @appleTeamId.
  ///
  /// In en, this message translates to:
  /// **'Apple team ID'**
  String get appleTeamId;

  /// No description provided for @keyId.
  ///
  /// In en, this message translates to:
  /// **'Key ID'**
  String get keyId;

  /// No description provided for @privateKey.
  ///
  /// In en, this message translates to:
  /// **'Private key'**
  String get privateKey;

  /// No description provided for @xConsumerKey.
  ///
  /// In en, this message translates to:
  /// **' X consumer key'**
  String get xConsumerKey;

  /// No description provided for @enterConsumerKey.
  ///
  /// In en, this message translates to:
  /// **'Enter consumer id'**
  String get enterConsumerKey;

  /// No description provided for @xConsumerSecret.
  ///
  /// In en, this message translates to:
  /// **'X consumer secret'**
  String get xConsumerSecret;

  /// No description provided for @enterConsumerSecret.
  ///
  /// In en, this message translates to:
  /// **'Enter consumer secret'**
  String get enterConsumerSecret;

  /// No description provided for @enterAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Enter Announcement'**
  String get enterAnnouncement;

  /// No description provided for @customizeHeaderLogoMenu.
  ///
  /// In en, this message translates to:
  /// **'Customize  header logo menu items according your business'**
  String get customizeHeaderLogoMenu;

  /// No description provided for @bannerType.
  ///
  /// In en, this message translates to:
  /// **'Banner type'**
  String get bannerType;

  /// No description provided for @appBar.
  ///
  /// In en, this message translates to:
  /// **'App bar'**
  String get appBar;

  /// No description provided for @customizeAppBarLogo.
  ///
  /// In en, this message translates to:
  /// **'Customize app bar logo according your business'**
  String get customizeAppBarLogo;

  /// No description provided for @bottomNavigation.
  ///
  /// In en, this message translates to:
  /// **'Bottom navigation'**
  String get bottomNavigation;

  /// No description provided for @homeIcon.
  ///
  /// In en, this message translates to:
  /// **'Home icon'**
  String get homeIcon;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @generateApp.
  ///
  /// In en, this message translates to:
  /// **'Generate app'**
  String get generateApp;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **' App Name'**
  String get appName;

  /// No description provided for @uploadAppIcon.
  ///
  /// In en, this message translates to:
  /// **'Upload app icon'**
  String get uploadAppIcon;

  /// No description provided for @noteUseASvgImage.
  ///
  /// In en, this message translates to:
  /// **'Note : use a svg image. The recommended size is 500x500px.'**
  String get noteUseASvgImage;

  /// No description provided for @generateAapIpa.
  ///
  /// In en, this message translates to:
  /// **'Generate aap & ipa files with a single click'**
  String get generateAapIpa;

  /// No description provided for @getABrandedApp.
  ///
  /// In en, this message translates to:
  /// **'Get a branded app and publish it on the App Store and Google Play'**
  String get getABrandedApp;

  /// No description provided for @appFonts.
  ///
  /// In en, this message translates to:
  /// **'App fonts'**
  String get appFonts;

  /// No description provided for @importSampleData.
  ///
  /// In en, this message translates to:
  /// **'Import sample data'**
  String get importSampleData;

  /// No description provided for @importingSampleDataTemplate.
  ///
  /// In en, this message translates to:
  /// **'Importing sample data template will overwrite your current theme design elements and import sample products, categories, brands, and banners.'**
  String get importingSampleDataTemplate;

  /// No description provided for @areYouSureYou.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to proceed?'**
  String get areYouSureYou;

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @salesAndRevenue.
  ///
  /// In en, this message translates to:
  /// **'Sales & Revenue'**
  String get salesAndRevenue;

  /// No description provided for @trafficAndEngagement.
  ///
  /// In en, this message translates to:
  /// **'Traffic & Engagement'**
  String get trafficAndEngagement;

  /// No description provided for @toBeShippedToday.
  ///
  /// In en, this message translates to:
  /// **'To be shipped today'**
  String get toBeShippedToday;

  /// No description provided for @totalCustomers.
  ///
  /// In en, this message translates to:
  /// **'Total Customers'**
  String get totalCustomers;

  /// No description provided for @guestAndRegistered.
  ///
  /// In en, this message translates to:
  /// **'Guest & Registered'**
  String get guestAndRegistered;

  /// No description provided for @newUsers.
  ///
  /// In en, this message translates to:
  /// **'New users'**
  String get newUsers;

  /// No description provided for @totalSales.
  ///
  /// In en, this message translates to:
  /// **'Total sales'**
  String get totalSales;

  /// No description provided for @totalOrder.
  ///
  /// In en, this message translates to:
  /// **'Total Orders'**
  String get totalOrder;

  /// No description provided for @averageOrderValue.
  ///
  /// In en, this message translates to:
  /// **'Average Order Value'**
  String get averageOrderValue;

  /// No description provided for @totalVisits.
  ///
  /// In en, this message translates to:
  /// **'Total Visits'**
  String get totalVisits;

  /// No description provided for @uniqueVisitors.
  ///
  /// In en, this message translates to:
  /// **'Unique Visitors'**
  String get uniqueVisitors;

  /// No description provided for @totalConversions.
  ///
  /// In en, this message translates to:
  /// **'Total Conversions'**
  String get totalConversions;

  /// No description provided for @uniqueVisitConversion.
  ///
  /// In en, this message translates to:
  /// **'Unique Visit Conversion'**
  String get uniqueVisitConversion;

  /// No description provided for @thanLast.
  ///
  /// In en, this message translates to:
  /// **'than last day'**
  String get thanLast;

  /// No description provided for @thanLastDay.
  ///
  /// In en, this message translates to:
  /// **'{value}%|than last day'**
  String thanLastDay(num value);

  /// No description provided for @orderQuantitySettings.
  ///
  /// In en, this message translates to:
  /// **'Order Quantity Settings'**
  String get orderQuantitySettings;

  /// No description provided for @setTheMinimumAndMaximum.
  ///
  /// In en, this message translates to:
  /// **'Set the minimum and maximum quantity required for ordering product'**
  String get setTheMinimumAndMaximum;

  /// No description provided for @selectUnit.
  ///
  /// In en, this message translates to:
  /// **'Select Unit'**
  String get selectUnit;

  /// No description provided for @backgroundColor.
  ///
  /// In en, this message translates to:
  /// **'Background color'**
  String get backgroundColor;

  /// No description provided for @youWillStartReceivingTheYouSettlementsSoon.
  ///
  /// In en, this message translates to:
  /// **'You will start receiving the you settlements soon'**
  String get youWillStartReceivingTheYouSettlementsSoon;

  /// No description provided for @weCantFindAnyItem.
  ///
  /// In en, this message translates to:
  /// **'We can\'t find any item matching \nyour search'**
  String get weCantFindAnyItem;

  /// No description provided for @ordrioCredits.
  ///
  /// In en, this message translates to:
  /// **'Ordrio Credits'**
  String get ordrioCredits;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance '**
  String get balance;

  /// No description provided for @availableOrdrioMoney.
  ///
  /// In en, this message translates to:
  /// **'Available Ordrio Money'**
  String get availableOrdrioMoney;

  /// No description provided for @addCredits.
  ///
  /// In en, this message translates to:
  /// **'Add Credits'**
  String get addCredits;

  /// No description provided for @addOrdrioCredits.
  ///
  /// In en, this message translates to:
  /// **'Add Ordrio Credits'**
  String get addOrdrioCredits;

  /// No description provided for @enterTheNumberOfCredits.
  ///
  /// In en, this message translates to:
  /// **'Enter the number of credits'**
  String get enterTheNumberOfCredits;

  /// No description provided for @proceedToPay.
  ///
  /// In en, this message translates to:
  /// **'Proceed to pay'**
  String get proceedToPay;

  /// No description provided for @proceedToPayAmount.
  ///
  /// In en, this message translates to:
  /// **'Proceed to pay {amount}'**
  String proceedToPayAmount(String amount);

  /// No description provided for @ordrioCredit.
  ///
  /// In en, this message translates to:
  /// **'1 Ordrio credit is equal to ₹{credit}'**
  String ordrioCredit(double credit);

  /// No description provided for @storeNumber.
  ///
  /// In en, this message translates to:
  /// **'Store number'**
  String get storeNumber;

  /// No description provided for @storeEmail.
  ///
  /// In en, this message translates to:
  /// **'Store email'**
  String get storeEmail;

  /// No description provided for @enterStoreNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter store number'**
  String get enterStoreNumber;

  /// No description provided for @storeDescription.
  ///
  /// In en, this message translates to:
  /// **'Store description'**
  String get storeDescription;

  /// No description provided for @enterDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter description'**
  String get enterDescription;

  /// No description provided for @selectBannerType.
  ///
  /// In en, this message translates to:
  /// **'Select Banner Type'**
  String get selectBannerType;

  /// No description provided for @formobile.
  ///
  /// In en, this message translates to:
  /// **'For Mobile'**
  String get formobile;

  /// No description provided for @setupDtdc.
  ///
  /// In en, this message translates to:
  /// **'Setup DTDC'**
  String get setupDtdc;

  /// No description provided for @dtdcApiKey.
  ///
  /// In en, this message translates to:
  /// **'DTDC API key'**
  String get dtdcApiKey;

  /// No description provided for @toIntegrateDtdcServices.
  ///
  /// In en, this message translates to:
  /// **'To integrate DTDC services, enter your API Key from DTDC portal'**
  String get toIntegrateDtdcServices;

  /// No description provided for @enterYourApiKey.
  ///
  /// In en, this message translates to:
  /// **'Enter your api key'**
  String get enterYourApiKey;

  /// No description provided for @noCategoryFound.
  ///
  /// In en, this message translates to:
  /// **'No Category Found'**
  String get noCategoryFound;

  /// No description provided for @createYourFirstCategoryNow.
  ///
  /// In en, this message translates to:
  /// **'Create your first category now'**
  String get createYourFirstCategoryNow;

  /// No description provided for @addNewCategory.
  ///
  /// In en, this message translates to:
  /// **'Add new category'**
  String get addNewCategory;

  /// No description provided for @noCustomersFound.
  ///
  /// In en, this message translates to:
  /// **'No Customers Found'**
  String get noCustomersFound;

  /// No description provided for @youDontHaveAnyCustomers.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any customers'**
  String get youDontHaveAnyCustomers;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No Orders Found'**
  String get noOrdersFound;

  /// No description provided for @uploadInvoiceLogo.
  ///
  /// In en, this message translates to:
  /// **'Upload invoice logo'**
  String get uploadInvoiceLogo;

  /// No description provided for @forAPersonalizedInvoiceAppearance.
  ///
  /// In en, this message translates to:
  /// **'For a personalized invoice appearance'**
  String get forAPersonalizedInvoiceAppearance;

  /// No description provided for @invoiceDetails.
  ///
  /// In en, this message translates to:
  /// **'Invoice details'**
  String get invoiceDetails;

  /// No description provided for @invoiceHeading.
  ///
  /// In en, this message translates to:
  /// **'Invoice heading'**
  String get invoiceHeading;

  /// No description provided for @egTaxInvoice.
  ///
  /// In en, this message translates to:
  /// **'Eg.Tax Invoice /Bill of Supply'**
  String get egTaxInvoice;

  /// No description provided for @invoicePrefix.
  ///
  /// In en, this message translates to:
  /// **'Invoice prefix'**
  String get invoicePrefix;

  /// No description provided for @nextNumber.
  ///
  /// In en, this message translates to:
  /// **'Next Number'**
  String get nextNumber;

  /// No description provided for @egINVNO.
  ///
  /// In en, this message translates to:
  /// **'Eg. INVNO'**
  String get egINVNO;

  /// No description provided for @eg004.
  ///
  /// In en, this message translates to:
  /// **'Eg.004'**
  String get eg004;

  /// No description provided for @storeDetails.
  ///
  /// In en, this message translates to:
  /// **'Store details'**
  String get storeDetails;

  /// No description provided for @storeName.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get storeName;

  /// No description provided for @enterYourStoreName.
  ///
  /// In en, this message translates to:
  /// **'Enter your store name'**
  String get enterYourStoreName;

  /// No description provided for @storeAddress.
  ///
  /// In en, this message translates to:
  /// **'Store address'**
  String get storeAddress;

  /// No description provided for @enterYourStoreAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter your store address'**
  String get enterYourStoreAddress;

  /// No description provided for @displayTheGSTNumberWithinTheInvoice.
  ///
  /// In en, this message translates to:
  /// **'Display the GST number within the invoice.'**
  String get displayTheGSTNumberWithinTheInvoice;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @noteInvoice.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteInvoice;

  /// No description provided for @enterYourNote.
  ///
  /// In en, this message translates to:
  /// **'Enter your note'**
  String get enterYourNote;

  /// No description provided for @egThanksForYourBusiness.
  ///
  /// In en, this message translates to:
  /// **'Eg.Thanks for your business.'**
  String get egThanksForYourBusiness;

  /// No description provided for @invoicePreview.
  ///
  /// In en, this message translates to:
  /// **'Invoice preview'**
  String get invoicePreview;

  /// No description provided for @a4Size.
  ///
  /// In en, this message translates to:
  /// **'A4 size'**
  String get a4Size;

  /// No description provided for @thermalPrint.
  ///
  /// In en, this message translates to:
  /// **'Thermal print'**
  String get thermalPrint;

  /// No description provided for @taxInvoiceBillOfSupply.
  ///
  /// In en, this message translates to:
  /// **'Tax Invoice /Bill of Supply'**
  String get taxInvoiceBillOfSupply;

  /// No description provided for @noProductsFound.
  ///
  /// In en, this message translates to:
  /// **'No Products Found'**
  String get noProductsFound;

  /// No description provided for @sellingPrice.
  ///
  /// In en, this message translates to:
  /// **'Selling Price'**
  String get sellingPrice;

  /// No description provided for @showTheWorldWhat.
  ///
  /// In en, this message translates to:
  /// **'Show the world what you\'ve got!'**
  String get showTheWorldWhat;

  /// No description provided for @youhaveAdded.
  ///
  /// In en, this message translates to:
  /// **'You\'ve added your first product'**
  String get youhaveAdded;

  /// No description provided for @youAreeOfficially.
  ///
  /// In en, this message translates to:
  /// **'You\'re officially a seller!'**
  String get youAreeOfficially;

  /// No description provided for @itOnlyTakesAFew.
  ///
  /// In en, this message translates to:
  /// **'It only takes a few minutes to start accepting payments from customers.'**
  String get itOnlyTakesAFew;

  /// No description provided for @woohooYouAreReady.
  ///
  /// In en, this message translates to:
  /// **'Woohoo! You\'re ready to get paid'**
  String get woohooYouAreReady;

  /// No description provided for @timeToWatchSales.
  ///
  /// In en, this message translates to:
  /// **'Time to watch sales roll in'**
  String get timeToWatchSales;

  /// No description provided for @letCustomersKnow.
  ///
  /// In en, this message translates to:
  /// **'Let customers know where you deliver & your charges.'**
  String get letCustomersKnow;

  /// No description provided for @deliveryLocationAdded.
  ///
  /// In en, this message translates to:
  /// **'Delivery location added? Awesome'**
  String get deliveryLocationAdded;

  /// No description provided for @youareNowOpen.
  ///
  /// In en, this message translates to:
  /// **'You\'re now open for business in new areas'**
  String get youareNowOpen;

  /// No description provided for @makeYourStore.
  ///
  /// In en, this message translates to:
  /// **'Make your store your own'**
  String get makeYourStore;

  /// No description provided for @addYourLogo.
  ///
  /// In en, this message translates to:
  /// **'Add your logo, business name, and set your operational preferences'**
  String get addYourLogo;

  /// No description provided for @theFoundationIsSet.
  ///
  /// In en, this message translates to:
  /// **'The foundation is set'**
  String get theFoundationIsSet;

  /// No description provided for @nowItsTime.
  ///
  /// In en, this message translates to:
  /// **'Now it\'s time to shine!'**
  String get nowItsTime;

  /// No description provided for @selectThemeAndCustomize.
  ///
  /// In en, this message translates to:
  /// **'Select theme and customize colors and fonts to create a unique presence.'**
  String get selectThemeAndCustomize;

  /// No description provided for @yourStoreHas.
  ///
  /// In en, this message translates to:
  /// **'Your store has style! Great choice'**
  String get yourStoreHas;

  /// No description provided for @youHaveMadeYour.
  ///
  /// In en, this message translates to:
  /// **'You\'ve made your brand come to life!'**
  String get youHaveMadeYour;

  /// No description provided for @offerDifferentDelivery.
  ///
  /// In en, this message translates to:
  /// **'Offer different Delivery charge for COD orders'**
  String get offerDifferentDelivery;

  /// No description provided for @mediaStorage.
  ///
  /// In en, this message translates to:
  /// **'Media Storage'**
  String get mediaStorage;

  /// No description provided for @preserveMemoriesEfficientSecure.
  ///
  /// In en, this message translates to:
  /// **'Preserve Memories: Efficient, Secure, and Accessible Media Storage Solutions for Everyone.'**
  String get preserveMemoriesEfficientSecure;

  /// No description provided for @addMedia.
  ///
  /// In en, this message translates to:
  /// **'Add media'**
  String get addMedia;

  /// No description provided for @allFiles.
  ///
  /// In en, this message translates to:
  /// **'All files'**
  String get allFiles;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get images;

  /// No description provided for @typeAndDate.
  ///
  /// In en, this message translates to:
  /// **'Type & date'**
  String get typeAndDate;

  /// No description provided for @fileLik.
  ///
  /// In en, this message translates to:
  /// **'File link'**
  String get fileLik;

  /// No description provided for @fileInformation.
  ///
  /// In en, this message translates to:
  /// **'File information'**
  String get fileInformation;

  /// No description provided for @updateImage.
  ///
  /// In en, this message translates to:
  /// **'Update image'**
  String get updateImage;

  /// No description provided for @supportJpgPngWithMaximumSizeOneMb.
  ///
  /// In en, this message translates to:
  /// **'Support jpg png with maximum size 1 mb'**
  String get supportJpgPngWithMaximumSizeOneMb;

  /// No description provided for @imageName.
  ///
  /// In en, this message translates to:
  /// **'Image name'**
  String get imageName;

  /// No description provided for @altText.
  ///
  /// In en, this message translates to:
  /// **'Alt Text'**
  String get altText;

  /// No description provided for @enterAlternateText.
  ///
  /// In en, this message translates to:
  /// **'Enter alternate  text'**
  String get enterAlternateText;

  /// No description provided for @imageUrl.
  ///
  /// In en, this message translates to:
  /// **'image url'**
  String get imageUrl;

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @uploadMediaFiles.
  ///
  /// In en, this message translates to:
  /// **'Upload media files'**
  String get uploadMediaFiles;

  /// No description provided for @dragAndDropFilesOrBrowse.
  ///
  /// In en, this message translates to:
  /// **'Drag and drop files, or Browse'**
  String get dragAndDropFilesOrBrowse;

  /// No description provided for @supportJpgPngMp4aAndGifFiles.
  ///
  /// In en, this message translates to:
  /// **'Support jpg png mp4 and gif files'**
  String get supportJpgPngMp4aAndGifFiles;

  /// No description provided for @browseFile.
  ///
  /// In en, this message translates to:
  /// **'Browse File'**
  String get browseFile;

  /// No description provided for @insertImage.
  ///
  /// In en, this message translates to:
  /// **'Insert image'**
  String get insertImage;

  /// No description provided for @cashfreePayments.
  ///
  /// In en, this message translates to:
  /// **'Cashfree payments'**
  String get cashfreePayments;

  /// No description provided for @toIntegrateWithThe.
  ///
  /// In en, this message translates to:
  /// **'To integrate with the cash free payment gateway'**
  String get toIntegrateWithThe;

  /// No description provided for @merchantAppId.
  ///
  /// In en, this message translates to:
  /// **'Merchant App Id '**
  String get merchantAppId;

  /// No description provided for @enterMerchantAppId.
  ///
  /// In en, this message translates to:
  /// **'Enter merchant app Id '**
  String get enterMerchantAppId;

  /// No description provided for @merchantSecretekey.
  ///
  /// In en, this message translates to:
  /// **'Merchant secrete key'**
  String get merchantSecretekey;

  /// No description provided for @enterSecreteKey.
  ///
  /// In en, this message translates to:
  /// **'Enter secrete key'**
  String get enterSecreteKey;

  /// No description provided for @deliveryChargesSetup.
  ///
  /// In en, this message translates to:
  /// **'Delivery charges setup'**
  String get deliveryChargesSetup;

  /// No description provided for @shippingAndBilling.
  ///
  /// In en, this message translates to:
  /// **'Shipping & Billing address'**
  String get shippingAndBilling;

  /// No description provided for @productClassification.
  ///
  /// In en, this message translates to:
  /// **'Product Classification'**
  String get productClassification;

  /// No description provided for @configureProduct.
  ///
  /// In en, this message translates to:
  /// **'Configure product types with Veg or Non-Veg for clear identification'**
  String get configureProduct;

  /// No description provided for @veg.
  ///
  /// In en, this message translates to:
  /// **'Veg'**
  String get veg;

  /// No description provided for @nonVeg.
  ///
  /// In en, this message translates to:
  /// **'Non-Veg'**
  String get nonVeg;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @acceptOrder.
  ///
  /// In en, this message translates to:
  /// **'Accept Order'**
  String get acceptOrder;

  /// No description provided for @assigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get assigned;

  /// No description provided for @assignedDelivery.
  ///
  /// In en, this message translates to:
  /// **'Assigned Delivery'**
  String get assignedDelivery;

  /// No description provided for @bottleDamaged.
  ///
  /// In en, this message translates to:
  /// **'Bottle Damaged'**
  String get bottleDamaged;

  /// No description provided for @bottleInHand.
  ///
  /// In en, this message translates to:
  /// **'Bottle In Hand'**
  String get bottleInHand;

  /// No description provided for @bottleInUse.
  ///
  /// In en, this message translates to:
  /// **'Bottle In use'**
  String get bottleInUse;

  /// No description provided for @bottlesCollected.
  ///
  /// In en, this message translates to:
  /// **'Bottles Collected'**
  String get bottlesCollected;

  /// No description provided for @bottlesToBeCollected.
  ///
  /// In en, this message translates to:
  /// **'Bottles to be Collected'**
  String get bottlesToBeCollected;

  /// No description provided for @byUsingOrdrio.
  ///
  /// In en, this message translates to:
  /// **'By using {appName}, you agree to the|Terms & Conditions'**
  String byUsingOrdrio(String appName);

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @cancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel Order'**
  String get cancelOrder;

  /// No description provided for @cashInHand.
  ///
  /// In en, this message translates to:
  /// **'Cash In Hand'**
  String get cashInHand;

  /// No description provided for @cashSettled.
  ///
  /// In en, this message translates to:
  /// **'Cash Settled'**
  String get cashSettled;

  /// No description provided for @cashToBeCollected.
  ///
  /// In en, this message translates to:
  /// **'Cash to be Collected'**
  String get cashToBeCollected;

  /// No description provided for @collectBottle.
  ///
  /// In en, this message translates to:
  /// **'Collect bottle'**
  String get collectBottle;

  /// No description provided for @collected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get collected;

  /// No description provided for @collectedCash.
  ///
  /// In en, this message translates to:
  /// **'Collected Cash'**
  String get collectedCash;

  /// No description provided for @couldNotDeliever.
  ///
  /// In en, this message translates to:
  /// **'Could not deliver'**
  String get couldNotDeliever;

  /// No description provided for @completedOrders.
  ///
  /// In en, this message translates to:
  /// **'Completed orders'**
  String get completedOrders;

  /// No description provided for @completeOrder.
  ///
  /// In en, this message translates to:
  /// **'Complete Order'**
  String get completeOrder;

  /// No description provided for @completeOrderQ.
  ///
  /// In en, this message translates to:
  /// **'Complete order?'**
  String get completeOrderQ;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmBottleCollection.
  ///
  /// In en, this message translates to:
  /// **'Confirm bottle collection'**
  String get confirmBottleCollection;

  /// No description provided for @confirmIfYouHaveReceive.
  ///
  /// In en, this message translates to:
  /// **'Confirm if you have Receive ₹{number} from the Customer'**
  String confirmIfYouHaveReceive(String number);

  /// No description provided for @contactCustomer.
  ///
  /// In en, this message translates to:
  /// **'Contact Customer'**
  String get contactCustomer;

  /// No description provided for @continue_.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @customerDidNotAcceptTheOrder.
  ///
  /// In en, this message translates to:
  /// **'Customer Did Not Accept the Order'**
  String get customerDidNotAcceptTheOrder;

  /// No description provided for @customerDidNotPay.
  ///
  /// In en, this message translates to:
  /// **'Customer Did Not Pay'**
  String get customerDidNotPay;

  /// No description provided for @customerNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Customer not available'**
  String get customerNotAvailable;

  /// No description provided for @customerRejected.
  ///
  /// In en, this message translates to:
  /// **'Customer Rejected'**
  String get customerRejected;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @deliverBy.
  ///
  /// In en, this message translates to:
  /// **'Deliver By'**
  String get deliverBy;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @deliveryInstruction.
  ///
  /// In en, this message translates to:
  /// **'Delivery instruction'**
  String get deliveryInstruction;

  /// No description provided for @deliveryQty.
  ///
  /// In en, this message translates to:
  /// **'Delivery Qty'**
  String get deliveryQty;

  /// No description provided for @deliverOn.
  ///
  /// In en, this message translates to:
  /// **'Deliver On'**
  String get deliverOn;

  /// No description provided for @didntReceiveTheOTPverificationCcode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the OTP verification code?'**
  String get didntReceiveTheOTPverificationCcode;

  /// No description provided for @enterYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number to login'**
  String get enterYourPhone;

  /// No description provided for @fAQs.
  ///
  /// In en, this message translates to:
  /// **'FAQs'**
  String get fAQs;

  /// No description provided for @fromDate.
  ///
  /// In en, this message translates to:
  /// **'From date'**
  String get fromDate;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @itemList.
  ///
  /// In en, this message translates to:
  /// **'Item List'**
  String get itemList;

  /// No description provided for @instant.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get instant;

  /// No description provided for @issue.
  ///
  /// In en, this message translates to:
  /// **'Issue'**
  String get issue;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @multipleDeliveryAttempt.
  ///
  /// In en, this message translates to:
  /// **'Multiple Delivery Attempt'**
  String get multipleDeliveryAttempt;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @orderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order Cancelled'**
  String get orderCancelled;

  /// No description provided for @orderDelivered.
  ///
  /// In en, this message translates to:
  /// **'Order Delivered'**
  String get orderDelivered;

  /// No description provided for @orderId.
  ///
  /// In en, this message translates to:
  /// **'ORDER ID'**
  String get orderId;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @partialPickup.
  ///
  /// In en, this message translates to:
  /// **'Partial Pickup'**
  String get partialPickup;

  /// No description provided for @pendingOrders.
  ///
  /// In en, this message translates to:
  /// **'Pending orders'**
  String get pendingOrders;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @pickupItems.
  ///
  /// In en, this message translates to:
  /// **'Pickup Items'**
  String get pickupItems;

  /// No description provided for @pickupPoint.
  ///
  /// In en, this message translates to:
  /// **'Pickup point'**
  String get pickupPoint;

  /// No description provided for @placedOn.
  ///
  /// In en, this message translates to:
  /// **'Placed On'**
  String get placedOn;

  /// No description provided for @productDamaged.
  ///
  /// In en, this message translates to:
  /// **'Product Damaged'**
  String get productDamaged;

  /// No description provided for @proceedToDelivery.
  ///
  /// In en, this message translates to:
  /// **'Proceed  to Delivery'**
  String get proceedToDelivery;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'{qt} Qty'**
  String qty(double qt);

  /// No description provided for @reasonForPartialDelivery.
  ///
  /// In en, this message translates to:
  /// **'Reason for Partial Delivery'**
  String get reasonForPartialDelivery;

  /// No description provided for @reasonForPartialPickup.
  ///
  /// In en, this message translates to:
  /// **'Reason for Partial pickup'**
  String get reasonForPartialPickup;

  /// No description provided for @reportAnIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get reportAnIssue;

  /// No description provided for @reschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get reschedule;

  /// No description provided for @rescheduleDelivery.
  ///
  /// In en, this message translates to:
  /// **'Reschedule Delivery'**
  String get rescheduleDelivery;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @routeNo.
  ///
  /// In en, this message translates to:
  /// **'Route No'**
  String get routeNo;

  /// No description provided for @showDirection.
  ///
  /// In en, this message translates to:
  /// **'Show Direction'**
  String get showDirection;

  /// No description provided for @subId.
  ///
  /// In en, this message translates to:
  /// **'SUB ID'**
  String get subId;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @swipeOnDelivery.
  ///
  /// In en, this message translates to:
  /// **'Swipe on delivery'**
  String get swipeOnDelivery;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @toDate.
  ///
  /// In en, this message translates to:
  /// **'To date'**
  String get toDate;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @totalbottle.
  ///
  /// In en, this message translates to:
  /// **'Total bottle'**
  String get totalbottle;

  /// No description provided for @totalQty.
  ///
  /// In en, this message translates to:
  /// **'Total Qty'**
  String get totalQty;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @weHaveSentAVerificationCodeTo.
  ///
  /// In en, this message translates to:
  /// **'We have sent a verification code to\n|{number}|*'**
  String weHaveSentAVerificationCodeTo(String number);

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @yourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your Account'**
  String get yourAccount;

  /// No description provided for @insufficientbalence.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balence {balance}'**
  String insufficientbalence(double balance);

  /// No description provided for @walletBalanceDue.
  ///
  /// In en, this message translates to:
  /// **'Wallet Balance Due {balance}'**
  String walletBalanceDue(double balance);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
