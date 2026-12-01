import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ln.dart';
import 'app_localizations_sw.dart';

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
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
    Locale('ln'),
    Locale('sw')
  ];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nguli'**
  String get appTitle;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// No description provided for @storeInfo.
  ///
  /// In fr, this message translates to:
  /// **'Informations du magasin'**
  String get storeInfo;

  /// No description provided for @storeName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la boutique'**
  String get storeName;

  /// No description provided for @address.
  ///
  /// In fr, this message translates to:
  /// **'Adresse'**
  String get address;

  /// No description provided for @phone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get phone;

  /// No description provided for @saveInfo.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer les informations'**
  String get saveInfo;

  /// No description provided for @bccSection.
  ///
  /// In fr, this message translates to:
  /// **'Taux BCC & devise active'**
  String get bccSection;

  /// No description provided for @bccRate.
  ///
  /// In fr, this message translates to:
  /// **'Taux de change (BCC)'**
  String get bccRate;

  /// No description provided for @activeCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Devise principale'**
  String get activeCurrency;

  /// No description provided for @appLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue de l\'application'**
  String get appLanguage;

  /// No description provided for @reportsExport.
  ///
  /// In fr, this message translates to:
  /// **'Exportation des données'**
  String get reportsExport;

  /// No description provided for @exportExcel.
  ///
  /// In fr, this message translates to:
  /// **'Exporter le stock vers Excel'**
  String get exportExcel;

  /// No description provided for @dbMaintenance.
  ///
  /// In fr, this message translates to:
  /// **'Maintenance'**
  String get dbMaintenance;

  /// No description provided for @mergeDuplicates.
  ///
  /// In fr, this message translates to:
  /// **'Fusionner les doublons'**
  String get mergeDuplicates;

  /// No description provided for @teamManagement.
  ///
  /// In fr, this message translates to:
  /// **'Gestion de l\'équipe & permissions'**
  String get teamManagement;

  /// No description provided for @teamManagementSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter des collaborateurs et gérer leurs droits'**
  String get teamManagementSubtitle;

  /// No description provided for @navAccueil.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navAccueil;

  /// No description provided for @navCaisse.
  ///
  /// In fr, this message translates to:
  /// **'Caisse'**
  String get navCaisse;

  /// No description provided for @navStock.
  ///
  /// In fr, this message translates to:
  /// **'Stock'**
  String get navStock;

  /// No description provided for @navRapport.
  ///
  /// In fr, this message translates to:
  /// **'Rapport'**
  String get navRapport;

  /// No description provided for @navParametres.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get navParametres;

  /// No description provided for @accHello.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {prenom} 👋'**
  String accHello(String prenom);

  /// No description provided for @tauxTitle.
  ///
  /// In fr, this message translates to:
  /// **'Taux du jour'**
  String get tauxTitle;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @accToday.
  ///
  /// In fr, this message translates to:
  /// **'AUJOURD\'HUI'**
  String get accToday;

  /// No description provided for @accOfSales.
  ///
  /// In fr, this message translates to:
  /// **'de ventes'**
  String get accOfSales;

  /// No description provided for @accCashed.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé'**
  String get accCashed;

  /// No description provided for @accCredit.
  ///
  /// In fr, this message translates to:
  /// **'Crédit'**
  String get accCredit;

  /// No description provided for @accExpenses.
  ///
  /// In fr, this message translates to:
  /// **'Dépenses'**
  String get accExpenses;

  /// No description provided for @accCashInDrawer.
  ///
  /// In fr, this message translates to:
  /// **'Argent en caisse du jour : {montant}'**
  String accCashInDrawer(String montant);

  /// No description provided for @accDiscounts.
  ///
  /// In fr, this message translates to:
  /// **'Remises accordées : {montant}'**
  String accDiscounts(String montant);

  /// No description provided for @accSendSummary.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le résumé du jour'**
  String get accSendSummary;

  /// No description provided for @accExpense.
  ///
  /// In fr, this message translates to:
  /// **'Dépense'**
  String get accExpense;

  /// No description provided for @accSales.
  ///
  /// In fr, this message translates to:
  /// **'Ventes'**
  String get accSales;

  /// No description provided for @accClientAccounts.
  ///
  /// In fr, this message translates to:
  /// **'Comptes clients'**
  String get accClientAccounts;

  /// No description provided for @accAccounting.
  ///
  /// In fr, this message translates to:
  /// **'Comptabilité'**
  String get accAccounting;

  /// No description provided for @accHelp.
  ///
  /// In fr, this message translates to:
  /// **'Aide'**
  String get accHelp;

  /// No description provided for @accTodaySales.
  ///
  /// In fr, this message translates to:
  /// **'Ventes d\'aujourd\'hui ({count})'**
  String accTodaySales(int count);

  /// No description provided for @accNoSales.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de vente aujourd\'hui.\nAppuyez sur « Caisse » pour commencer.'**
  String get accNoSales;

  /// No description provided for @accClient.
  ///
  /// In fr, this message translates to:
  /// **'Client'**
  String get accClient;

  /// No description provided for @accRemaining.
  ///
  /// In fr, this message translates to:
  /// **'reste {montant}'**
  String accRemaining(String montant);

  /// No description provided for @accMainShop.
  ///
  /// In fr, this message translates to:
  /// **'Boutique principale'**
  String get accMainShop;

  /// No description provided for @resMorning.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour'**
  String get resMorning;

  /// No description provided for @resAfternoon.
  ///
  /// In fr, this message translates to:
  /// **'Bon après-midi'**
  String get resAfternoon;

  /// No description provided for @resEvening.
  ///
  /// In fr, this message translates to:
  /// **'Bonsoir'**
  String get resEvening;

  /// No description provided for @resNoSales.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de vente aujourd\'hui. Bonne journée de travail ! 💪'**
  String get resNoSales;

  /// No description provided for @resTodayPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui, '**
  String get resTodayPrefix;

  /// No description provided for @resSalesCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 vente} other{{count} ventes}}'**
  String resSalesCount(int count);

  /// No description provided for @resFor.
  ///
  /// In fr, this message translates to:
  /// **' pour '**
  String get resFor;

  /// No description provided for @resGained.
  ///
  /// In fr, this message translates to:
  /// **'. Vous avez gagné '**
  String get resGained;

  /// No description provided for @resLoss.
  ///
  /// In fr, this message translates to:
  /// **'. Pour l\'instant, perte de '**
  String get resLoss;

  /// No description provided for @todoTitle.
  ///
  /// In fr, this message translates to:
  /// **'📋 À faire aujourd\'hui'**
  String get todoTitle;

  /// No description provided for @todoNothing.
  ///
  /// In fr, this message translates to:
  /// **'✅ Rien d\'urgent. Tout est en ordre !'**
  String get todoNothing;

  /// No description provided for @todoOwes.
  ///
  /// In fr, this message translates to:
  /// **'{nom} vous doit {montant}'**
  String todoOwes(String nom, String montant);

  /// No description provided for @todoOtherClients.
  ///
  /// In fr, this message translates to:
  /// **'…et {count} autre(s) client(s)'**
  String todoOtherClients(int count);

  /// No description provided for @todoOut.
  ///
  /// In fr, this message translates to:
  /// **'{nom} : épuisé'**
  String todoOut(String nom);

  /// No description provided for @todoLow.
  ///
  /// In fr, this message translates to:
  /// **'Il reste seulement {count} {nom}'**
  String todoLow(int count, String nom);

  /// No description provided for @todoOtherProducts.
  ///
  /// In fr, this message translates to:
  /// **'…et {count} autre(s) produit(s) à recommander'**
  String todoOtherProducts(int count);

  /// No description provided for @actSee.
  ///
  /// In fr, this message translates to:
  /// **'Voir'**
  String get actSee;

  /// No description provided for @actAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get actAll;

  /// No description provided for @caisseNoCompany.
  ///
  /// In fr, this message translates to:
  /// **'Erreur : Aucune entreprise sélectionnée.'**
  String get caisseNoCompany;

  /// No description provided for @caisseOutOfStock.
  ///
  /// In fr, this message translates to:
  /// **'{nom} est en rupture de stock !'**
  String caisseOutOfStock(String nom);

  /// No description provided for @caisseStockLimit.
  ///
  /// In fr, this message translates to:
  /// **'Limite du stock atteinte ({count})'**
  String caisseStockLimit(int count);

  /// No description provided for @caisseAdded.
  ///
  /// In fr, this message translates to:
  /// **'{nom} ajouté au panier !'**
  String caisseAdded(String nom);

  /// No description provided for @caisseNoBarcode.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit trouvé pour le code : {code}'**
  String caisseNoBarcode(String code);

  /// No description provided for @caisseSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un produit…'**
  String get caisseSearch;

  /// No description provided for @caisseScan.
  ///
  /// In fr, this message translates to:
  /// **'Scanner un code-barres'**
  String get caisseScan;

  /// No description provided for @errorPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Erreur : {message}'**
  String errorPrefix(String message);

  /// No description provided for @caisseNoProducts.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit enregistré.\nAjoutez vos produits dans l\'onglet « Stock ».'**
  String get caisseNoProducts;

  /// No description provided for @caisseHint.
  ///
  /// In fr, this message translates to:
  /// **'Touchez un produit pour l\'ajouter • appui long : quantité'**
  String get caisseHint;

  /// No description provided for @caisseNoMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit ne correspond à votre recherche.'**
  String get caisseNoMatch;

  /// No description provided for @caisseCheckout.
  ///
  /// In fr, this message translates to:
  /// **'Encaisser {montant}'**
  String caisseCheckout(String montant);

  /// No description provided for @caisseNoName.
  ///
  /// In fr, this message translates to:
  /// **'Sans nom'**
  String get caisseNoName;

  /// No description provided for @caisseOut.
  ///
  /// In fr, this message translates to:
  /// **'Épuisé'**
  String get caisseOut;

  /// No description provided for @caissePriceNeedsPermission.
  ///
  /// In fr, this message translates to:
  /// **'Changer le prix demande l\'autorisation « Remises et retraits ».'**
  String get caissePriceNeedsPermission;

  /// No description provided for @cartTitle.
  ///
  /// In fr, this message translates to:
  /// **'Panier d\'achat'**
  String get cartTitle;

  /// No description provided for @cartEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Votre panier est vide'**
  String get cartEmpty;

  /// No description provided for @cartCount.
  ///
  /// In fr, this message translates to:
  /// **'Panier ({count} références)'**
  String cartCount(int count);

  /// No description provided for @cartClear.
  ///
  /// In fr, this message translates to:
  /// **'Vider le panier'**
  String get cartClear;

  /// No description provided for @cartNormalPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix normal : {montant}'**
  String cartNormalPrice(String montant);

  /// No description provided for @cartLoss.
  ///
  /// In fr, this message translates to:
  /// **'Vente à perte'**
  String get cartLoss;

  /// No description provided for @addTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter {nom}'**
  String addTitle(String nom);

  /// No description provided for @lossConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Le prix de {nom} est sous le prix d\'achat.\nVoulez-vous vraiment vendre à ce prix ?'**
  String lossConfirm(String nom);

  /// No description provided for @noCorrect.
  ///
  /// In fr, this message translates to:
  /// **'Non, corriger'**
  String get noCorrect;

  /// No description provided for @yesSell.
  ///
  /// In fr, this message translates to:
  /// **'Oui, vendre'**
  String get yesSell;

  /// No description provided for @stockAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Stock disponible : {count}'**
  String stockAvailable(int count);

  /// No description provided for @unitPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix unitaire ({code})'**
  String unitPrice(String code);

  /// No description provided for @discountPerPiece.
  ///
  /// In fr, this message translates to:
  /// **'Remise : {montant} par pièce'**
  String discountPerPiece(String montant);

  /// No description provided for @fixedPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix fixe (autorisation « Remises et retraits » nécessaire)'**
  String get fixedPrice;

  /// No description provided for @lossWithCost.
  ///
  /// In fr, this message translates to:
  /// **'Vente à perte ! Prix d\'achat : {montant}'**
  String lossWithCost(String montant);

  /// No description provided for @lossBelowCost.
  ///
  /// In fr, this message translates to:
  /// **'Vente à perte : ce prix est sous le prix d\'achat.'**
  String get lossBelowCost;

  /// No description provided for @qtyInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Quantité invalide'**
  String get qtyInvalid;

  /// No description provided for @maxAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Max disponible : {count}'**
  String maxAvailable(int count);

  /// No description provided for @quantity.
  ///
  /// In fr, this message translates to:
  /// **'Quantité'**
  String get quantity;

  /// No description provided for @subtotal.
  ///
  /// In fr, this message translates to:
  /// **'Sous-total :'**
  String get subtotal;

  /// No description provided for @qtyOverStock.
  ///
  /// In fr, this message translates to:
  /// **'Quantité supérieure au stock disponible ({count})'**
  String qtyOverStock(int count);

  /// No description provided for @outOfStockGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Produit en rupture de stock !'**
  String get outOfStockGeneric;

  /// No description provided for @sellAtLoss.
  ///
  /// In fr, this message translates to:
  /// **'Vendre à perte'**
  String get sellAtLoss;

  /// No description provided for @add.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get add;

  /// No description provided for @priceFor.
  ///
  /// In fr, this message translates to:
  /// **'Prix pour {nom}'**
  String priceFor(String nom);

  /// No description provided for @agreedPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix accordé (par pièce)'**
  String get agreedPrice;

  /// No description provided for @normalPriceBtn.
  ///
  /// In fr, this message translates to:
  /// **'Prix normal'**
  String get normalPriceBtn;

  /// No description provided for @validate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get validate;

  /// No description provided for @payTitle.
  ///
  /// In fr, this message translates to:
  /// **'Finaliser la vente & Règlement'**
  String get payTitle;

  /// No description provided for @payClientName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du Client'**
  String get payClientName;

  /// No description provided for @payPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone (ex: +243...)'**
  String get payPhone;

  /// No description provided for @payClientAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte client : {montant}'**
  String payClientAccount(String montant);

  /// No description provided for @payUse.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser'**
  String get payUse;

  /// No description provided for @payPaidByAccount.
  ///
  /// In fr, this message translates to:
  /// **'Payé par le compte : {montant} • Nouveau solde : {solde}'**
  String payPaidByAccount(String montant, String solde);

  /// No description provided for @payMethod.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get payMethod;

  /// No description provided for @payStatus.
  ///
  /// In fr, this message translates to:
  /// **'Statut'**
  String get payStatus;

  /// No description provided for @payCash.
  ///
  /// In fr, this message translates to:
  /// **'Cash'**
  String get payCash;

  /// No description provided for @payCard.
  ///
  /// In fr, this message translates to:
  /// **'Carte bancaire'**
  String get payCard;

  /// No description provided for @payTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Virement'**
  String get payTransfer;

  /// No description provided for @payPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payé'**
  String get payPaid;

  /// No description provided for @payDebt.
  ///
  /// In fr, this message translates to:
  /// **'Dette'**
  String get payDebt;

  /// No description provided for @payPartial.
  ///
  /// In fr, this message translates to:
  /// **'Paiement partiel'**
  String get payPartial;

  /// No description provided for @payInvoiceTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total Facture :'**
  String get payInvoiceTotal;

  /// No description provided for @payPaidByClientAccount.
  ///
  /// In fr, this message translates to:
  /// **'Payé par compte client :'**
  String get payPaidByClientAccount;

  /// No description provided for @payToCollect.
  ///
  /// In fr, this message translates to:
  /// **'À encaisser maintenant :'**
  String get payToCollect;

  /// No description provided for @payAllIn.
  ///
  /// In fr, this message translates to:
  /// **'Tout en {code}'**
  String payAllIn(String code);

  /// No description provided for @payRestIn.
  ///
  /// In fr, this message translates to:
  /// **'Reste en {code}'**
  String payRestIn(String code);

  /// No description provided for @payReceived.
  ///
  /// In fr, this message translates to:
  /// **'Montant Perçu ({code})'**
  String payReceived(String code);

  /// No description provided for @payRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Reste dû :'**
  String get payRemaining;

  /// No description provided for @payChange.
  ///
  /// In fr, this message translates to:
  /// **'Monnaie à rendre ({code}) :'**
  String payChange(String code);

  /// No description provided for @payDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Livraison'**
  String get payDelivery;

  /// No description provided for @payDeliveredNow.
  ///
  /// In fr, this message translates to:
  /// **'Livré maintenant'**
  String get payDeliveredNow;

  /// No description provided for @payDeliverLater.
  ///
  /// In fr, this message translates to:
  /// **'À livrer plus tard'**
  String get payDeliverLater;

  /// No description provided for @payPickupBefore.
  ///
  /// In fr, this message translates to:
  /// **'À retirer avant'**
  String get payPickupBefore;

  /// No description provided for @payDeadline.
  ///
  /// In fr, this message translates to:
  /// **'Date limite : {date} — le client apparaîtra dans « À livrer ».'**
  String payDeadline(String date);

  /// No description provided for @payDays.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 jour} other{{count} jours}}'**
  String payDays(int count);

  /// No description provided for @payReceiptActions.
  ///
  /// In fr, this message translates to:
  /// **'Actions pour le reçu :'**
  String get payReceiptActions;

  /// No description provided for @payPrintReceipt.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer le reçu thermique'**
  String get payPrintReceipt;

  /// No description provided for @paySendWhatsApp.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer par WhatsApp'**
  String get paySendWhatsApp;

  /// No description provided for @paySendSms.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer par SMS'**
  String get paySendSms;

  /// No description provided for @payValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider & Encaisser'**
  String get payValidate;

  /// No description provided for @payBalanceChanged.
  ///
  /// In fr, this message translates to:
  /// **'Le solde du client a changé (disponible : {montant} \$). Désactivez puis réactivez « Utiliser » pour recalculer.'**
  String payBalanceChanged(String montant);

  /// No description provided for @payNotSaved.
  ///
  /// In fr, this message translates to:
  /// **'Vente NON enregistrée'**
  String get payNotSaved;

  /// No description provided for @payDenied.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur a refusé cette vente (droits insuffisants).\n\nRien n\'a été enregistré : ni la vente, ni le stock, ni la caisse.\nNe donnez pas encore la marchandise : prévenez le responsable.\n\nCode : {code}'**
  String payDenied(String code);

  /// No description provided for @payNotSavedOther.
  ///
  /// In fr, this message translates to:
  /// **'Rien n\'a été enregistré.\n\n{detail}'**
  String payNotSavedOther(String detail);

  /// No description provided for @payUnderstood.
  ///
  /// In fr, this message translates to:
  /// **'Compris'**
  String get payUnderstood;

  /// No description provided for @paySaved.
  ///
  /// In fr, this message translates to:
  /// **'Vente enregistrée avec succès !'**
  String get paySaved;

  /// No description provided for @paySavedPickup.
  ///
  /// In fr, this message translates to:
  /// **'Vente enregistrée — à retirer avant le {date}.'**
  String paySavedPickup(String date);

  /// No description provided for @payNewBalance.
  ///
  /// In fr, this message translates to:
  /// **' Nouveau solde du client : {montant}.'**
  String payNewBalance(String montant);

  /// No description provided for @payError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la validation : {message}'**
  String payError(String message);

  /// No description provided for @debtNewClient.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle Créance Client'**
  String get debtNewClient;

  /// No description provided for @debtNewSupplier.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle Dette Fournisseur'**
  String get debtNewSupplier;

  /// No description provided for @debtClientName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du Client *'**
  String get debtClientName;

  /// No description provided for @debtSupplierName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du Fournisseur *'**
  String get debtSupplierName;

  /// No description provided for @debtInvoiceRef.
  ///
  /// In fr, this message translates to:
  /// **'N° Facture / Référence'**
  String get debtInvoiceRef;

  /// No description provided for @debtTotal.
  ///
  /// In fr, this message translates to:
  /// **'Montant Total *'**
  String get debtTotal;

  /// No description provided for @debtAlreadyPaid.
  ///
  /// In fr, this message translates to:
  /// **'Montant déjà payé (paiement partiel)'**
  String get debtAlreadyPaid;

  /// No description provided for @debtPickDueDate.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionner une date d\'échéance'**
  String get debtPickDueDate;

  /// No description provided for @debtDueDate.
  ///
  /// In fr, this message translates to:
  /// **'Échéance : {date}'**
  String debtDueDate(String date);

  /// No description provided for @debtNote.
  ///
  /// In fr, this message translates to:
  /// **'Motif (facultatif)'**
  String get debtNote;

  /// No description provided for @debtPaidOverTotal.
  ///
  /// In fr, this message translates to:
  /// **'Le montant déjà payé dépasse le montant total.'**
  String get debtPaidOverTotal;

  /// No description provided for @debtPaymentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Règlement : {nom}'**
  String debtPaymentTitle(String nom);

  /// No description provided for @debtInvoiceNo.
  ///
  /// In fr, this message translates to:
  /// **'Facture N° : {numero}'**
  String debtInvoiceNo(String numero);

  /// No description provided for @debtRemainingNow.
  ///
  /// In fr, this message translates to:
  /// **'Reste à payer actuel : {montant}'**
  String debtRemainingNow(String montant);

  /// No description provided for @debtPaymentAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant du Règlement'**
  String get debtPaymentAmount;

  /// No description provided for @debtHelperSurplus.
  ///
  /// In fr, this message translates to:
  /// **'Reste : {montant}. Un surplus peut aller sur son compte client.'**
  String debtHelperSurplus(String montant);

  /// No description provided for @debtMax.
  ///
  /// In fr, this message translates to:
  /// **'Maximum : {montant}'**
  String debtMax(String montant);

  /// No description provided for @debtPaymentMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode de paiement'**
  String get debtPaymentMode;

  /// No description provided for @debtCashDesk.
  ///
  /// In fr, this message translates to:
  /// **'Espèces (Caisse)'**
  String get debtCashDesk;

  /// No description provided for @debtCheck.
  ///
  /// In fr, this message translates to:
  /// **'Chèque'**
  String get debtCheck;

  /// No description provided for @debtEnterAmount.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez un montant.'**
  String get debtEnterAmount;

  /// No description provided for @debtTooHighNoPhone.
  ///
  /// In fr, this message translates to:
  /// **'Trop élevé. Maximum : {montant} (client sans numéro : pas de compte client)'**
  String debtTooHighNoPhone(String montant);

  /// No description provided for @debtTooHigh.
  ///
  /// In fr, this message translates to:
  /// **'Trop élevé. Maximum : {montant}'**
  String debtTooHigh(String montant);

  /// No description provided for @debtGivesMore.
  ///
  /// In fr, this message translates to:
  /// **'Le client donne plus'**
  String get debtGivesMore;

  /// No description provided for @debtSurplusQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Dette : {dette}\nDonné : {donne}\n\nMettre {surplus} sur le compte client de {nom} ?\nIl pourra s\'en servir pour ses prochains achats.'**
  String debtSurplusQuestion(
      String dette, String donne, String surplus, String nom);

  /// No description provided for @debtYesAccount.
  ///
  /// In fr, this message translates to:
  /// **'Oui, sur son compte'**
  String get debtYesAccount;

  /// No description provided for @debtSettled.
  ///
  /// In fr, this message translates to:
  /// **'Dette soldée. {montant} mis sur le compte de {nom}.'**
  String debtSettled(String montant, String nom);

  /// No description provided for @debtPendingNet.
  ///
  /// In fr, this message translates to:
  /// **' (envoi dès le retour d\'internet)'**
  String get debtPendingNet;

  /// No description provided for @debtPaymentSaved.
  ///
  /// In fr, this message translates to:
  /// **'Règlement de {montant} enregistré.'**
  String debtPaymentSaved(String montant);

  /// No description provided for @debtValidatePayment.
  ///
  /// In fr, this message translates to:
  /// **'Valider le Règlement'**
  String get debtValidatePayment;

  /// No description provided for @debtScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créances & Dettes'**
  String get debtScreenTitle;

  /// No description provided for @debtExport.
  ///
  /// In fr, this message translates to:
  /// **'Exporter'**
  String get debtExport;

  /// No description provided for @debtExportExcel.
  ///
  /// In fr, this message translates to:
  /// **'Exporter vers Excel'**
  String get debtExportExcel;

  /// No description provided for @debtPrintPdf.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer / PDF'**
  String get debtPrintPdf;

  /// No description provided for @debtTabClients.
  ///
  /// In fr, this message translates to:
  /// **'Clients'**
  String get debtTabClients;

  /// No description provided for @debtTabSuppliers.
  ///
  /// In fr, this message translates to:
  /// **'Fournisseurs'**
  String get debtTabSuppliers;

  /// No description provided for @debtLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de chargement : {message}'**
  String debtLoadError(String message);

  /// No description provided for @debtAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une dette'**
  String get debtAdd;

  /// No description provided for @ageToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get ageToday;

  /// No description provided for @ageYesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get ageYesterday;

  /// No description provided for @ageDays.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {count} jours'**
  String ageDays(int count);

  /// No description provided for @ageMonths.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Il y a 1 mois} other{Il y a {count} mois}}'**
  String ageMonths(int count);

  /// No description provided for @whatsAppError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir WhatsApp sur cet appareil.'**
  String get whatsAppError;

  /// No description provided for @debtEmptyClients.
  ///
  /// In fr, this message translates to:
  /// **'Aucune créance client'**
  String get debtEmptyClients;

  /// No description provided for @debtEmptySuppliers.
  ///
  /// In fr, this message translates to:
  /// **'Aucune dette fournisseur'**
  String get debtEmptySuppliers;

  /// No description provided for @debtEmptyClientsHint.
  ///
  /// In fr, this message translates to:
  /// **'Les ventes à crédit ou partielles apparaîtront ici automatiquement.'**
  String get debtEmptyClientsHint;

  /// No description provided for @debtEmptySuppliersHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez ici ce que vous devez à vos fournisseurs avec le bouton « Ajouter une dette ».'**
  String get debtEmptySuppliersHint;

  /// No description provided for @noResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get noResults;

  /// No description provided for @noResultsHint.
  ///
  /// In fr, this message translates to:
  /// **'Essayez un autre filtre ou une autre recherche.'**
  String get noResultsHint;

  /// No description provided for @debtToCollect.
  ///
  /// In fr, this message translates to:
  /// **'À RECOUVRER (CLIENTS)'**
  String get debtToCollect;

  /// No description provided for @debtToPay.
  ///
  /// In fr, this message translates to:
  /// **'À PAYER (FOURNISSEURS)'**
  String get debtToPay;

  /// No description provided for @debtOpenFiles.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{dossier ouvert} other{dossiers ouverts}}'**
  String debtOpenFiles(int count);

  /// No description provided for @debtClientsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{client} other{clients}}'**
  String debtClientsCount(int count);

  /// No description provided for @debtSuppliersCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{fournisseur} other{fournisseurs}}'**
  String debtSuppliersCount(int count);

  /// No description provided for @debtLateCount.
  ///
  /// In fr, this message translates to:
  /// **'en retard ({count})'**
  String debtLateCount(int count);

  /// No description provided for @debtSearchClients.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un client, une facture, un téléphone…'**
  String get debtSearchClients;

  /// No description provided for @debtSearchSuppliers.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un fournisseur, une facture…'**
  String get debtSearchSuppliers;

  /// No description provided for @filterOngoing.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get filterOngoing;

  /// No description provided for @filterRecent.
  ///
  /// In fr, this message translates to:
  /// **'Récentes (< 30 j)'**
  String get filterRecent;

  /// No description provided for @filterLate.
  ///
  /// In fr, this message translates to:
  /// **'En retard'**
  String get filterLate;

  /// No description provided for @filterPartial.
  ///
  /// In fr, this message translates to:
  /// **'Partielles'**
  String get filterPartial;

  /// No description provided for @filterSettled.
  ///
  /// In fr, this message translates to:
  /// **'Soldées'**
  String get filterSettled;

  /// No description provided for @statusSettled.
  ///
  /// In fr, this message translates to:
  /// **'Soldée'**
  String get statusSettled;

  /// No description provided for @statusPartial.
  ///
  /// In fr, this message translates to:
  /// **'Partiel'**
  String get statusPartial;

  /// No description provided for @statusUnpaid.
  ///
  /// In fr, this message translates to:
  /// **'Non payée'**
  String get statusUnpaid;

  /// No description provided for @invoiceShort.
  ///
  /// In fr, this message translates to:
  /// **'Fact. {numero}'**
  String invoiceShort(String numero);

  /// No description provided for @paidOf.
  ///
  /// In fr, this message translates to:
  /// **'Payé {paye} sur {total}'**
  String paidOf(String paye, String total);

  /// No description provided for @lastPayment.
  ///
  /// In fr, this message translates to:
  /// **'Dernier paiement {date}'**
  String lastPayment(String date);

  /// No description provided for @remind.
  ///
  /// In fr, this message translates to:
  /// **'Relancer'**
  String get remind;

  /// No description provided for @message.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @collect.
  ///
  /// In fr, this message translates to:
  /// **'Encaisser'**
  String get collect;

  /// No description provided for @pay.
  ///
  /// In fr, this message translates to:
  /// **'Payer'**
  String get pay;

  /// No description provided for @printFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impression impossible : {message}'**
  String printFailed(String message);

  /// No description provided for @printerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Imprimante'**
  String get printerTitle;

  /// No description provided for @printerPhoneOnly.
  ///
  /// In fr, this message translates to:
  /// **'Réglages de ce téléphone seulement'**
  String get printerPhoneOnly;

  /// No description provided for @printerPaperWidth.
  ///
  /// In fr, this message translates to:
  /// **'Largeur du papier'**
  String get printerPaperWidth;

  /// No description provided for @printer58.
  ///
  /// In fr, this message translates to:
  /// **'58 mm (petite)'**
  String get printer58;

  /// No description provided for @printer80.
  ///
  /// In fr, this message translates to:
  /// **'80 mm (grande)'**
  String get printer80;

  /// No description provided for @printerAfterSale.
  ///
  /// In fr, this message translates to:
  /// **'Après une vente, le reçu…'**
  String get printerAfterSale;

  /// No description provided for @printerPrints.
  ///
  /// In fr, this message translates to:
  /// **'S\'imprime'**
  String get printerPrints;

  /// No description provided for @printerPrintsHint.
  ///
  /// In fr, this message translates to:
  /// **'Fenêtre d\'impression d\'Android (imprimante installée sur le téléphone)'**
  String get printerPrintsHint;

  /// No description provided for @printerPdf.
  ///
  /// In fr, this message translates to:
  /// **'Est envoyé en PDF'**
  String get printerPdf;

  /// No description provided for @printerPdfHint.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp, Bluetooth, e-mail… (quand il n\'y a pas d\'imprimante)'**
  String get printerPdfHint;

  /// No description provided for @printerTest.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer un reçu d\'essai'**
  String get printerTest;

  /// No description provided for @crashTest.
  ///
  /// In fr, this message translates to:
  /// **'Tester les rapports d\'erreurs'**
  String get crashTest;

  /// No description provided for @crashDebugOnly.
  ///
  /// In fr, this message translates to:
  /// **'Les rapports ne partent que depuis l\'APK (pas au câble).'**
  String get crashDebugOnly;

  /// No description provided for @crashSent.
  ///
  /// In fr, this message translates to:
  /// **'Rapport de test envoyé. Il apparaît dans Firebase sous quelques minutes.'**
  String get crashSent;

  /// No description provided for @guideTitle.
  ///
  /// In fr, this message translates to:
  /// **'Guide d\'utilisation'**
  String get guideTitle;

  /// No description provided for @guideSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Comment vendre, encaisser une dette, imprimer…'**
  String get guideSubtitle;

  /// No description provided for @guideSearch.
  ///
  /// In fr, this message translates to:
  /// **'Chercher : dette, taux, imprimer…'**
  String get guideSearch;

  /// No description provided for @guideNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Rien trouvé pour « {mot} ».'**
  String guideNotFound(String mot);

  /// No description provided for @guideOwnerOnly.
  ///
  /// In fr, this message translates to:
  /// **'Patron / gérant'**
  String get guideOwnerOnly;

  /// No description provided for @stockDeleted.
  ///
  /// In fr, this message translates to:
  /// **'« {nom} » supprimé.'**
  String stockDeleted(String nom);

  /// No description provided for @stockDeletedOffline.
  ///
  /// In fr, this message translates to:
  /// **'« {nom} » supprimé sur le téléphone. Envoi dès le retour d\'internet.'**
  String stockDeletedOffline(String nom);

  /// No description provided for @stockDeleteError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la suppression : {message}'**
  String stockDeleteError(String message);

  /// No description provided for @stockAnalyzing.
  ///
  /// In fr, this message translates to:
  /// **'Analyse...'**
  String get stockAnalyzing;

  /// No description provided for @stockImported.
  ///
  /// In fr, this message translates to:
  /// **'{count} produit(s) importé(s) ou mis à jour avec succès !'**
  String stockImported(int count);

  /// No description provided for @stockImportError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur d\'importation : {message}'**
  String stockImportError(String message);

  /// No description provided for @stockConnected.
  ///
  /// In fr, this message translates to:
  /// **'Connecté: {nom}'**
  String stockConnected(String nom);

  /// No description provided for @stockImportTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Importer Excel / CSV / Packing List'**
  String get stockImportTooltip;

  /// No description provided for @myAccount.
  ///
  /// In fr, this message translates to:
  /// **'Mon compte'**
  String get myAccount;

  /// No description provided for @changePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer mon mot de passe'**
  String get changePassword;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get logout;

  /// No description provided for @stockNoProduct.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit trouvé.'**
  String get stockNoProduct;

  /// No description provided for @stockProducts.
  ///
  /// In fr, this message translates to:
  /// **'Produits'**
  String get stockProducts;

  /// No description provided for @stockValue.
  ///
  /// In fr, this message translates to:
  /// **'Valeur Stock'**
  String get stockValue;

  /// No description provided for @stockCannotDelete.
  ///
  /// In fr, this message translates to:
  /// **'Suppression impossible'**
  String get stockCannotDelete;

  /// No description provided for @stockCannotDeleteMsg.
  ///
  /// In fr, this message translates to:
  /// **'« {nom} » a encore {count} article(s) en stock.\n\nMettez d\'abord le stock à 0 (inventaire ou perte), pour que la perte reste visible dans les comptes.'**
  String stockCannotDeleteMsg(String nom, int count);

  /// No description provided for @stockDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le produit'**
  String get stockDeleteTitle;

  /// No description provided for @stockDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer « {nom} » ?\n\nCette action est définitive.'**
  String stockDeleteConfirm(String nom);

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// No description provided for @stockNewProduct.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau Produit'**
  String get stockNewProduct;

  /// No description provided for @stockQty.
  ///
  /// In fr, this message translates to:
  /// **'Stock: {count}'**
  String stockQty(int count);

  /// No description provided for @stockAlert.
  ///
  /// In fr, this message translates to:
  /// **'Alerte stock'**
  String get stockAlert;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @prodDefaultName.
  ///
  /// In fr, this message translates to:
  /// **'Produit sans nom'**
  String get prodDefaultName;

  /// No description provided for @prodBarcodeUsed.
  ///
  /// In fr, this message translates to:
  /// **'Code-barres déjà utilisé'**
  String get prodBarcodeUsed;

  /// No description provided for @prodBarcodeUsedMsg.
  ///
  /// In fr, this message translates to:
  /// **'Ce code appartient déjà à :\n\n« {nom} »\nStock : {stock}  •  Prix : {prix} \$\n\nVoulez-vous ouvrir ce produit pour le modifier (par exemple ajouter du stock) ?'**
  String prodBarcodeUsedMsg(String nom, String stock, String prix);

  /// No description provided for @prodOpenThis.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir ce produit'**
  String get prodOpenThis;

  /// No description provided for @prodNoCompany.
  ///
  /// In fr, this message translates to:
  /// **'Entreprise introuvable. Déconnectez-vous puis reconnectez-vous.'**
  String get prodNoCompany;

  /// No description provided for @prodSavedOffline.
  ///
  /// In fr, this message translates to:
  /// **'Enregistré sur le téléphone. Il sera envoyé dès que internet revient.'**
  String get prodSavedOffline;

  /// No description provided for @prodUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Produit mis à jour avec succès !'**
  String get prodUpdated;

  /// No description provided for @prodAdded.
  ///
  /// In fr, this message translates to:
  /// **'Produit ajouté avec succès !'**
  String get prodAdded;

  /// No description provided for @prodSaveError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'enregistrement : {message}'**
  String prodSaveError(String message);

  /// No description provided for @prodEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le produit'**
  String get prodEditTitle;

  /// No description provided for @prodImportPacking.
  ///
  /// In fr, this message translates to:
  /// **'Importer Packing List (Excel / CSV)'**
  String get prodImportPacking;

  /// No description provided for @prodOrManual.
  ///
  /// In fr, this message translates to:
  /// **'OU SAISIE MANUELLE'**
  String get prodOrManual;

  /// No description provided for @prodImageUrl.
  ///
  /// In fr, this message translates to:
  /// **'URL de l\'image'**
  String get prodImageUrl;

  /// No description provided for @prodImageUrlOpt.
  ///
  /// In fr, this message translates to:
  /// **'URL de l\'image (optionnel)'**
  String get prodImageUrlOpt;

  /// No description provided for @prodName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du produit *'**
  String get prodName;

  /// No description provided for @prodNameHint.
  ///
  /// In fr, this message translates to:
  /// **'ex: T-Shirt Coton'**
  String get prodNameHint;

  /// No description provided for @prodNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nom obligatoire'**
  String get prodNameRequired;

  /// No description provided for @prodBarcode.
  ///
  /// In fr, this message translates to:
  /// **'Code-barres'**
  String get prodBarcode;

  /// No description provided for @prodBarcodeHint.
  ///
  /// In fr, this message translates to:
  /// **'Scanner / Saisir'**
  String get prodBarcodeHint;

  /// No description provided for @prodCategory.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get prodCategory;

  /// No description provided for @prodBuyPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix d\'achat (\$)'**
  String get prodBuyPrice;

  /// No description provided for @prodInvalidPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix invalide'**
  String get prodInvalidPrice;

  /// No description provided for @prodSellPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix vente (\$)*'**
  String get prodSellPrice;

  /// No description provided for @prodPriceRequired.
  ///
  /// In fr, this message translates to:
  /// **'Prix requis'**
  String get prodPriceRequired;

  /// No description provided for @prodStock.
  ///
  /// In fr, this message translates to:
  /// **'Stock *'**
  String get prodStock;

  /// No description provided for @prodInitialStock.
  ///
  /// In fr, this message translates to:
  /// **'Stock initial *'**
  String get prodInitialStock;

  /// No description provided for @prodStockRequired.
  ///
  /// In fr, this message translates to:
  /// **'Stock requis'**
  String get prodStockRequired;

  /// No description provided for @prodWholeNumber.
  ///
  /// In fr, this message translates to:
  /// **'Nombre entier'**
  String get prodWholeNumber;

  /// No description provided for @prodAlertLevel.
  ///
  /// In fr, this message translates to:
  /// **'Seuil d\'alerte'**
  String get prodAlertLevel;

  /// No description provided for @prodSaving.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement...'**
  String get prodSaving;

  /// No description provided for @prodUpdate.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour'**
  String get prodUpdate;

  /// No description provided for @prodSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer le produit'**
  String get prodSave;

  /// No description provided for @msgLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue du message'**
  String get msgLanguage;

  /// No description provided for @sumDays.
  ///
  /// In fr, this message translates to:
  /// **'lundi,mardi,mercredi,jeudi,vendredi,samedi,dimanche'**
  String get sumDays;

  /// No description provided for @sumAllShops.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les boutiques'**
  String get sumAllShops;

  /// No description provided for @sumSales.
  ///
  /// In fr, this message translates to:
  /// **'Ventes : {count} pour {montant}'**
  String sumSales(int count, String montant);

  /// No description provided for @sumCollected.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé : {montant}'**
  String sumCollected(String montant);

  /// No description provided for @sumCredit.
  ///
  /// In fr, this message translates to:
  /// **'Crédit : {montant}'**
  String sumCredit(String montant);

  /// No description provided for @sumExpenses.
  ///
  /// In fr, this message translates to:
  /// **'Dépenses : {montant}'**
  String sumExpenses(String montant);

  /// No description provided for @sumCash.
  ///
  /// In fr, this message translates to:
  /// **'💵 Argent en caisse : {montant}'**
  String sumCash(String montant);

  /// No description provided for @sumProfit.
  ///
  /// In fr, this message translates to:
  /// **'📈 Bénéfice : {montant}'**
  String sumProfit(String montant);

  /// No description provided for @sumRate.
  ///
  /// In fr, this message translates to:
  /// **'Taux : 1 \$ = {taux} FC'**
  String sumRate(String taux);

  /// No description provided for @sumSentBy.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé par {nom} — Nguli'**
  String sumSentBy(String nom);

  /// No description provided for @logoutQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter ?'**
  String get logoutQuestion;

  /// No description provided for @logoutWarning.
  ///
  /// In fr, this message translates to:
  /// **'Vous devrez vous reconnecter avec votre e-mail et votre mot de passe.'**
  String get logoutWarning;

  /// No description provided for @exportDone.
  ///
  /// In fr, this message translates to:
  /// **'Exportation Excel terminée avec succès !'**
  String get exportDone;

  /// No description provided for @exportError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur d\'exportation : {message}'**
  String exportError(String message);

  /// No description provided for @attention.
  ///
  /// In fr, this message translates to:
  /// **'Attention'**
  String get attention;

  /// No description provided for @mergeConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment fusionner les produits en double ? Cette action est irréversible.'**
  String get mergeConfirm;

  /// No description provided for @mergeDone.
  ///
  /// In fr, this message translates to:
  /// **'Nettoyage des doublons terminé avec succès !'**
  String get mergeDone;

  /// No description provided for @confirmBtn.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirmBtn;

  /// No description provided for @backfillTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rattraper le coût des anciennes ventes'**
  String get backfillTitle;

  /// No description provided for @backfillExplain.
  ///
  /// In fr, this message translates to:
  /// **'Les anciennes ventes qui n\'ont pas encore d\'écriture « Sortie de stock » vont en recevoir une, à leur date d\'origine.\n\nLe coût est calculé avec le prix d\'achat ACTUEL de chaque produit.\n\nVous pouvez relancer cette opération sans risque : une vente n\'est jamais comptée deux fois.'**
  String get backfillExplain;

  /// No description provided for @launch.
  ///
  /// In fr, this message translates to:
  /// **'Lancer'**
  String get launch;

  /// No description provided for @backfillRunning.
  ///
  /// In fr, this message translates to:
  /// **'Rattrapage en cours…'**
  String get backfillRunning;

  /// No description provided for @backfillNothing.
  ///
  /// In fr, this message translates to:
  /// **'Rien à rattraper'**
  String get backfillNothing;

  /// No description provided for @backfillDone.
  ///
  /// In fr, this message translates to:
  /// **'Rattrapage terminé'**
  String get backfillDone;

  /// No description provided for @backfillAllDone.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les ventes ({count}) ont déjà leur écriture « Sortie de stock ».'**
  String backfillAllDone(String count);

  /// No description provided for @backfillResult.
  ///
  /// In fr, this message translates to:
  /// **'{nb} vente(s) rattrapée(s) sur {total}.\n\nCoût des marchandises ajouté : {cout} \$'**
  String backfillResult(String nb, String total, String cout);

  /// No description provided for @backfillNoPrice.
  ///
  /// In fr, this message translates to:
  /// **'⚠️ {count} article(s) sans prix d\'achat : leur coût est compté à 0. Complétez leur prix d\'achat puis relancez.'**
  String backfillNoPrice(String count);

  /// No description provided for @backfillOffline.
  ///
  /// In fr, this message translates to:
  /// **'Enregistré sur le téléphone : l\'envoi se fera au retour d\'internet.'**
  String get backfillOffline;

  /// No description provided for @error.
  ///
  /// In fr, this message translates to:
  /// **'Erreur'**
  String get error;

  /// No description provided for @backfillFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le rattrapage n\'a pas pu se faire : {message}'**
  String backfillFailed(String message);

  /// No description provided for @maintTitle.
  ///
  /// In fr, this message translates to:
  /// **'Maintenance & Base de données'**
  String get maintTitle;

  /// No description provided for @shopTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes boutiques'**
  String get shopTitle;

  /// No description provided for @shopCardSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer et gérer vos points de vente'**
  String get shopCardSubtitle;

  /// No description provided for @shopNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle boutique'**
  String get shopNew;

  /// No description provided for @shopEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la boutique'**
  String get shopEditTitle;

  /// No description provided for @shopNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la boutique *'**
  String get shopNameLabel;

  /// No description provided for @shopNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : Boutique Birere'**
  String get shopNameHint;

  /// No description provided for @shopNameError.
  ///
  /// In fr, this message translates to:
  /// **'Entrez un nom (2 lettres minimum)'**
  String get shopNameError;

  /// No description provided for @shopAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse (facultatif)'**
  String get shopAddress;

  /// No description provided for @shopPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone (facultatif)'**
  String get shopPhone;

  /// No description provided for @shopCreated.
  ///
  /// In fr, this message translates to:
  /// **'Boutique « {nom} » créée'**
  String shopCreated(String nom);

  /// No description provided for @shopUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Boutique modifiée'**
  String get shopUpdated;

  /// No description provided for @shopReactivated.
  ///
  /// In fr, this message translates to:
  /// **'« {nom} » réactivée'**
  String shopReactivated(String nom);

  /// No description provided for @shopDeactivated.
  ///
  /// In fr, this message translates to:
  /// **'« {nom} » désactivée'**
  String shopDeactivated(String nom);

  /// No description provided for @shopTransfersTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Transferts de stock'**
  String get shopTransfersTooltip;

  /// No description provided for @shopLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les boutiques : {message}'**
  String shopLoadError(String message);

  /// No description provided for @shopInfo.
  ///
  /// In fr, this message translates to:
  /// **'Stock de la boutique principale = stock total − stock des autres boutiques. Utilisez « Transférer du stock » pour approvisionner une boutique, et « Prix par boutique » pour adapter les prix à chaque marché.'**
  String get shopInfo;

  /// No description provided for @shopTransferTitle.
  ///
  /// In fr, this message translates to:
  /// **'Transférer du stock'**
  String get shopTransferTitle;

  /// No description provided for @shopTransferSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer de la marchandise d\'une boutique à l\'autre'**
  String get shopTransferSubtitle;

  /// No description provided for @shopPricesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Prix par boutique'**
  String get shopPricesTitle;

  /// No description provided for @shopPricesSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Adapter les prix de vente au marché de chaque boutique'**
  String get shopPricesSubtitle;

  /// No description provided for @shopMainBadge.
  ///
  /// In fr, this message translates to:
  /// **'Principale'**
  String get shopMainBadge;

  /// No description provided for @shopDisabledBadge.
  ///
  /// In fr, this message translates to:
  /// **'Désactivée'**
  String get shopDisabledBadge;

  /// No description provided for @shopNoAddress.
  ///
  /// In fr, this message translates to:
  /// **'Aucune adresse'**
  String get shopNoAddress;

  /// No description provided for @shopDeactivate.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver'**
  String get shopDeactivate;

  /// No description provided for @shopReactivate.
  ///
  /// In fr, this message translates to:
  /// **'Réactiver'**
  String get shopReactivate;

  /// No description provided for @teamTitle.
  ///
  /// In fr, this message translates to:
  /// **'Gestion de l\'équipe'**
  String get teamTitle;

  /// No description provided for @teamOwnerOnly.
  ///
  /// In fr, this message translates to:
  /// **'Accès réservé au propriétaire de la boutique.'**
  String get teamOwnerOnly;

  /// No description provided for @teamNoMembers.
  ///
  /// In fr, this message translates to:
  /// **'Aucun employé pour l\'instant.\nAppuyez sur « Nouveau membre » pour créer le compte d\'un caissier ou d\'un gérant.'**
  String get teamNoMembers;

  /// No description provided for @teamNewMember.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau membre'**
  String get teamNewMember;

  /// No description provided for @teamAccountCreated.
  ///
  /// In fr, this message translates to:
  /// **'Compte créé'**
  String get teamAccountCreated;

  /// No description provided for @teamGiveInfo.
  ///
  /// In fr, this message translates to:
  /// **'Donnez ces informations à {nom} :'**
  String teamGiveInfo(String nom);

  /// No description provided for @teamLogin.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant'**
  String get teamLogin;

  /// No description provided for @teamPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get teamPassword;

  /// No description provided for @teamNoteNow.
  ///
  /// In fr, this message translates to:
  /// **'Notez-les maintenant : le mot de passe ne sera plus affiché.'**
  String get teamNoteNow;

  /// No description provided for @teamCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get teamCopy;

  /// No description provided for @teamCopied.
  ///
  /// In fr, this message translates to:
  /// **'Copié !'**
  String get teamCopied;

  /// No description provided for @teamFullName.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get teamFullName;

  /// No description provided for @teamNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nom obligatoire'**
  String get teamNameRequired;

  /// No description provided for @teamLoginLabel.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant (ex : grace)'**
  String get teamLoginLabel;

  /// No description provided for @teamLoginPreview.
  ///
  /// In fr, this message translates to:
  /// **'Connexion : {login}'**
  String teamLoginPreview(String login);

  /// No description provided for @teamLoginMin.
  ///
  /// In fr, this message translates to:
  /// **'3 lettres ou chiffres minimum'**
  String get teamLoginMin;

  /// No description provided for @teamPasswordMin.
  ///
  /// In fr, this message translates to:
  /// **'6 caractères minimum'**
  String get teamPasswordMin;

  /// No description provided for @teamRole.
  ///
  /// In fr, this message translates to:
  /// **'Rôle'**
  String get teamRole;

  /// No description provided for @teamRoleLabel.
  ///
  /// In fr, this message translates to:
  /// **'Rôle :'**
  String get teamRoleLabel;

  /// No description provided for @roleOwner.
  ///
  /// In fr, this message translates to:
  /// **'Propriétaire'**
  String get roleOwner;

  /// No description provided for @roleManager.
  ///
  /// In fr, this message translates to:
  /// **'Gérant'**
  String get roleManager;

  /// No description provided for @roleCashier.
  ///
  /// In fr, this message translates to:
  /// **'Caissier'**
  String get roleCashier;

  /// No description provided for @teamManagerInfo.
  ///
  /// In fr, this message translates to:
  /// **'Un gérant a toutes les autorisations par défaut. Vous pourrez en retirer ensuite.'**
  String get teamManagerInfo;

  /// No description provided for @teamCashierInfo.
  ///
  /// In fr, this message translates to:
  /// **'Un caissier n\'a aucune autorisation spéciale par défaut. Vous pourrez en donner ensuite.'**
  String get teamCashierInfo;

  /// No description provided for @teamCreateAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer le compte'**
  String get teamCreateAccount;

  /// No description provided for @teamYou.
  ///
  /// In fr, this message translates to:
  /// **'{nom} (vous)'**
  String teamYou(String nom);

  /// No description provided for @teamOwnerAll.
  ///
  /// In fr, this message translates to:
  /// **'Le propriétaire a tous les droits.'**
  String get teamOwnerAll;

  /// No description provided for @teamRoleChanged.
  ///
  /// In fr, this message translates to:
  /// **'Rôle modifié'**
  String get teamRoleChanged;

  /// No description provided for @teamActive.
  ///
  /// In fr, this message translates to:
  /// **'Accès actif (désactivez pour suspendre)'**
  String get teamActive;

  /// No description provided for @teamCanLogin.
  ///
  /// In fr, this message translates to:
  /// **'Peut se connecter'**
  String get teamCanLogin;

  /// No description provided for @teamDisabledInfo.
  ///
  /// In fr, this message translates to:
  /// **'Suspendu : ne peut plus travailler, réactivable à tout moment'**
  String get teamDisabledInfo;

  /// No description provided for @teamReactivated.
  ///
  /// In fr, this message translates to:
  /// **'Accès réactivé'**
  String get teamReactivated;

  /// No description provided for @teamDeactivated.
  ///
  /// In fr, this message translates to:
  /// **'Employé suspendu'**
  String get teamDeactivated;

  /// No description provided for @teamPermissions.
  ///
  /// In fr, this message translates to:
  /// **'Autorisations ({count}/{total})'**
  String teamPermissions(int count, int total);

  /// No description provided for @teamManagerDefault.
  ///
  /// In fr, this message translates to:
  /// **'Par défaut pour un gérant : tout est autorisé'**
  String get teamManagerDefault;

  /// No description provided for @teamCashierDefault.
  ///
  /// In fr, this message translates to:
  /// **'Par défaut pour un caissier : rien de spécial'**
  String get teamCashierDefault;

  /// No description provided for @teamPermGranted.
  ///
  /// In fr, this message translates to:
  /// **'« {perm} » autorisé pour {nom}'**
  String teamPermGranted(String perm, String nom);

  /// No description provided for @teamPermRemoved.
  ///
  /// In fr, this message translates to:
  /// **'« {perm} » retiré à {nom}'**
  String teamPermRemoved(String perm, String nom);

  /// No description provided for @permFinances.
  ///
  /// In fr, this message translates to:
  /// **'Voir les finances'**
  String get permFinances;

  /// No description provided for @permFinancesDesc.
  ///
  /// In fr, this message translates to:
  /// **'P&L, comptabilité, prix d\'achat et marges.'**
  String get permFinancesDesc;

  /// No description provided for @permReturns.
  ///
  /// In fr, this message translates to:
  /// **'Retours et annulations'**
  String get permReturns;

  /// No description provided for @permReturnsDesc.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer un retour ou annuler une vente non retirée.'**
  String get permReturnsDesc;

  /// No description provided for @permStock.
  ///
  /// In fr, this message translates to:
  /// **'Gérer le stock'**
  String get permStock;

  /// No description provided for @permStockDesc.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter, modifier, supprimer des produits, importer un fichier.'**
  String get permStockDesc;

  /// No description provided for @permDiscounts.
  ///
  /// In fr, this message translates to:
  /// **'Remises et retraits'**
  String get permDiscounts;

  /// No description provided for @permDiscountsDesc.
  ///
  /// In fr, this message translates to:
  /// **'Changer les prix à la caisse et retirer de l\'argent d\'un compte client.'**
  String get permDiscountsDesc;

  /// No description provided for @permMaintenance.
  ///
  /// In fr, this message translates to:
  /// **'Maintenance des données'**
  String get permMaintenance;

  /// No description provided for @permMaintenanceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres : rattraper les coûts, fusionner les doublons.'**
  String get permMaintenanceDesc;

  /// No description provided for @histTitle.
  ///
  /// In fr, this message translates to:
  /// **'Historique des ventes'**
  String get histTitle;

  /// No description provided for @histSearch.
  ///
  /// In fr, this message translates to:
  /// **'Client, téléphone ou n° de facture…'**
  String get histSearch;

  /// No description provided for @histToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get histToday;

  /// No description provided for @hist7Days.
  ///
  /// In fr, this message translates to:
  /// **'7 jours'**
  String get hist7Days;

  /// No description provided for @hist30Days.
  ///
  /// In fr, this message translates to:
  /// **'30 jours'**
  String get hist30Days;

  /// No description provided for @histAllTime.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get histAllTime;

  /// No description provided for @histLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de chargement : {message}'**
  String histLoadError(String message);

  /// No description provided for @histSalesOf.
  ///
  /// In fr, this message translates to:
  /// **'Ventes de {nom}'**
  String histSalesOf(String nom);

  /// No description provided for @histTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get histTotal;

  /// No description provided for @histRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Reste'**
  String get histRemaining;

  /// No description provided for @histNoResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucune vente pour cette recherche.'**
  String get histNoResult;

  /// No description provided for @histPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payé'**
  String get histPaid;

  /// No description provided for @histPartial.
  ///
  /// In fr, this message translates to:
  /// **'Partiel'**
  String get histPartial;

  /// No description provided for @histDebt.
  ///
  /// In fr, this message translates to:
  /// **'Dette'**
  String get histDebt;

  /// No description provided for @histCancelledSale.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get histCancelledSale;

  /// No description provided for @histToDeliver.
  ///
  /// In fr, this message translates to:
  /// **'À livrer'**
  String get histToDeliver;

  /// No description provided for @histDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livré'**
  String get histDelivered;

  /// No description provided for @histPartialCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annulation partielle'**
  String get histPartialCancel;

  /// No description provided for @histFullReturn.
  ///
  /// In fr, this message translates to:
  /// **'Retour total'**
  String get histFullReturn;

  /// No description provided for @histPartialReturn.
  ///
  /// In fr, this message translates to:
  /// **'Retour partiel'**
  String get histPartialReturn;

  /// No description provided for @histInvoice.
  ///
  /// In fr, this message translates to:
  /// **'Facture {numero}'**
  String histInvoice(String numero);

  /// No description provided for @histPrint.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer'**
  String get histPrint;

  /// No description provided for @histShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager (WhatsApp, e-mail…)'**
  String get histShare;

  /// No description provided for @histInvoiceError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de créer la facture : {message}'**
  String histInvoiceError(String message);

  /// No description provided for @histDeliveredOn.
  ///
  /// In fr, this message translates to:
  /// **'Livré le {date}'**
  String histDeliveredOn(String date);

  /// No description provided for @histItems.
  ///
  /// In fr, this message translates to:
  /// **'Articles'**
  String get histItems;

  /// No description provided for @histReturnedQty.
  ///
  /// In fr, this message translates to:
  /// **'↩ {count} retourné(s)'**
  String histReturnedQty(int count);

  /// No description provided for @histCancelledQty.
  ///
  /// In fr, this message translates to:
  /// **'✕ {count} annulé(s)'**
  String histCancelledQty(int count);

  /// No description provided for @histReturned.
  ///
  /// In fr, this message translates to:
  /// **'Retourné'**
  String get histReturned;

  /// No description provided for @histCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get histCancelled;

  /// No description provided for @histNetTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total net'**
  String get histNetTotal;

  /// No description provided for @histToPay.
  ///
  /// In fr, this message translates to:
  /// **'Reste à payer'**
  String get histToPay;

  /// No description provided for @histMethod.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get histMethod;

  /// No description provided for @histSoldBy.
  ///
  /// In fr, this message translates to:
  /// **'Vendu par'**
  String get histSoldBy;

  /// No description provided for @histDeliveredBy.
  ///
  /// In fr, this message translates to:
  /// **'Livré par'**
  String get histDeliveredBy;

  /// No description provided for @histPdfButton.
  ///
  /// In fr, this message translates to:
  /// **'Facture PDF (imprimer / WhatsApp)'**
  String get histPdfButton;

  /// No description provided for @histDeliveryNote.
  ///
  /// In fr, this message translates to:
  /// **'Bon de livraison'**
  String get histDeliveryNote;

  /// No description provided for @histReturnGoods.
  ///
  /// In fr, this message translates to:
  /// **'Retour de marchandise'**
  String get histReturnGoods;

  /// No description provided for @histCancelSale.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la vente (non retirée)'**
  String get histCancelSale;

  /// No description provided for @histArticles.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 article} other{{count} articles}}'**
  String histArticles(int count);

  /// No description provided for @histBy.
  ///
  /// In fr, this message translates to:
  /// **'par {nom}'**
  String histBy(String nom);

  /// No description provided for @histWalkIn.
  ///
  /// In fr, this message translates to:
  /// **'Client divers'**
  String get histWalkIn;

  /// No description provided for @ddMotif.
  ///
  /// In fr, this message translates to:
  /// **'Motif'**
  String get ddMotif;

  /// No description provided for @ddNoItems.
  ///
  /// In fr, this message translates to:
  /// **'Aucun article : dette ajoutée à la main.'**
  String get ddNoItems;

  /// No description provided for @ddItemsError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les articles.'**
  String get ddItemsError;

  /// No description provided for @ddCall.
  ///
  /// In fr, this message translates to:
  /// **'Appeler'**
  String get ddCall;

  /// No description provided for @ddPdf.
  ///
  /// In fr, this message translates to:
  /// **'Facture PDF'**
  String get ddPdf;

  /// No description provided for @ddDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails'**
  String get ddDetails;

  /// No description provided for @ddDiscount.
  ///
  /// In fr, this message translates to:
  /// **'Remise accordée : {montant}'**
  String ddDiscount(String montant);

  /// No description provided for @ddDate.
  ///
  /// In fr, this message translates to:
  /// **'Date : {date}'**
  String ddDate(String date);

  /// No description provided for @ddPayments.
  ///
  /// In fr, this message translates to:
  /// **'Historique des paiements'**
  String get ddPayments;

  /// No description provided for @ddPaidBefore.
  ///
  /// In fr, this message translates to:
  /// **'Payé avant (à la vente ou plus tôt)'**
  String get ddPaidBefore;

  /// No description provided for @ddNoPayments.
  ///
  /// In fr, this message translates to:
  /// **'Aucun paiement pour l\'instant.'**
  String get ddNoPayments;

  /// No description provided for @payMotif.
  ///
  /// In fr, this message translates to:
  /// **'Motif du crédit (facultatif)'**
  String get payMotif;

  /// No description provided for @payMotifHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : paiera vendredi après le marché'**
  String get payMotifHint;

  /// No description provided for @accDebtsCollected.
  ///
  /// In fr, this message translates to:
  /// **'Dettes encaissées : {montant}'**
  String accDebtsCollected(String montant);

  /// No description provided for @accDebtsCollectedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dettes encaissées aujourd\'hui ({count})'**
  String accDebtsCollectedTitle(int count);

  /// No description provided for @repChoiceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quel résumé envoyer ?'**
  String get repChoiceTitle;

  /// No description provided for @repShort.
  ///
  /// In fr, this message translates to:
  /// **'Résumé court'**
  String get repShort;

  /// No description provided for @repShortHint.
  ///
  /// In fr, this message translates to:
  /// **'Les totaux du jour'**
  String get repShortHint;

  /// No description provided for @repDetailed.
  ///
  /// In fr, this message translates to:
  /// **'Rapport détaillé'**
  String get repDetailed;

  /// No description provided for @repDetailedHint.
  ///
  /// In fr, this message translates to:
  /// **'Chaque vente, produits, vendeurs, dépenses, dettes, stock'**
  String get repDetailedHint;

  /// No description provided for @repSales.
  ///
  /// In fr, this message translates to:
  /// **'🛒 VENTES ({count}) : {montant}'**
  String repSales(int count, String montant);

  /// No description provided for @repProducts.
  ///
  /// In fr, this message translates to:
  /// **'📦 PRODUITS VENDUS'**
  String get repProducts;

  /// No description provided for @repBySeller.
  ///
  /// In fr, this message translates to:
  /// **'👤 PAR VENDEUR'**
  String get repBySeller;

  /// No description provided for @repByMethod.
  ///
  /// In fr, this message translates to:
  /// **'💳 PAR MOYEN DE PAIEMENT'**
  String get repByMethod;

  /// No description provided for @repExpenses.
  ///
  /// In fr, this message translates to:
  /// **'💸 DÉPENSES ({montant})'**
  String repExpenses(String montant);

  /// No description provided for @repDebtsCollected.
  ///
  /// In fr, this message translates to:
  /// **'💰 DETTES ENCAISSÉES ({montant})'**
  String repDebtsCollected(String montant);

  /// No description provided for @repNewCredits.
  ///
  /// In fr, this message translates to:
  /// **'📝 NOUVEAUX CRÉDITS ({montant})'**
  String repNewCredits(String montant);

  /// No description provided for @repToReorder.
  ///
  /// In fr, this message translates to:
  /// **'⚠️ À RECOMMANDER'**
  String get repToReorder;

  /// No description provided for @repCredit.
  ///
  /// In fr, this message translates to:
  /// **'crédit {montant}'**
  String repCredit(String montant);

  /// No description provided for @repMore.
  ///
  /// In fr, this message translates to:
  /// **'…et {count} autre(s)'**
  String repMore(int count);

  /// No description provided for @retCancelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la vente'**
  String get retCancelTitle;

  /// No description provided for @retNoCancelRight.
  ///
  /// In fr, this message translates to:
  /// **'Seuls le gérant et le patron peuvent annuler une vente.'**
  String get retNoCancelRight;

  /// No description provided for @retNoReturnRight.
  ///
  /// In fr, this message translates to:
  /// **'Seuls le gérant et le patron peuvent enregistrer un retour.'**
  String get retNoReturnRight;

  /// No description provided for @retTooLate.
  ///
  /// In fr, this message translates to:
  /// **'Délai de retour dépassé : vente du {date} (il y a {jours} jours, limite {limite} jours).\n\nSeul le patron peut accepter ce retour.'**
  String retTooLate(String date, int jours, int limite);

  /// No description provided for @retNothingToCancel.
  ///
  /// In fr, this message translates to:
  /// **'Rien à annuler sur cette vente.\n\nToute la marchandise a déjà été remise au client ou déjà annulée. S\'il la rapporte, utilisez « Retour de marchandise ».'**
  String get retNothingToCancel;

  /// No description provided for @retNothingToReturn.
  ///
  /// In fr, this message translates to:
  /// **'Rien à retourner sur cette vente.\n\nSoit tout a déjà été retourné, soit la marchandise n\'a pas encore été remise au client (dans ce cas, utilisez « Annuler la vente »).'**
  String get retNothingToReturn;

  /// No description provided for @retModeAvoirHint.
  ///
  /// In fr, this message translates to:
  /// **'Le montant est ajouté au compte client : il pourra l\'utiliser en Caisse.'**
  String get retModeAvoirHint;

  /// No description provided for @retModeKeepHint.
  ///
  /// In fr, this message translates to:
  /// **'La boutique garde l\'argent (acompte non remboursé).'**
  String get retModeKeepHint;

  /// No description provided for @retModeCashHint.
  ///
  /// In fr, this message translates to:
  /// **'L\'argent sort de la caisse.'**
  String get retModeCashHint;

  /// No description provided for @retSaleOf.
  ///
  /// In fr, this message translates to:
  /// **'Vente du {date} • {age}'**
  String retSaleOf(String date, String age);

  /// No description provided for @retInvoiceAmount.
  ///
  /// In fr, this message translates to:
  /// **'Facture : {montant}'**
  String retInvoiceAmount(String montant);

  /// No description provided for @retStillOwes.
  ///
  /// In fr, this message translates to:
  /// **'Le client doit encore : {montant}'**
  String retStillOwes(String montant);

  /// No description provided for @retCancelInfo.
  ///
  /// In fr, this message translates to:
  /// **'Marchandise jamais retirée par le client : elle revient en stock et la vente est annulée pour ces articles.'**
  String get retCancelInfo;

  /// No description provided for @retLateAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Hors délai ({jours} jours) : retour accepté exceptionnellement par le patron.'**
  String retLateAccepted(int jours);

  /// No description provided for @retItemsToCancel.
  ///
  /// In fr, this message translates to:
  /// **'Articles à annuler'**
  String get retItemsToCancel;

  /// No description provided for @retItemsReturned.
  ///
  /// In fr, this message translates to:
  /// **'Articles rapportés'**
  String get retItemsReturned;

  /// No description provided for @retPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix : {montant}'**
  String retPrice(String montant);

  /// No description provided for @retNotPicked.
  ///
  /// In fr, this message translates to:
  /// **'non retiré : {count}'**
  String retNotPicked(int count);

  /// No description provided for @retReturnable.
  ///
  /// In fr, this message translates to:
  /// **'retournable : {count}'**
  String retReturnable(int count);

  /// No description provided for @retAlreadyReturned.
  ///
  /// In fr, this message translates to:
  /// **'déjà retourné : {count}'**
  String retAlreadyReturned(int count);

  /// No description provided for @retResell.
  ///
  /// In fr, this message translates to:
  /// **'Remettre en vente'**
  String get retResell;

  /// No description provided for @retDamaged.
  ///
  /// In fr, this message translates to:
  /// **'Abîmé (perte)'**
  String get retDamaged;

  /// No description provided for @retCancelAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout annuler'**
  String get retCancelAll;

  /// No description provided for @retCancelReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif de l\'annulation *'**
  String get retCancelReason;

  /// No description provided for @retReturnReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif du retour *'**
  String get retReturnReason;

  /// No description provided for @retCancelHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : client jamais venu, délai dépassé…'**
  String get retCancelHint;

  /// No description provided for @retReturnHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : mauvaise taille, défaut de fabrication…'**
  String get retReturnHint;

  /// No description provided for @retCancelledAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant annulé : {montant}'**
  String retCancelledAmount(String montant);

  /// No description provided for @retReturnAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant du retour : {montant}'**
  String retReturnAmount(String montant);

  /// No description provided for @retDeducted.
  ///
  /// In fr, this message translates to:
  /// **'Déduit de la dette du client : {montant}'**
  String retDeducted(String montant);

  /// No description provided for @retAlreadyPaid.
  ///
  /// In fr, this message translates to:
  /// **'Déjà payé par le client : {montant}'**
  String retAlreadyPaid(String montant);

  /// No description provided for @retToGiveBack.
  ///
  /// In fr, this message translates to:
  /// **'À rendre au client : {montant}'**
  String retToGiveBack(String montant);

  /// No description provided for @retCash.
  ///
  /// In fr, this message translates to:
  /// **'Espèces'**
  String get retCash;

  /// No description provided for @retCredit.
  ///
  /// In fr, this message translates to:
  /// **'Avoir'**
  String get retCredit;

  /// No description provided for @retKeep.
  ///
  /// In fr, this message translates to:
  /// **'Garder'**
  String get retKeep;

  /// No description provided for @retPhoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone du compte client *'**
  String get retPhoneLabel;

  /// No description provided for @retPhoneError.
  ///
  /// In fr, this message translates to:
  /// **'Un avoir a besoin du téléphone du client'**
  String get retPhoneError;

  /// No description provided for @retChooseItems.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez les articles'**
  String get retChooseItems;

  /// No description provided for @retValidateCancel.
  ///
  /// In fr, this message translates to:
  /// **'Valider l\'annulation ({montant})'**
  String retValidateCancel(String montant);

  /// No description provided for @retValidateReturn.
  ///
  /// In fr, this message translates to:
  /// **'Valider le retour ({montant})'**
  String retValidateReturn(String montant);

  /// No description provided for @retNeedReason.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez le motif pour valider.'**
  String get retNeedReason;

  /// No description provided for @retConfirmCancel.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer l\'annulation'**
  String get retConfirmCancel;

  /// No description provided for @retConfirmReturn.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le retour'**
  String get retConfirmReturn;

  /// No description provided for @retDamagedShort.
  ///
  /// In fr, this message translates to:
  /// **'abîmé'**
  String get retDamagedShort;

  /// No description provided for @retAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant : {montant}'**
  String retAmount(String montant);

  /// No description provided for @retDamagedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} pièce(s) abîmée(s) : ne reviennent pas en stock.'**
  String retDamagedCount(int count);

  /// No description provided for @retCreditTo.
  ///
  /// In fr, this message translates to:
  /// **'Avoir de {montant} versé sur le compte {tel}.'**
  String retCreditTo(String montant, String tel);

  /// No description provided for @retIrreversible.
  ///
  /// In fr, this message translates to:
  /// **'Cette opération ne peut pas être annulée.'**
  String get retIrreversible;

  /// No description provided for @retBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get retBack;

  /// No description provided for @retValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get retValidate;

  /// No description provided for @retCancelSaved.
  ///
  /// In fr, this message translates to:
  /// **'Annulation enregistrée.'**
  String get retCancelSaved;

  /// No description provided for @retReturnSaved.
  ///
  /// In fr, this message translates to:
  /// **'Retour enregistré.'**
  String get retReturnSaved;

  /// No description provided for @retGiveCash.
  ///
  /// In fr, this message translates to:
  /// **'Rendez {montant} au client en espèces.'**
  String retGiveCash(String montant);

  /// No description provided for @retCreditAdded.
  ///
  /// In fr, this message translates to:
  /// **'Avoir de {montant} ajouté au compte client (nouveau solde : {solde}).'**
  String retCreditAdded(String montant, String solde);

  /// No description provided for @retDepositKept.
  ///
  /// In fr, this message translates to:
  /// **'Acompte de {montant} conservé par la boutique.'**
  String retDepositKept(String montant);

  /// No description provided for @retDebtReduced.
  ///
  /// In fr, this message translates to:
  /// **'Dette du client diminuée de {montant}.'**
  String retDebtReduced(String montant);

  /// No description provided for @retOffline.
  ///
  /// In fr, this message translates to:
  /// **'(envoi dès le retour d\'internet)'**
  String get retOffline;

  /// No description provided for @caisseNoShopProducts.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit en stock dans cette boutique.\nAjoutez du stock (achat ou transfert depuis la boutique principale).'**
  String get caisseNoShopProducts;

  /// No description provided for @stockShowOut.
  ///
  /// In fr, this message translates to:
  /// **'Voir les épuisés ({count})'**
  String stockShowOut(int count);

  /// No description provided for @stockShowInStock.
  ///
  /// In fr, this message translates to:
  /// **'Retour aux produits en stock'**
  String get stockShowInStock;

  /// No description provided for @livTitle.
  ///
  /// In fr, this message translates to:
  /// **'À livrer'**
  String get livTitle;

  /// No description provided for @livButtonLate.
  ///
  /// In fr, this message translates to:
  /// **'À livrer ({count} en retard)'**
  String livButtonLate(int count);

  /// No description provided for @livNoneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune livraison en attente'**
  String get livNoneTitle;

  /// No description provided for @livNoneSub.
  ///
  /// In fr, this message translates to:
  /// **'Tous les clients ont reçu leur marchandise.'**
  String get livNoneSub;

  /// No description provided for @livWaitingLate.
  ///
  /// In fr, this message translates to:
  /// **'{count} client(s) en attente — dont {late} en retard'**
  String livWaitingLate(int count, int late);

  /// No description provided for @livWaiting.
  ///
  /// In fr, this message translates to:
  /// **'{count} client(s) attendent leur marchandise'**
  String livWaiting(int count);

  /// No description provided for @livNoWhatsapp.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir WhatsApp.'**
  String get livNoWhatsapp;

  /// No description provided for @livHandOverTitle.
  ///
  /// In fr, this message translates to:
  /// **'Remettre la marchandise'**
  String get livHandOverTitle;

  /// No description provided for @livClient.
  ///
  /// In fr, this message translates to:
  /// **'Client : {nom}'**
  String livClient(String nom);

  /// No description provided for @livWhatNow.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez ce que le client emporte maintenant :'**
  String get livWhatNow;

  /// No description provided for @livAllGiven.
  ///
  /// In fr, this message translates to:
  /// **'Tout a déjà été remis.'**
  String get livAllGiven;

  /// No description provided for @livRemainDone.
  ///
  /// In fr, this message translates to:
  /// **'Reste {reste} (déjà remis : {deja})'**
  String livRemainDone(int reste, int deja);

  /// No description provided for @livToHand.
  ///
  /// In fr, this message translates to:
  /// **'À remettre : {count}'**
  String livToHand(int count);

  /// No description provided for @livChooseOne.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez au moins une pièce à remettre.'**
  String get livChooseOne;

  /// No description provided for @livPartialAfter.
  ///
  /// In fr, this message translates to:
  /// **'Sortie partielle : il restera {count} pièce(s) à retirer.'**
  String livPartialAfter(int count);

  /// No description provided for @livComplete.
  ///
  /// In fr, this message translates to:
  /// **'Livraison complète : tout est remis.'**
  String get livComplete;

  /// No description provided for @livWarnUnpaid.
  ///
  /// In fr, this message translates to:
  /// **'Attention : il reste {montant} à payer.'**
  String livWarnUnpaid(String montant);

  /// No description provided for @livValidateExit.
  ///
  /// In fr, this message translates to:
  /// **'Valider la sortie'**
  String get livValidateExit;

  /// No description provided for @livAllDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Oui, tout livré'**
  String get livAllDelivered;

  /// No description provided for @livSavedOffline.
  ///
  /// In fr, this message translates to:
  /// **'Sortie notée sur le téléphone. Envoi dès le retour d\'internet.'**
  String get livSavedOffline;

  /// No description provided for @livCompleteSaved.
  ///
  /// In fr, this message translates to:
  /// **'Livraison complète enregistrée pour {client}.'**
  String livCompleteSaved(String client);

  /// No description provided for @livPartialSaved.
  ///
  /// In fr, this message translates to:
  /// **'Sortie partielle enregistrée : il reste {count} pièce(s) à retirer.'**
  String livPartialSaved(int count);

  /// No description provided for @livLatePassed.
  ///
  /// In fr, this message translates to:
  /// **'Délai dépassé (limite : {date})'**
  String livLatePassed(String date);

  /// No description provided for @livLateDays.
  ///
  /// In fr, this message translates to:
  /// **'Délai dépassé de {jours} jour(s) (limite : {date})'**
  String livLateDays(int jours, String date);

  /// No description provided for @livPickToday.
  ///
  /// In fr, this message translates to:
  /// **'À retirer aujourd\'hui (limite : {date})'**
  String livPickToday(String date);

  /// No description provided for @livPickTomorrow.
  ///
  /// In fr, this message translates to:
  /// **'À retirer avant demain soir ({date})'**
  String livPickTomorrow(String date);

  /// No description provided for @livPickBefore.
  ///
  /// In fr, this message translates to:
  /// **'À retirer avant le {date} ({jours} jours restants)'**
  String livPickBefore(String date, int jours);

  /// No description provided for @livCall.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {tel}'**
  String livCall(String tel);

  /// No description provided for @livPartial.
  ///
  /// In fr, this message translates to:
  /// **'Partiellement livré'**
  String get livPartial;

  /// No description provided for @livSoldOn.
  ///
  /// In fr, this message translates to:
  /// **'Vendu le {date}'**
  String livSoldOn(String date);

  /// No description provided for @livSoldOnBy.
  ///
  /// In fr, this message translates to:
  /// **'Vendu le {date} par {vendeur}'**
  String livSoldOnBy(String date, String vendeur);

  /// No description provided for @livStillToHand.
  ///
  /// In fr, this message translates to:
  /// **'Reste à remettre :'**
  String get livStillToHand;

  /// No description provided for @livToHandColon.
  ///
  /// In fr, this message translates to:
  /// **'À remettre :'**
  String get livToHandColon;

  /// No description provided for @livNothingToHand.
  ///
  /// In fr, this message translates to:
  /// **'rien à remettre'**
  String get livNothingToHand;

  /// No description provided for @livOutOf.
  ///
  /// In fr, this message translates to:
  /// **'(sur {count})'**
  String livOutOf(String count);

  /// No description provided for @livHanded.
  ///
  /// In fr, this message translates to:
  /// **'remis : {count}'**
  String livHanded(int count);

  /// No description provided for @livCancelled.
  ///
  /// In fr, this message translates to:
  /// **'{count} annulé(s)'**
  String livCancelled(int count);

  /// No description provided for @livAlreadyOut.
  ///
  /// In fr, this message translates to:
  /// **'Déjà sorti :'**
  String get livAlreadyOut;

  /// No description provided for @livUnpaid.
  ///
  /// In fr, this message translates to:
  /// **'Reste à payer : {montant} — à encaisser avant de livrer'**
  String livUnpaid(String montant);

  /// No description provided for @livRemind.
  ///
  /// In fr, this message translates to:
  /// **'Relancer'**
  String get livRemind;

  /// No description provided for @livMarkDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme livré'**
  String get livMarkDelivered;

  /// No description provided for @livBy.
  ///
  /// In fr, this message translates to:
  /// **'(par {nom})'**
  String livBy(String nom);

  /// No description provided for @ccDepositTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dépôt du client'**
  String get ccDepositTitle;

  /// No description provided for @ccWithdrawTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retrait du client'**
  String get ccWithdrawTitle;

  /// No description provided for @ccPhoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone du client *'**
  String get ccPhoneLabel;

  /// No description provided for @ccPhoneShort.
  ///
  /// In fr, this message translates to:
  /// **'Numéro trop court'**
  String get ccPhoneShort;

  /// No description provided for @ccNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du client'**
  String get ccNameLabel;

  /// No description provided for @ccAmountLabel.
  ///
  /// In fr, this message translates to:
  /// **'Montant (USD) *'**
  String get ccAmountLabel;

  /// No description provided for @ccMoreThanBalance.
  ///
  /// In fr, this message translates to:
  /// **'Plus que le solde disponible'**
  String get ccMoreThanBalance;

  /// No description provided for @ccAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Solde disponible : {montant}'**
  String ccAvailable(String montant);

  /// No description provided for @ccCash.
  ///
  /// In fr, this message translates to:
  /// **'Espèces'**
  String get ccCash;

  /// No description provided for @ccSaveDeposit.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer le dépôt'**
  String get ccSaveDeposit;

  /// No description provided for @ccSaveWithdraw.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer le retrait'**
  String get ccSaveWithdraw;

  /// No description provided for @ccDepositSaved.
  ///
  /// In fr, this message translates to:
  /// **'Dépôt de {montant} enregistré.'**
  String ccDepositSaved(String montant);

  /// No description provided for @ccWithdrawSaved.
  ///
  /// In fr, this message translates to:
  /// **'Retrait de {montant} enregistré.'**
  String ccWithdrawSaved(String montant);

  /// No description provided for @ccNewDeposit.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau dépôt'**
  String get ccNewDeposit;

  /// No description provided for @ccSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom ou téléphone…'**
  String get ccSearchHint;

  /// No description provided for @ccCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} client(s) avec un compte'**
  String ccCount(int count);

  /// No description provided for @ccTotalKept.
  ///
  /// In fr, this message translates to:
  /// **'Argent des clients gardé : {montant}'**
  String ccTotalKept(String montant);

  /// No description provided for @ccNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun compte client.\nAppuyez sur « Nouveau dépôt » pour en créer un.'**
  String get ccNone;

  /// No description provided for @ccAccountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte client'**
  String get ccAccountTitle;

  /// No description provided for @ccAvailableLabel.
  ///
  /// In fr, this message translates to:
  /// **'Solde disponible'**
  String get ccAvailableLabel;

  /// No description provided for @ccDeposit.
  ///
  /// In fr, this message translates to:
  /// **'Dépôt'**
  String get ccDeposit;

  /// No description provided for @ccWithdraw.
  ///
  /// In fr, this message translates to:
  /// **'Retrait'**
  String get ccWithdraw;

  /// No description provided for @ccSendStatement.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le relevé par WhatsApp'**
  String get ccSendStatement;

  /// No description provided for @ccHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get ccHistory;

  /// No description provided for @ccNoMovement.
  ///
  /// In fr, this message translates to:
  /// **'Aucun mouvement.'**
  String get ccNoMovement;

  /// No description provided for @ccDateBy.
  ///
  /// In fr, this message translates to:
  /// **'{date} • par {nom}'**
  String ccDateBy(String date, String nom);

  /// No description provided for @ccBalanceAfter.
  ///
  /// In fr, this message translates to:
  /// **'Solde : {montant}'**
  String ccBalanceAfter(String montant);

  /// No description provided for @depSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une dépense...'**
  String get depSearchHint;

  /// No description provided for @depTitle.
  ///
  /// In fr, this message translates to:
  /// **'Charges & Dépenses'**
  String get depTitle;

  /// No description provided for @depTabAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les Charges'**
  String get depTabAll;

  /// No description provided for @depTabByCat.
  ///
  /// In fr, this message translates to:
  /// **'Par Catégorie'**
  String get depTabByCat;

  /// No description provided for @depExport.
  ///
  /// In fr, this message translates to:
  /// **'Exporter'**
  String get depExport;

  /// No description provided for @depColDate.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get depColDate;

  /// No description provided for @depColTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre / Motif'**
  String get depColTitle;

  /// No description provided for @depColCategory.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get depColCategory;

  /// No description provided for @depColAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant'**
  String get depColAmount;

  /// No description provided for @depColAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Auteur'**
  String get depColAuthor;

  /// No description provided for @depColNote.
  ///
  /// In fr, this message translates to:
  /// **'Note'**
  String get depColNote;

  /// No description provided for @depReportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rapport des Charges et Dépenses'**
  String get depReportTitle;

  /// No description provided for @depToExcel.
  ///
  /// In fr, this message translates to:
  /// **'Exporter vers Excel'**
  String get depToExcel;

  /// No description provided for @depPrintPdf.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer / PDF'**
  String get depPrintPdf;

  /// No description provided for @depTotalAll.
  ///
  /// In fr, this message translates to:
  /// **'Total Général des Dépenses'**
  String get depTotalAll;

  /// No description provided for @depTotalFor.
  ///
  /// In fr, this message translates to:
  /// **'Total pour : {categorie}'**
  String depTotalFor(String categorie);

  /// No description provided for @depNoResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat pour « {recherche} »'**
  String depNoResult(String recherche);

  /// No description provided for @depNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune dépense enregistrée.'**
  String get depNone;

  /// No description provided for @depNote.
  ///
  /// In fr, this message translates to:
  /// **'Note : {note}'**
  String depNote(String note);

  /// No description provided for @depEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get depEdit;

  /// No description provided for @depDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get depDelete;

  /// No description provided for @depAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une dépense'**
  String get depAdd;

  /// No description provided for @depDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la dépense'**
  String get depDeleteTitle;

  /// No description provided for @depDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Êtes-vous sûr de vouloir supprimer cette ligne de charge ?'**
  String get depDeleteConfirm;

  /// No description provided for @depInvalidAmount.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir un montant valide (> 0)'**
  String get depInvalidAmount;

  /// No description provided for @depEdited.
  ///
  /// In fr, this message translates to:
  /// **'Dépense modifiée !'**
  String get depEdited;

  /// No description provided for @depSaved.
  ///
  /// In fr, this message translates to:
  /// **'Dépense enregistrée !'**
  String get depSaved;

  /// No description provided for @depSaveError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'enregistrement : {erreur}'**
  String depSaveError(String erreur);

  /// No description provided for @depFormEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la dépense'**
  String get depFormEdit;

  /// No description provided for @depFormNew.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer une Dépense'**
  String get depFormNew;

  /// No description provided for @depReasonRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le motif est requis'**
  String get depReasonRequired;

  /// No description provided for @depReasonLabel.
  ///
  /// In fr, this message translates to:
  /// **'Motif / Titre'**
  String get depReasonLabel;

  /// No description provided for @depReasonHint.
  ///
  /// In fr, this message translates to:
  /// **'ex: Loyer, Électricité...'**
  String get depReasonHint;

  /// No description provided for @depAmountRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le montant est requis'**
  String get depAmountRequired;

  /// No description provided for @depAmountInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Montant invalide'**
  String get depAmountInvalid;

  /// No description provided for @depCategoryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie de Charge'**
  String get depCategoryLabel;

  /// No description provided for @depDate.
  ///
  /// In fr, this message translates to:
  /// **'Date : {date}'**
  String depDate(String date);

  /// No description provided for @depNoteLabel.
  ///
  /// In fr, this message translates to:
  /// **'Note / Commentaire (Optionnel)'**
  String get depNoteLabel;

  /// No description provided for @depSaveChanges.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer les modifications'**
  String get depSaveChanges;

  /// No description provided for @depSaveExpense.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer la dépense'**
  String get depSaveExpense;

  /// No description provided for @depCatAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get depCatAll;

  /// No description provided for @depCatRent.
  ///
  /// In fr, this message translates to:
  /// **'Loyer'**
  String get depCatRent;

  /// No description provided for @depCatSalaries.
  ///
  /// In fr, this message translates to:
  /// **'Salaires'**
  String get depCatSalaries;

  /// No description provided for @depCatUtilities.
  ///
  /// In fr, this message translates to:
  /// **'Électricité & Eau'**
  String get depCatUtilities;

  /// No description provided for @depCatTransport.
  ///
  /// In fr, this message translates to:
  /// **'Transport / Carburant'**
  String get depCatTransport;

  /// No description provided for @depCatTaxes.
  ///
  /// In fr, this message translates to:
  /// **'Taxes & Impôts'**
  String get depCatTaxes;

  /// No description provided for @depCatMaintenance.
  ///
  /// In fr, this message translates to:
  /// **'Maintenance / Réparation'**
  String get depCatMaintenance;

  /// No description provided for @depCatMarketing.
  ///
  /// In fr, this message translates to:
  /// **'Marketing / Pub'**
  String get depCatMarketing;

  /// No description provided for @depCatOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get depCatOther;

  /// No description provided for @blTraceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Traçabilité requise'**
  String get blTraceTitle;

  /// No description provided for @blTraceMsg.
  ///
  /// In fr, this message translates to:
  /// **'Ce bon de livraison s\'élève à {montant} USD (au-dessus du seuil de {seuil} USD).\n\nPour des raisons de sécurité financière et de suivi, un nom de client valide et un numéro de téléphone sont obligatoires.'**
  String blTraceMsg(String montant, String seuil);

  /// No description provided for @blTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bon de livraison'**
  String get blTitle;

  /// No description provided for @blPrint.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer'**
  String get blPrint;

  /// No description provided for @blShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager (WhatsApp, e-mail…)'**
  String get blShare;

  /// No description provided for @blPdfError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de créer le PDF : {erreur}'**
  String blPdfError(String erreur);

  /// No description provided for @blPrintShare.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer / Partager'**
  String get blPrintShare;

  /// No description provided for @blMyShop.
  ///
  /// In fr, this message translates to:
  /// **'Ma Boutique'**
  String get blMyShop;

  /// No description provided for @blPhoneShort.
  ///
  /// In fr, this message translates to:
  /// **'Tél : {tel}'**
  String blPhoneShort(String tel);

  /// No description provided for @blDeliveredTo.
  ///
  /// In fr, this message translates to:
  /// **'CLIENT LIVRÉ :'**
  String get blDeliveredTo;

  /// No description provided for @blCounterClient.
  ///
  /// In fr, this message translates to:
  /// **'Client Comptoir'**
  String get blCounterClient;

  /// No description provided for @blAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse : {adresse}'**
  String blAddress(String adresse);

  /// No description provided for @blNotSpecified.
  ///
  /// In fr, this message translates to:
  /// **'Non spécifiée'**
  String get blNotSpecified;

  /// No description provided for @blPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone : {tel}'**
  String blPhone(String tel);

  /// No description provided for @blColItem.
  ///
  /// In fr, this message translates to:
  /// **'Désignation'**
  String get blColItem;

  /// No description provided for @blColQty.
  ///
  /// In fr, this message translates to:
  /// **'Qté'**
  String get blColQty;

  /// No description provided for @blColUnit.
  ///
  /// In fr, this message translates to:
  /// **'P.U.'**
  String get blColUnit;

  /// No description provided for @blColTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get blColTotal;

  /// No description provided for @blGrandTotal.
  ///
  /// In fr, this message translates to:
  /// **'TOTAL GÉNÉRAL : '**
  String get blGrandTotal;

  /// No description provided for @blDeliverer.
  ///
  /// In fr, this message translates to:
  /// **'Le Livreur / Expéditeur'**
  String get blDeliverer;

  /// No description provided for @blCustomerSign.
  ///
  /// In fr, this message translates to:
  /// **'Le Client (Bon accord)'**
  String get blCustomerSign;

  /// No description provided for @panRateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Taux du jour (USD -> FC)'**
  String get panRateTitle;

  /// No description provided for @panRateFor1.
  ///
  /// In fr, this message translates to:
  /// **'Taux pour 1 USD'**
  String get panRateFor1;

  /// No description provided for @panUpdate.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour'**
  String get panUpdate;

  /// No description provided for @panClear.
  ///
  /// In fr, this message translates to:
  /// **'Vider le panier'**
  String get panClear;

  /// No description provided for @panEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Votre panier est vide'**
  String get panEmpty;

  /// No description provided for @panTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total à payer :'**
  String get panTotal;

  /// No description provided for @panCheckout.
  ///
  /// In fr, this message translates to:
  /// **'ENCAISSER'**
  String get panCheckout;

  /// No description provided for @panRateLocked.
  ///
  /// In fr, this message translates to:
  /// **'Seul le patron (ou une personne autorisée) peut changer le taux.'**
  String get panRateLocked;

  /// No description provided for @payCreditNeedsPhone.
  ///
  /// In fr, this message translates to:
  /// **'Pour une vente à crédit, saisissez le numéro de téléphone du client (au moins 9 chiffres).'**
  String get payCreditNeedsPhone;

  /// No description provided for @debtClientPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone du client *'**
  String get debtClientPhone;

  /// No description provided for @debtPhoneRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le numéro de téléphone du client est obligatoire pour un crédit (au moins 9 chiffres).'**
  String get debtPhoneRequired;

  /// No description provided for @payCreditNeedsName.
  ///
  /// In fr, this message translates to:
  /// **'Pour une vente à crédit, saisissez le nom du client.'**
  String get payCreditNeedsName;

  /// No description provided for @debtNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le nom du client est obligatoire pour un crédit.'**
  String get debtNameRequired;

  /// No description provided for @cloTitle.
  ///
  /// In fr, this message translates to:
  /// **'Clôture de caisse'**
  String get cloTitle;

  /// No description provided for @cloButton.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer la caisse'**
  String get cloButton;

  /// No description provided for @cloDoneAt.
  ///
  /// In fr, this message translates to:
  /// **'Caisse clôturée à {heure}'**
  String cloDoneAt(String heure);

  /// No description provided for @cloBoutique.
  ///
  /// In fr, this message translates to:
  /// **'Boutique'**
  String get cloBoutique;

  /// No description provided for @cloPickBoutique.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez la boutique à clôturer'**
  String get cloPickBoutique;

  /// No description provided for @cloBlindInfo.
  ///
  /// In fr, this message translates to:
  /// **'Comptez l\'argent du tiroir et notez ce que vous trouvez. Ne recopiez pas un autre montant : le patron compare ensuite avec les ventes.'**
  String get cloBlindInfo;

  /// No description provided for @cloFloatMorning.
  ///
  /// In fr, this message translates to:
  /// **'Fond de caisse du matin'**
  String get cloFloatMorning;

  /// No description provided for @cloCounted.
  ///
  /// In fr, this message translates to:
  /// **'Argent compté dans le tiroir'**
  String get cloCounted;

  /// No description provided for @cloMobileReceived.
  ///
  /// In fr, this message translates to:
  /// **'Mobile Money reçu aujourd\'hui'**
  String get cloMobileReceived;

  /// No description provided for @cloMobileHint.
  ///
  /// In fr, this message translates to:
  /// **'Total reçu sur le téléphone de la boutique, en dollars'**
  String get cloMobileHint;

  /// No description provided for @cloFloatTomorrow.
  ///
  /// In fr, this message translates to:
  /// **'Fond laissé pour demain (facultatif)'**
  String get cloFloatTomorrow;

  /// No description provided for @cloNote.
  ///
  /// In fr, this message translates to:
  /// **'Remarque (facultatif)'**
  String get cloNote;

  /// No description provided for @cloInDollars.
  ///
  /// In fr, this message translates to:
  /// **'En dollars (\$)'**
  String get cloInDollars;

  /// No description provided for @cloInFrancs.
  ///
  /// In fr, this message translates to:
  /// **'En francs (FC)'**
  String get cloInFrancs;

  /// No description provided for @cloSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer la clôture'**
  String get cloSave;

  /// No description provided for @cloConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer la clôture ?'**
  String get cloConfirmTitle;

  /// No description provided for @cloConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Une fois enregistrée, la clôture ne peut plus être modifiée.'**
  String get cloConfirmBody;

  /// No description provided for @cloSaved.
  ///
  /// In fr, this message translates to:
  /// **'Clôture enregistrée. Le patron verra le résultat.'**
  String get cloSaved;

  /// No description provided for @cloAlreadyDone.
  ///
  /// In fr, this message translates to:
  /// **'Cette caisse est déjà clôturée aujourd\'hui.'**
  String get cloAlreadyDone;

  /// No description provided for @cloResult.
  ///
  /// In fr, this message translates to:
  /// **'Résultat de la clôture'**
  String get cloResult;

  /// No description provided for @cloCash.
  ///
  /// In fr, this message translates to:
  /// **'Espèces'**
  String get cloCash;

  /// No description provided for @cloMobile.
  ///
  /// In fr, this message translates to:
  /// **'Mobile Money'**
  String get cloMobile;

  /// No description provided for @cloExpected.
  ///
  /// In fr, this message translates to:
  /// **'Attendu'**
  String get cloExpected;

  /// No description provided for @cloCountedShort.
  ///
  /// In fr, this message translates to:
  /// **'Compté'**
  String get cloCountedShort;

  /// No description provided for @cloGap.
  ///
  /// In fr, this message translates to:
  /// **'Écart'**
  String get cloGap;

  /// No description provided for @cloOk.
  ///
  /// In fr, this message translates to:
  /// **'Juste ✓'**
  String get cloOk;

  /// No description provided for @cloMissing.
  ///
  /// In fr, this message translates to:
  /// **'Il manque {montant}'**
  String cloMissing(String montant);

  /// No description provided for @cloSurplus.
  ///
  /// In fr, this message translates to:
  /// **'Surplus de {montant}'**
  String cloSurplus(String montant);

  /// No description provided for @cloDetail.
  ///
  /// In fr, this message translates to:
  /// **'Détail de l\'attendu'**
  String get cloDetail;

  /// No description provided for @cloLineFloat.
  ///
  /// In fr, this message translates to:
  /// **'Fond de caisse'**
  String get cloLineFloat;

  /// No description provided for @cloLineSales.
  ///
  /// In fr, this message translates to:
  /// **'Ventes'**
  String get cloLineSales;

  /// No description provided for @cloLineDebts.
  ///
  /// In fr, this message translates to:
  /// **'Dettes encaissées'**
  String get cloLineDebts;

  /// No description provided for @cloLineDeposits.
  ///
  /// In fr, this message translates to:
  /// **'Dépôts des comptes clients'**
  String get cloLineDeposits;

  /// No description provided for @cloLineWithdrawals.
  ///
  /// In fr, this message translates to:
  /// **'Retraits des comptes clients'**
  String get cloLineWithdrawals;

  /// No description provided for @cloLineExpenses.
  ///
  /// In fr, this message translates to:
  /// **'Dépenses'**
  String get cloLineExpenses;

  /// No description provided for @cloLineSuppliers.
  ///
  /// In fr, this message translates to:
  /// **'Fournisseurs payés'**
  String get cloLineSuppliers;

  /// No description provided for @cloLineRefunds.
  ///
  /// In fr, this message translates to:
  /// **'Remboursements des retours'**
  String get cloLineRefunds;

  /// No description provided for @cloLineOther.
  ///
  /// In fr, this message translates to:
  /// **'Autres paiements (carte, virement…), non comptés'**
  String get cloLineOther;

  /// No description provided for @cloExpensesHidden.
  ///
  /// In fr, this message translates to:
  /// **'Les dépenses n\'ont pas pu être lues : l\'attendu peut être trop élevé.'**
  String get cloExpensesHidden;

  /// No description provided for @cloAfterSales.
  ///
  /// In fr, this message translates to:
  /// **'{nombre} vente(s) après la clôture : {montant}'**
  String cloAfterSales(String nombre, String montant);

  /// No description provided for @cloBy.
  ///
  /// In fr, this message translates to:
  /// **'Par {nom} à {heure}'**
  String cloBy(String nom, String heure);

  /// No description provided for @cloHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique des clôtures'**
  String get cloHistory;

  /// No description provided for @cloHistoryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune clôture pour le moment.'**
  String get cloHistoryEmpty;

  /// No description provided for @cloReopen.
  ///
  /// In fr, this message translates to:
  /// **'Rouvrir (supprimer la clôture)'**
  String get cloReopen;

  /// No description provided for @cloReopenConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette clôture ? La caisse pourra être recomptée.'**
  String get cloReopenConfirm;

  /// No description provided for @cloAfterWarning.
  ///
  /// In fr, this message translates to:
  /// **'Caisse déjà clôturée aujourd\'hui : cette vente sera signalée « après clôture ».'**
  String get cloAfterWarning;

  /// No description provided for @cloRate.
  ///
  /// In fr, this message translates to:
  /// **'Taux : 1 \$ = {taux} FC'**
  String cloRate(String taux);

  /// No description provided for @cloLoading.
  ///
  /// In fr, this message translates to:
  /// **'Calcul de l\'attendu…'**
  String get cloLoading;

  /// No description provided for @cloDoneBy.
  ///
  /// In fr, this message translates to:
  /// **'Clôturée à {heure} par {nom}'**
  String cloDoneBy(String heure, String nom);

  /// No description provided for @cloSavedShort.
  ///
  /// In fr, this message translates to:
  /// **'Clôture enregistrée.'**
  String get cloSavedShort;

  /// No description provided for @caiTitle.
  ///
  /// In fr, this message translates to:
  /// **'Caisse'**
  String get caiTitle;

  /// No description provided for @caiNewProduct.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau produit'**
  String get caiNewProduct;

  /// No description provided for @caiSettings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get caiSettings;

  /// No description provided for @caiExport.
  ///
  /// In fr, this message translates to:
  /// **'Exporter le catalogue'**
  String get caiExport;

  /// No description provided for @caiExportExcel.
  ///
  /// In fr, this message translates to:
  /// **'Exporter vers Excel'**
  String get caiExportExcel;

  /// No description provided for @caiExportPdf.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer / PDF'**
  String get caiExportPdf;

  /// No description provided for @caiColName.
  ///
  /// In fr, this message translates to:
  /// **'Produit'**
  String get caiColName;

  /// No description provided for @caiColStock.
  ///
  /// In fr, this message translates to:
  /// **'Stock'**
  String get caiColStock;

  /// No description provided for @caiColPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix de vente'**
  String get caiColPrice;

  /// No description provided for @caiCatalogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Catalogue des produits'**
  String get caiCatalogTitle;

  /// No description provided for @caiProfileError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger votre profil : {erreur}'**
  String caiProfileError(String erreur);

  /// No description provided for @caiPickShop.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez la boutique de vente'**
  String get caiPickShop;

  /// No description provided for @caiSellingIn.
  ///
  /// In fr, this message translates to:
  /// **'Vente : {nom}'**
  String caiSellingIn(String nom);

  /// No description provided for @caiMainShop.
  ///
  /// In fr, this message translates to:
  /// **'Boutique principale'**
  String get caiMainShop;

  /// No description provided for @payDeliveryNote.
  ///
  /// In fr, this message translates to:
  /// **'Bon de livraison'**
  String get payDeliveryNote;

  /// No description provided for @debtOrigin.
  ///
  /// In fr, this message translates to:
  /// **'D\'où vient cette dette ?'**
  String get debtOrigin;

  /// No description provided for @debtOriginSale.
  ///
  /// In fr, this message translates to:
  /// **'Vente hors caisse'**
  String get debtOriginSale;

  /// No description provided for @debtOriginLoan.
  ///
  /// In fr, this message translates to:
  /// **'Argent prêté'**
  String get debtOriginLoan;

  /// No description provided for @debtOriginOld.
  ///
  /// In fr, this message translates to:
  /// **'Ancienne dette (cahier)'**
  String get debtOriginOld;

  /// No description provided for @debtOriginPurchase.
  ///
  /// In fr, this message translates to:
  /// **'Achat à crédit'**
  String get debtOriginPurchase;

  /// No description provided for @debtOriginBorrow.
  ///
  /// In fr, this message translates to:
  /// **'Argent emprunté'**
  String get debtOriginBorrow;

  /// No description provided for @debtFromDrawer.
  ///
  /// In fr, this message translates to:
  /// **'L\'argent est sorti de la caisse'**
  String get debtFromDrawer;

  /// No description provided for @debtToDrawer.
  ///
  /// In fr, this message translates to:
  /// **'L\'argent est entré dans la caisse'**
  String get debtToDrawer;

  /// No description provided for @debtOldPaid.
  ///
  /// In fr, this message translates to:
  /// **'Déjà remboursé avant Nguli'**
  String get debtOldPaid;

  /// No description provided for @cloLineBorrowed.
  ///
  /// In fr, this message translates to:
  /// **'Argent emprunté (mis en caisse)'**
  String get cloLineBorrowed;

  /// No description provided for @cloLineLent.
  ///
  /// In fr, this message translates to:
  /// **'Argent prêté (pris dans la caisse)'**
  String get cloLineLent;

  /// No description provided for @prodPricePositive.
  ///
  /// In fr, this message translates to:
  /// **'Le prix de vente doit être supérieur à 0'**
  String get prodPricePositive;

  /// No description provided for @prodNoNegative.
  ///
  /// In fr, this message translates to:
  /// **'Pas de nombre négatif'**
  String get prodNoNegative;

  /// No description provided for @payChangeToAccount.
  ///
  /// In fr, this message translates to:
  /// **'Mettre la monnaie ({montant}) sur le compte du client'**
  String payChangeToAccount(String montant);

  /// No description provided for @delAccount.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get delAccount;

  /// No description provided for @delTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le compte ?'**
  String get delTitle;

  /// No description provided for @delOwnerWarning.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes le propriétaire : TOUTE l\'entreprise sera effacée pour toujours (produits, ventes, dettes, comptabilité, comptes clients, dépenses) et vos employés n\'auront plus accès. Faites une sauvegarde avant si vous voulez garder vos chiffres.'**
  String get delOwnerWarning;

  /// No description provided for @delEmployeeWarning.
  ///
  /// In fr, this message translates to:
  /// **'Votre accès sera supprimé pour toujours. Les ventes que vous avez faites restent dans les registres de l\'entreprise.'**
  String get delEmployeeWarning;

  /// No description provided for @delConfirmWord.
  ///
  /// In fr, this message translates to:
  /// **'SUPPRIMER'**
  String get delConfirmWord;

  /// No description provided for @delPassword.
  ///
  /// In fr, this message translates to:
  /// **'Votre mot de passe'**
  String get delPassword;

  /// No description provided for @delSmsHint.
  ///
  /// In fr, this message translates to:
  /// **'Compte par SMS : déconnectez-vous, reconnectez-vous, puis supprimez dans les 5 minutes.'**
  String get delSmsHint;

  /// No description provided for @delButton.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer pour toujours'**
  String get delButton;

  /// No description provided for @delProgress.
  ///
  /// In fr, this message translates to:
  /// **'Suppression en cours… Gardez l\'application ouverte et restez connecté à internet.'**
  String get delProgress;

  /// No description provided for @delErrPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe incorrect.'**
  String get delErrPassword;

  /// No description provided for @delErrRelogin.
  ///
  /// In fr, this message translates to:
  /// **'Par sécurité, déconnectez-vous, reconnectez-vous, puis recommencez dans les 5 minutes.'**
  String get delErrRelogin;

  /// No description provided for @delErrNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion internet. La suppression a besoin d\'internet : réessayez.'**
  String get delErrNetwork;

  /// No description provided for @delErrUnknown.
  ///
  /// In fr, this message translates to:
  /// **'La suppression n\'a pas pu se terminer. Réessayez : ce qui est déjà effacé ne revient pas.'**
  String get delErrUnknown;

  /// No description provided for @delDone.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte a été supprimé.'**
  String get delDone;

  /// No description provided for @delTypeConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Pour confirmer, écrivez {mot}'**
  String delTypeConfirm(String mot);

  /// No description provided for @delEmployeeAskOwner.
  ///
  /// In fr, this message translates to:
  /// **'Seul votre patron peut supprimer votre accès à Nguli. Demandez-le-lui, ou écrivez-nous à l\'adresse indiquée dans la politique de confidentialité.'**
  String get delEmployeeAskOwner;

  /// No description provided for @teamRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer de l\'équipe'**
  String get teamRemove;

  /// No description provided for @teamRemoveQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Retirer {nom} de l\'équipe ?'**
  String teamRemoveQuestion(String nom);

  /// No description provided for @teamRemoveInfo.
  ///
  /// In fr, this message translates to:
  /// **'Son accès est supprimé pour toujours : il ne pourra plus entrer dans la boutique. Les ventes qu\'il a faites restent. Pour une absence, désactivez-le plutôt.'**
  String get teamRemoveInfo;

  /// No description provided for @teamRemoved.
  ///
  /// In fr, this message translates to:
  /// **'{nom} a été retiré de l\'équipe'**
  String teamRemoved(String nom);

  /// No description provided for @accountRemovedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Accès supprimé'**
  String get accountRemovedTitle;

  /// No description provided for @accountRemovedInfo.
  ///
  /// In fr, this message translates to:
  /// **'Votre accès à cette boutique a été supprimé. Contactez le patron si c\'est une erreur.'**
  String get accountRemovedInfo;

  /// No description provided for @payChangeHow.
  ///
  /// In fr, this message translates to:
  /// **'Rendre la monnaie en :'**
  String get payChangeHow;

  /// No description provided for @payChangeGive.
  ///
  /// In fr, this message translates to:
  /// **'Donnez : {montant}'**
  String payChangeGive(String montant);

  /// No description provided for @scanTypeCode.
  ///
  /// In fr, this message translates to:
  /// **'Saisir le code à la main'**
  String get scanTypeCode;

  /// No description provided for @scanTypeCodeHint.
  ///
  /// In fr, this message translates to:
  /// **'Tapez le numéro imprimé sous les barres.'**
  String get scanTypeCodeHint;

  /// No description provided for @scanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Scanner le code-barres'**
  String get scanTitle;

  /// No description provided for @scanSwitchCamera.
  ///
  /// In fr, this message translates to:
  /// **'Changer de caméra'**
  String get scanSwitchCamera;

  /// No description provided for @scanCameraNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Accès à la caméra requis'**
  String get scanCameraNeeded;

  /// No description provided for @scanCameraAllow.
  ///
  /// In fr, this message translates to:
  /// **'Autorisez l\'accès à la caméra dans les paramètres du téléphone pour scanner les codes-barres.'**
  String get scanCameraAllow;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @scanChecking.
  ///
  /// In fr, this message translates to:
  /// **'Vérification… {fait}/{total}'**
  String scanChecking(String fait, String total);

  /// No description provided for @scanStepBack.
  ///
  /// In fr, this message translates to:
  /// **'Reculez un peu : tout le code-barres doit tenir dans le cadre'**
  String get scanStepBack;

  /// No description provided for @accountSuspendedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte suspendu'**
  String get accountSuspendedTitle;

  /// No description provided for @accountSuspendedInfo.
  ///
  /// In fr, this message translates to:
  /// **'Le patron a suspendu votre accès.\nContactez-le pour le réactiver.'**
  String get accountSuspendedInfo;

  /// No description provided for @backToLogin.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la connexion'**
  String get backToLogin;

  /// No description provided for @authError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de connexion : {erreur}'**
  String authError(String erreur);

  /// No description provided for @profileLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors du chargement du profil :\n{erreur}'**
  String profileLoadError(String erreur);

  /// No description provided for @pwdOldWrong.
  ///
  /// In fr, this message translates to:
  /// **'L\'ancien mot de passe est incorrect.'**
  String get pwdOldWrong;

  /// No description provided for @pwdTooWeak.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe trop faible (6 caractères minimum).'**
  String get pwdTooWeak;

  /// No description provided for @pwdTooMany.
  ///
  /// In fr, this message translates to:
  /// **'Trop d\'essais. Patientez quelques minutes.'**
  String get pwdTooMany;

  /// No description provided for @pwdNoInternet.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion internet. Il faut internet pour changer le mot de passe.'**
  String get pwdNoInternet;

  /// No description provided for @pwdRelogin.
  ///
  /// In fr, this message translates to:
  /// **'Par sécurité, déconnectez-vous puis reconnectez-vous, et réessayez.'**
  String get pwdRelogin;

  /// No description provided for @errorUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Erreur inconnue.'**
  String get errorUnknown;

  /// No description provided for @pwdFillAll.
  ///
  /// In fr, this message translates to:
  /// **'Remplissez les trois champs.'**
  String get pwdFillAll;

  /// No description provided for @pwdMin6.
  ///
  /// In fr, this message translates to:
  /// **'Le nouveau mot de passe doit avoir au moins 6 caractères.'**
  String get pwdMin6;

  /// No description provided for @pwdMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les deux nouveaux mots de passe ne sont pas identiques.'**
  String get pwdMismatch;

  /// No description provided for @pwdSameAsOld.
  ///
  /// In fr, this message translates to:
  /// **'Le nouveau mot de passe doit être différent de l\'ancien.'**
  String get pwdSameAsOld;

  /// No description provided for @pwdSmsAccount.
  ///
  /// In fr, this message translates to:
  /// **'Ce compte ne se connecte pas avec un mot de passe (connexion par SMS).'**
  String get pwdSmsAccount;

  /// No description provided for @pwdChanged.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe changé avec succès.'**
  String get pwdChanged;

  /// No description provided for @errorWith.
  ///
  /// In fr, this message translates to:
  /// **'Erreur : {erreur}'**
  String errorWith(String erreur);

  /// No description provided for @pwdChangeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Changer mon mot de passe'**
  String get pwdChangeTitle;

  /// No description provided for @pwdOld.
  ///
  /// In fr, this message translates to:
  /// **'Ancien mot de passe'**
  String get pwdOld;

  /// No description provided for @pwdNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get pwdNew;

  /// No description provided for @pwdMinHint.
  ///
  /// In fr, this message translates to:
  /// **'6 caractères minimum'**
  String get pwdMinHint;

  /// No description provided for @pwdConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le nouveau mot de passe'**
  String get pwdConfirm;

  /// No description provided for @lotOldStock.
  ///
  /// In fr, this message translates to:
  /// **'Stock d\'avant les arrivages'**
  String get lotOldStock;

  /// No description provided for @lotArrival.
  ///
  /// In fr, this message translates to:
  /// **'Arrivage'**
  String get lotArrival;

  /// No description provided for @lotSellFrom.
  ///
  /// In fr, this message translates to:
  /// **'Vendre depuis l\'arrivage'**
  String get lotSellFrom;

  /// No description provided for @lotChoice.
  ///
  /// In fr, this message translates to:
  /// **'{nom} (reste {reste})'**
  String lotChoice(String nom, String reste);

  /// No description provided for @livMsgRest.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {client}, le reste de votre marchandise ({liste}) vous attend chez {boutique}. '**
  String livMsgRest(String client, String liste, String boutique);

  /// No description provided for @livMsgAll.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {client}, votre marchandise ({liste}) vous attend chez {boutique}. '**
  String livMsgAll(String client, String liste, String boutique);

  /// No description provided for @livMsgLate.
  ///
  /// In fr, this message translates to:
  /// **'La date de retrait ({date}) est dépassée : merci de passer la récupérer au plus vite. '**
  String livMsgLate(String date);

  /// No description provided for @livMsgBefore.
  ///
  /// In fr, this message translates to:
  /// **'Merci de passer la retirer avant le {date}. '**
  String livMsgBefore(String date);

  /// No description provided for @livMsgToPay.
  ///
  /// In fr, this message translates to:
  /// **'Reste à payer : {montant}. '**
  String livMsgToPay(String montant);

  /// No description provided for @livMsgThanks.
  ///
  /// In fr, this message translates to:
  /// **'Merci !'**
  String get livMsgThanks;

  /// No description provided for @lotProposed.
  ///
  /// In fr, this message translates to:
  /// **'proposé'**
  String get lotProposed;

  /// No description provided for @cloByCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Par devise (fond + ventes en espèces)'**
  String get cloByCurrency;

  /// No description provided for @cloDollars.
  ///
  /// In fr, this message translates to:
  /// **'Dollars'**
  String get cloDollars;

  /// No description provided for @cloFrancs.
  ///
  /// In fr, this message translates to:
  /// **'Francs'**
  String get cloFrancs;

  /// No description provided for @cloExpCounted.
  ///
  /// In fr, this message translates to:
  /// **'attendu {attendu} · compté {compte}'**
  String cloExpCounted(String attendu, String compte);

  /// No description provided for @cloByCurrencyNote.
  ///
  /// In fr, this message translates to:
  /// **'Les dettes, dépenses et dépôts ne sont pas séparés par devise : cette comparaison est juste quand la journée n\'a surtout que des ventes.'**
  String get cloByCurrencyNote;

  /// No description provided for @accMsgBalance.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {nom}, votre solde chez {boutique} est de {solde}.'**
  String accMsgBalance(String nom, String boutique, String solde);

  /// No description provided for @accMsgLast.
  ///
  /// In fr, this message translates to:
  /// **'Derniers mouvements :'**
  String get accMsgLast;

  /// No description provided for @accMsgThanks.
  ///
  /// In fr, this message translates to:
  /// **'Merci de votre confiance !'**
  String get accMsgThanks;

  /// No description provided for @accMvtDeposit.
  ///
  /// In fr, this message translates to:
  /// **'Dépôt'**
  String get accMvtDeposit;

  /// No description provided for @logWrong.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant (ou e-mail) ou mot de passe incorrect.'**
  String get logWrong;

  /// No description provided for @logDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Ce compte est suspendu. Contactez le patron.'**
  String get logDisabled;

  /// No description provided for @logNoInternet.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion internet. Vérifiez votre réseau.'**
  String get logNoInternet;

  /// No description provided for @logError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de connexion.'**
  String get logError;

  /// No description provided for @logNoProfile.
  ///
  /// In fr, this message translates to:
  /// **'Aucun profil trouvé pour ce compte.'**
  String get logNoProfile;

  /// No description provided for @logOk.
  ///
  /// In fr, this message translates to:
  /// **'Connexion réussie !'**
  String get logOk;

  /// No description provided for @logWelcome.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue {nom} !'**
  String logWelcome(String nom);

  /// No description provided for @logDbError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur d\'accès aux données : {erreur}'**
  String logDbError(String erreur);

  /// No description provided for @fillAll.
  ///
  /// In fr, this message translates to:
  /// **'Remplissez tous les champs.'**
  String get fillAll;

  /// No description provided for @logEnterPhone.
  ///
  /// In fr, this message translates to:
  /// **'Entrez un numéro de téléphone.'**
  String get logEnterPhone;

  /// No description provided for @logSmsError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur SMS : {erreur}'**
  String logSmsError(String erreur);

  /// No description provided for @logSmsSent.
  ///
  /// In fr, this message translates to:
  /// **'Code SMS envoyé !'**
  String get logSmsSent;

  /// No description provided for @logEnterCode.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez le code reçu.'**
  String get logEnterCode;

  /// No description provided for @logBadCode.
  ///
  /// In fr, this message translates to:
  /// **'Code SMS invalide.'**
  String get logBadCode;

  /// No description provided for @logWithPhone.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter avec un numéro'**
  String get logWithPhone;

  /// No description provided for @logWithId.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter par identifiant ou e-mail'**
  String get logWithId;

  /// No description provided for @logIdLabel.
  ///
  /// In fr, this message translates to:
  /// **'E-mail ou identifiant'**
  String get logIdLabel;

  /// No description provided for @logIdHelp.
  ///
  /// In fr, this message translates to:
  /// **'Employé : tapez l\'identifiant reçu du patron'**
  String get logIdHelp;

  /// No description provided for @logPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get logPassword;

  /// No description provided for @logSignIn.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get logSignIn;

  /// No description provided for @logPhoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone (ex : +243970000000)'**
  String get logPhoneLabel;

  /// No description provided for @logSendSms.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le code SMS'**
  String get logSendSms;

  /// No description provided for @logCodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code à 6 chiffres reçu par SMS'**
  String get logCodeLabel;

  /// No description provided for @logValidateCode.
  ///
  /// In fr, this message translates to:
  /// **'Valider le code'**
  String get logValidateCode;

  /// No description provided for @logNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau sur Nguli ?'**
  String get logNew;

  /// No description provided for @logCreateBusiness.
  ///
  /// In fr, this message translates to:
  /// **'Créer une entreprise'**
  String get logCreateBusiness;

  /// No description provided for @regDone.
  ///
  /// In fr, this message translates to:
  /// **'Entreprise et compte créés avec succès !'**
  String get regDone;

  /// No description provided for @regError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'inscription : {erreur}'**
  String regError(String erreur);

  /// No description provided for @regCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon entreprise'**
  String get regCreate;

  /// No description provided for @regJoin.
  ///
  /// In fr, this message translates to:
  /// **'Rejoignez Nguli'**
  String get regJoin;

  /// No description provided for @regIntro.
  ///
  /// In fr, this message translates to:
  /// **'Configurez votre entreprise et gérez votre stock en toute simplicité.'**
  String get regIntro;

  /// No description provided for @regBusinessName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de l\'entreprise *'**
  String get regBusinessName;

  /// No description provided for @regBusinessHint.
  ///
  /// In fr, this message translates to:
  /// **'ex : Établissement La Grâce'**
  String get regBusinessHint;

  /// No description provided for @regBusinessNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez le nom de votre entreprise'**
  String get regBusinessNeeded;

  /// No description provided for @regManagerName.
  ///
  /// In fr, this message translates to:
  /// **'Votre nom complet *'**
  String get regManagerName;

  /// No description provided for @regNameNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez votre nom'**
  String get regNameNeeded;

  /// No description provided for @regPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone (facultatif)'**
  String get regPhone;

  /// No description provided for @regEmail.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail *'**
  String get regEmail;

  /// No description provided for @regEmailNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez une adresse e-mail'**
  String get regEmailNeeded;

  /// No description provided for @regEmailInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez une adresse e-mail valide'**
  String get regEmailInvalid;

  /// No description provided for @regPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe *'**
  String get regPassword;

  /// No description provided for @regConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le mot de passe *'**
  String get regConfirm;

  /// No description provided for @regCreating.
  ///
  /// In fr, this message translates to:
  /// **'Création du compte…'**
  String get regCreating;

  /// No description provided for @regHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà un compte ?'**
  String get regHaveAccount;

  /// No description provided for @cloOldSalesFc.
  ///
  /// In fr, this message translates to:
  /// **'Anciennes ventes : monnaie supposée rendue en francs.'**
  String get cloOldSalesFc;

  /// No description provided for @accMvtCredit.
  ///
  /// In fr, this message translates to:
  /// **'Avoir (retour)'**
  String get accMvtCredit;

  /// No description provided for @accMvtPurchase.
  ///
  /// In fr, this message translates to:
  /// **'Achat'**
  String get accMvtPurchase;

  /// No description provided for @accMvtWithdrawal.
  ///
  /// In fr, this message translates to:
  /// **'Retrait'**
  String get accMvtWithdrawal;

  /// No description provided for @impConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer l\'import'**
  String get impConfirm;

  /// No description provided for @impConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'{nouveaux} nouveau(x) produit(s)\n{maj} produit(s) mis à jour\n{ignores} ligne(s) ignorée(s)\n\n'**
  String impConfirmBody(String nouveaux, String maj, String ignores);

  /// No description provided for @impImport.
  ///
  /// In fr, this message translates to:
  /// **'Importer'**
  String get impImport;

  /// No description provided for @impSaving.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement…'**
  String get impSaving;

  /// No description provided for @impSavingProgress.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement : {fait} / {total}'**
  String impSavingProgress(String fait, String total);

  /// No description provided for @impDone.
  ///
  /// In fr, this message translates to:
  /// **'Import terminé'**
  String get impDone;

  /// No description provided for @impDoneBody.
  ///
  /// In fr, this message translates to:
  /// **'🟢 {nouveaux} nouveau(x) produit(s)\n🔵 {maj} produit(s) mis à jour\n⚪ {ignores} ligne(s) ignorée(s)'**
  String impDoneBody(String nouveaux, String maj, String ignores);

  /// No description provided for @impColMissing.
  ///
  /// In fr, this message translates to:
  /// **'non trouvée'**
  String get impColMissing;

  /// No description provided for @impCheck.
  ///
  /// In fr, this message translates to:
  /// **'À vérifier : {doute}'**
  String impCheck(String doute);

  /// No description provided for @impFileLine.
  ///
  /// In fr, this message translates to:
  /// **'📄 Fichier : {nom}'**
  String impFileLine(String nom);

  /// No description provided for @impCodeQty.
  ///
  /// In fr, this message translates to:
  /// **'Code : {code} • Qté : {qte}'**
  String impCodeQty(String code, String qte);

  /// No description provided for @impAlready.
  ///
  /// In fr, this message translates to:
  /// **'📦 Déjà en stock : {nom}'**
  String impAlready(String nom);

  /// No description provided for @impCodeStock.
  ///
  /// In fr, this message translates to:
  /// **'Code : {code} • Stock : {stock}'**
  String impCodeStock(String code, String stock);

  /// No description provided for @impSame.
  ///
  /// In fr, this message translates to:
  /// **'Même produit'**
  String get impSame;

  /// No description provided for @impNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau produit'**
  String get impNew;

  /// No description provided for @impStockChange.
  ///
  /// In fr, this message translates to:
  /// **'Stock : {avant} → {apres}'**
  String impStockChange(String avant, String apres);

  /// No description provided for @impWillCreate.
  ///
  /// In fr, this message translates to:
  /// **'Un nouveau produit sera créé ({qte} pièce(s)).'**
  String impWillCreate(String qte);

  /// No description provided for @impNewLine.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau produit • Qté : {qte}{code}\nPrix achat : {achat} • Prix vente : {vente}'**
  String impNewLine(String qte, String code, String achat, String vente);

  /// No description provided for @impExistsLine.
  ///
  /// In fr, this message translates to:
  /// **'Existe déjà{nom} • Stock : {avant} → {apres}\nPrix achat : {achat} • Prix vente : {vente}'**
  String impExistsLine(
      String nom, String avant, String apres, String achat, String vente);

  /// No description provided for @impSkipped.
  ///
  /// In fr, this message translates to:
  /// **'Ligne {n} ignorée : {raison}'**
  String impSkipped(String n, String raison);

  /// No description provided for @impPreview.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu de l\'import'**
  String get impPreview;

  /// No description provided for @impColumns.
  ///
  /// In fr, this message translates to:
  /// **'Colonnes reconnues :'**
  String get impColumns;

  /// No description provided for @impColCode.
  ///
  /// In fr, this message translates to:
  /// **'Code-barres'**
  String get impColCode;

  /// No description provided for @impColName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get impColName;

  /// No description provided for @impColQty.
  ///
  /// In fr, this message translates to:
  /// **'Quantité'**
  String get impColQty;

  /// No description provided for @impColCost.
  ///
  /// In fr, this message translates to:
  /// **'Prix d\'achat'**
  String get impColCost;

  /// No description provided for @impColPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix de vente'**
  String get impColPrice;

  /// No description provided for @impNoHeader.
  ///
  /// In fr, this message translates to:
  /// **'Pas de ligne de titres : l\'ordre A=Code, B=Nom, C=Qté, D=Prix achat, E=Prix vente est utilisé.'**
  String get impNoHeader;

  /// No description provided for @impType.
  ///
  /// In fr, this message translates to:
  /// **'Type d\'import :'**
  String get impType;

  /// No description provided for @impModeArrivalInfo.
  ///
  /// In fr, this message translates to:
  /// **'Les quantités du fichier sont AJOUTÉES au stock actuel (nouvelle marchandise reçue).'**
  String get impModeArrivalInfo;

  /// No description provided for @impModeInventoryInfo.
  ///
  /// In fr, this message translates to:
  /// **'Le stock est REMPLACÉ par les quantités du fichier (après un comptage physique).'**
  String get impModeInventoryInfo;

  /// No description provided for @impSupplier.
  ///
  /// In fr, this message translates to:
  /// **'Fournisseur'**
  String get impSupplier;

  /// No description provided for @impListNo.
  ///
  /// In fr, this message translates to:
  /// **'N° de la liste'**
  String get impListNo;

  /// No description provided for @impChipNew.
  ///
  /// In fr, this message translates to:
  /// **'{n} nouveau(x)'**
  String impChipNew(String n);

  /// No description provided for @impChipUpd.
  ///
  /// In fr, this message translates to:
  /// **'{n} mis à jour'**
  String impChipUpd(String n);

  /// No description provided for @impChipSkip.
  ///
  /// In fr, this message translates to:
  /// **'{n} ignoré(s)'**
  String impChipSkip(String n);

  /// No description provided for @impChipCheck.
  ///
  /// In fr, this message translates to:
  /// **'{n} à vérifier'**
  String impChipCheck(String n);

  /// No description provided for @impToCheck.
  ///
  /// In fr, this message translates to:
  /// **'{n} produit(s) à vérifier (en orange) : choisissez pour chacun.'**
  String impToCheck(String n);

  /// No description provided for @impChecked.
  ///
  /// In fr, this message translates to:
  /// **'Produits vérifiés ✔ (vous pouvez encore changer)'**
  String get impChecked;

  /// No description provided for @impAllSame.
  ///
  /// In fr, this message translates to:
  /// **'Tous : même produit'**
  String get impAllSame;

  /// No description provided for @impAllNew.
  ///
  /// In fr, this message translates to:
  /// **'Tous : nouveau produit'**
  String get impAllNew;

  /// No description provided for @impEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit trouvé dans ce fichier.'**
  String get impEmpty;

  /// No description provided for @impChooseFirst.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez d\'abord : {n} à vérifier'**
  String impChooseFirst(String n);

  /// No description provided for @impImportN.
  ///
  /// In fr, this message translates to:
  /// **'Importer {n} produit(s)'**
  String impImportN(String n);

  /// No description provided for @impModeArrivalWarn.
  ///
  /// In fr, this message translates to:
  /// **'Mode ARRIVAGE : les quantités seront AJOUTÉES au stock.'**
  String get impModeArrivalWarn;

  /// No description provided for @impModeInventoryWarn.
  ///
  /// In fr, this message translates to:
  /// **'Mode INVENTAIRE : le stock sera REMPLACÉ par les quantités du fichier.'**
  String get impModeInventoryWarn;

  /// No description provided for @impOffline.
  ///
  /// In fr, this message translates to:
  /// **'Pas d\'internet : les changements seront envoyés au retour du réseau.'**
  String get impOffline;

  /// No description provided for @impUnchanged.
  ///
  /// In fr, this message translates to:
  /// **'inchangé'**
  String get impUnchanged;

  /// No description provided for @impInventory.
  ///
  /// In fr, this message translates to:
  /// **'Inventaire'**
  String get impInventory;

  /// No description provided for @arrTitle.
  ///
  /// In fr, this message translates to:
  /// **'Arrivages (packing lists)'**
  String get arrTitle;

  /// No description provided for @arrEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun arrivage pour le moment.\n\nImportez une packing list en mode « Arrivage » (Stock → Importer) : elle apparaîtra ici avec son fournisseur et ses produits.'**
  String get arrEmpty;

  /// No description provided for @arrNo.
  ///
  /// In fr, this message translates to:
  /// **'N° {n}'**
  String arrNo(String n);

  /// No description provided for @arrNoSupplier.
  ///
  /// In fr, this message translates to:
  /// **'Fournisseur non indiqué'**
  String get arrNoSupplier;

  /// No description provided for @arrListLine.
  ///
  /// In fr, this message translates to:
  /// **'{date} · {boutique}\n{produits} produit(s) · {pieces} pièce(s)'**
  String arrListLine(
      String date, String boutique, String produits, String pieces);

  /// No description provided for @arrNoNet.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion internet : réessayez.'**
  String get arrNoNet;

  /// No description provided for @arrCancelQ.
  ///
  /// In fr, this message translates to:
  /// **'Annuler cet arrivage ?'**
  String get arrCancelQ;

  /// No description provided for @arrCancelBody.
  ///
  /// In fr, this message translates to:
  /// **'Les quantités de cette packing list seront RETIRÉES du stock ({pieces} pièce(s)). Les prix modifiés par l\'import ne changent pas.'**
  String arrCancelBody(String pieces);

  /// No description provided for @no.
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get no;

  /// No description provided for @arrCancelBtn.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l\'arrivage'**
  String get arrCancelBtn;

  /// No description provided for @arrCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Arrivage annulé.'**
  String get arrCancelled;

  /// No description provided for @arrCancelOffline.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion : l\'annulation partira au retour d\'internet.'**
  String get arrCancelOffline;

  /// No description provided for @arrCancelError.
  ///
  /// In fr, this message translates to:
  /// **'Annulation impossible : {erreur}'**
  String arrCancelError(String erreur);

  /// No description provided for @arrSheet.
  ///
  /// In fr, this message translates to:
  /// **'Fiche d\'arrivage'**
  String get arrSheet;

  /// No description provided for @arrNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Arrivage introuvable.'**
  String get arrNotFound;

  /// No description provided for @arrPlNo.
  ///
  /// In fr, this message translates to:
  /// **'Packing list n° {n}'**
  String arrPlNo(String n);

  /// No description provided for @arrReceived.
  ///
  /// In fr, this message translates to:
  /// **'Reçu le {date}'**
  String arrReceived(String date);

  /// No description provided for @arrShop.
  ///
  /// In fr, this message translates to:
  /// **'Boutique : {nom}'**
  String arrShop(String nom);

  /// No description provided for @arrFile.
  ///
  /// In fr, this message translates to:
  /// **'Fichier : {nom}'**
  String arrFile(String nom);

  /// No description provided for @arrCounts.
  ///
  /// In fr, this message translates to:
  /// **'{produits} produit(s) · {pieces} pièce(s)'**
  String arrCounts(String produits, String pieces);

  /// No description provided for @arrCancelledOn.
  ///
  /// In fr, this message translates to:
  /// **'ANNULÉ le {date}'**
  String arrCancelledOn(String date);

  /// No description provided for @arrSales.
  ///
  /// In fr, this message translates to:
  /// **'Ventes de cet arrivage'**
  String get arrSales;

  /// No description provided for @arrSoldLeft.
  ///
  /// In fr, this message translates to:
  /// **'Vendu : {vendu} pièce(s) · Reste : {reste} pièce(s)'**
  String arrSoldLeft(String vendu, String reste);

  /// No description provided for @arrRevenue.
  ///
  /// In fr, this message translates to:
  /// **'Argent des ventes : {montant}'**
  String arrRevenue(String montant);

  /// No description provided for @arrCost.
  ///
  /// In fr, this message translates to:
  /// **'Coût des pièces vendues : {montant}'**
  String arrCost(String montant);

  /// No description provided for @arrProfit.
  ///
  /// In fr, this message translates to:
  /// **'Bénéfice : {montant}'**
  String arrProfit(String montant);

  /// No description provided for @arrOldestFirst.
  ///
  /// In fr, this message translates to:
  /// **'Nguli propose d\'abord le stock le plus ancien ; le vendeur peut en choisir un autre.'**
  String get arrOldestFirst;

  /// No description provided for @arrLineCost.
  ///
  /// In fr, this message translates to:
  /// **'Achat {montant}'**
  String arrLineCost(String montant);

  /// No description provided for @arrLinePrice.
  ///
  /// In fr, this message translates to:
  /// **'Vente {montant}'**
  String arrLinePrice(String montant);

  /// No description provided for @arrLineNew.
  ///
  /// In fr, this message translates to:
  /// **'nouveau produit'**
  String get arrLineNew;

  /// No description provided for @arrLineStats.
  ///
  /// In fr, this message translates to:
  /// **'Vendu {vendu} · reste {reste} · bénéfice {benefice}'**
  String arrLineStats(String vendu, String reste, String benefice);

  /// No description provided for @arrCancelThis.
  ///
  /// In fr, this message translates to:
  /// **'Annuler cet arrivage'**
  String get arrCancelThis;

  /// No description provided for @stockImportExcel.
  ///
  /// In fr, this message translates to:
  /// **'Fichier Excel / CSV'**
  String get stockImportExcel;

  /// No description provided for @stockImportPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo de facture (IA)'**
  String get stockImportPhoto;

  /// No description provided for @arrMainShop.
  ///
  /// In fr, this message translates to:
  /// **'Boutique principale'**
  String get arrMainShop;

  /// No description provided for @arrCancelledTag.
  ///
  /// In fr, this message translates to:
  /// **'ANNULÉ'**
  String get arrCancelledTag;

  /// No description provided for @arrCancelMissing.
  ///
  /// In fr, this message translates to:
  /// **'{n} pièce(s) ne sont plus en stock (déjà vendues ou sorties) : le stock de ces produits deviendra négatif.'**
  String arrCancelMissing(String n);

  /// No description provided for @arrCancelDeleted.
  ///
  /// In fr, this message translates to:
  /// **'{n} produit(s) ont été supprimés depuis : ils sont ignorés.'**
  String arrCancelDeleted(String n);

  /// No description provided for @trfOnly.
  ///
  /// In fr, this message translates to:
  /// **'« {nom} » : seulement {dispo} disponible(s) à {boutique}.'**
  String trfOnly(String nom, String dispo, String boutique);

  /// No description provided for @trfConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le transfert'**
  String get trfConfirm;

  /// No description provided for @trfTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total : {n} article(s)'**
  String trfTotal(String n);

  /// No description provided for @trfDo.
  ///
  /// In fr, this message translates to:
  /// **'Transférer'**
  String get trfDo;

  /// No description provided for @trfOffline.
  ///
  /// In fr, this message translates to:
  /// **'Transfert enregistré hors ligne : il sera envoyé au retour du réseau.'**
  String get trfOffline;

  /// No description provided for @trfDone.
  ///
  /// In fr, this message translates to:
  /// **'Transfert effectué : {de} → {vers}'**
  String trfDone(String de, String vers);

  /// No description provided for @trfTitle.
  ///
  /// In fr, this message translates to:
  /// **'Transferts de stock'**
  String get trfTitle;

  /// No description provided for @accessRestricted.
  ///
  /// In fr, this message translates to:
  /// **'Accès réservé'**
  String get accessRestricted;

  /// No description provided for @oneShopOnly.
  ///
  /// In fr, this message translates to:
  /// **'Une seule boutique'**
  String get oneShopOnly;

  /// No description provided for @searchProduct.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un produit…'**
  String get searchProduct;

  /// No description provided for @trfAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout transférer'**
  String get trfAll;

  /// No description provided for @trfNoProduct.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit disponible'**
  String get trfNoProduct;

  /// No description provided for @trfChooseQty.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez les quantités'**
  String get trfChooseQty;

  /// No description provided for @trfSummary.
  ///
  /// In fr, this message translates to:
  /// **'{articles} article(s) • {produits} produit(s)'**
  String trfSummary(String articles, String produits);

  /// No description provided for @trfAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Disponible : {n}'**
  String trfAvailable(String n);

  /// No description provided for @trfQtyMax.
  ///
  /// In fr, this message translates to:
  /// **'Quantité (max {n})'**
  String trfQtyMax(String n);

  /// No description provided for @trfNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun transfert'**
  String get trfNone;

  /// No description provided for @trfTabNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau'**
  String get trfTabNew;

  /// No description provided for @trfTabHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get trfTabHistory;

  /// No description provided for @pbSavedOffline.
  ///
  /// In fr, this message translates to:
  /// **'{n} prix enregistrés hors ligne (envoyés au retour du réseau)'**
  String pbSavedOffline(String n);

  /// No description provided for @pbSaved.
  ///
  /// In fr, this message translates to:
  /// **'{n} prix enregistrés'**
  String pbSaved(String n);

  /// No description provided for @pbChooseShop.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la boutique…'**
  String get pbChooseShop;

  /// No description provided for @pbPickShop.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une boutique'**
  String get pbPickShop;

  /// No description provided for @pbEmptyNormal.
  ///
  /// In fr, this message translates to:
  /// **'Champ vide = prix normal'**
  String get pbEmptyNormal;

  /// No description provided for @pbChanged.
  ///
  /// In fr, this message translates to:
  /// **'{n} prix modifié(s)'**
  String pbChanged(String n);

  /// No description provided for @pbTitle.
  ///
  /// In fr, this message translates to:
  /// **'Prix par boutique'**
  String get pbTitle;

  /// No description provided for @pbNormal.
  ///
  /// In fr, this message translates to:
  /// **'Prix normal : {prix}'**
  String pbNormal(String prix);

  /// No description provided for @trfNeedStock.
  ///
  /// In fr, this message translates to:
  /// **'Il faut l\'autorisation « Gérer le stock » pour faire des transferts.'**
  String get trfNeedStock;

  /// No description provided for @trfNeedTwoShops.
  ///
  /// In fr, this message translates to:
  /// **'Créez au moins 2 boutiques (Paramètres → Mes boutiques) pour transférer du stock.'**
  String get trfNeedTwoShops;

  /// No description provided for @trfAllSearch.
  ///
  /// In fr, this message translates to:
  /// **'Tout (recherche)'**
  String get trfAllSearch;

  /// No description provided for @trfNoStock.
  ///
  /// In fr, this message translates to:
  /// **'Cette boutique n\'a pas de stock à transférer.'**
  String get trfNoStock;

  /// No description provided for @trfNoneInfo.
  ///
  /// In fr, this message translates to:
  /// **'Les transferts effectués apparaîtront ici.'**
  String get trfNoneInfo;

  /// No description provided for @pbNeedStock.
  ///
  /// In fr, this message translates to:
  /// **'Il faut l\'autorisation « Gérer le stock » pour modifier les prix.'**
  String get pbNeedStock;

  /// No description provided for @pbNeedTwoShops.
  ///
  /// In fr, this message translates to:
  /// **'Créez au moins 2 boutiques pour définir des prix différents.'**
  String get pbNeedTwoShops;

  /// No description provided for @pbPickShopInfo.
  ///
  /// In fr, this message translates to:
  /// **'Puis saisissez le prix de vente de chaque produit dans cette boutique.'**
  String get pbPickShopInfo;

  /// No description provided for @repColAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant ({devise})'**
  String repColAmount(String devise);

  /// No description provided for @repToday.
  ///
  /// In fr, this message translates to:
  /// **'AUJOURD\'HUI'**
  String get repToday;

  /// No description provided for @repYesterday.
  ///
  /// In fr, this message translates to:
  /// **'HIER'**
  String get repYesterday;

  /// No description provided for @rep7Days.
  ///
  /// In fr, this message translates to:
  /// **'7 JOURS'**
  String get rep7Days;

  /// No description provided for @repThisMonth.
  ///
  /// In fr, this message translates to:
  /// **'CE MOIS'**
  String get repThisMonth;

  /// No description provided for @repLastMonth.
  ///
  /// In fr, this message translates to:
  /// **'MOIS DERNIER'**
  String get repLastMonth;

  /// No description provided for @repThisYear.
  ///
  /// In fr, this message translates to:
  /// **'CETTE ANNÉE'**
  String get repThisYear;

  /// No description provided for @repDates.
  ///
  /// In fr, this message translates to:
  /// **'DATES…'**
  String get repDates;

  /// No description provided for @repColItem.
  ///
  /// In fr, this message translates to:
  /// **'Poste'**
  String get repColItem;

  /// No description provided for @repGross.
  ///
  /// In fr, this message translates to:
  /// **'Ventes brutes'**
  String get repGross;

  /// No description provided for @repReturns.
  ///
  /// In fr, this message translates to:
  /// **'Retours et annulations'**
  String get repReturns;

  /// No description provided for @repNetSales.
  ///
  /// In fr, this message translates to:
  /// **'CHIFFRE D\'AFFAIRES NET'**
  String get repNetSales;

  /// No description provided for @repCogs.
  ///
  /// In fr, this message translates to:
  /// **'Coût des marchandises vendues'**
  String get repCogs;

  /// No description provided for @repGrossMargin.
  ///
  /// In fr, this message translates to:
  /// **'MARGE BRUTE'**
  String get repGrossMargin;

  /// No description provided for @repOtherIncome.
  ///
  /// In fr, this message translates to:
  /// **'Autres produits (acomptes conservés)'**
  String get repOtherIncome;

  /// No description provided for @repOfWhich.
  ///
  /// In fr, this message translates to:
  /// **'dont {nom}'**
  String repOfWhich(String nom);

  /// No description provided for @repLosses.
  ///
  /// In fr, this message translates to:
  /// **'Pertes (articles abîmés)'**
  String get repLosses;

  /// No description provided for @repNet.
  ///
  /// In fr, this message translates to:
  /// **'RÉSULTAT NET'**
  String get repNet;

  /// No description provided for @repNbSales.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de ventes'**
  String get repNbSales;

  /// No description provided for @repAvgBasket.
  ///
  /// In fr, this message translates to:
  /// **'Panier moyen'**
  String get repAvgBasket;

  /// No description provided for @repCashedLong.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé (payé à la vente)'**
  String get repCashedLong;

  /// No description provided for @repCreditsLong.
  ///
  /// In fr, this message translates to:
  /// **'Crédits accordés (reste à payer)'**
  String get repCreditsLong;

  /// No description provided for @repByShopUp.
  ///
  /// In fr, this message translates to:
  /// **'PAR BOUTIQUE'**
  String get repByShopUp;

  /// No description provided for @repShopSales.
  ///
  /// In fr, this message translates to:
  /// **'CA net / nombre de ventes'**
  String get repShopSales;

  /// No description provided for @repShopCash.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé / crédits'**
  String get repShopCash;

  /// No description provided for @repStockCost.
  ///
  /// In fr, this message translates to:
  /// **'Stock (prix d\'achat)'**
  String get repStockCost;

  /// No description provided for @repBySellerUp.
  ///
  /// In fr, this message translates to:
  /// **'PAR VENDEUR'**
  String get repBySellerUp;

  /// No description provided for @repSellerLine.
  ///
  /// In fr, this message translates to:
  /// **'{nom} ({n} vente(s))'**
  String repSellerLine(String nom, String n);

  /// No description provided for @repTopUp.
  ///
  /// In fr, this message translates to:
  /// **'PRODUITS LES PLUS VENDUS'**
  String get repTopUp;

  /// No description provided for @repDormantUp.
  ///
  /// In fr, this message translates to:
  /// **'NE BOUGENT PAS (en stock, aucune vente)'**
  String get repDormantUp;

  /// No description provided for @repFull.
  ///
  /// In fr, this message translates to:
  /// **'Rapport complet {periode}'**
  String repFull(String periode);

  /// No description provided for @repFromTo.
  ///
  /// In fr, this message translates to:
  /// **'du {debut} au {fin}'**
  String repFromTo(String debut, String fin);

  /// No description provided for @repAllShops.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les boutiques'**
  String get repAllShops;

  /// No description provided for @repIncomeStatement.
  ///
  /// In fr, this message translates to:
  /// **'Compte de résultat'**
  String get repIncomeStatement;

  /// No description provided for @repExportExcel.
  ///
  /// In fr, this message translates to:
  /// **'Exporter vers Excel'**
  String get repExportExcel;

  /// No description provided for @repPrintPdf.
  ///
  /// In fr, this message translates to:
  /// **'Imprimer / PDF'**
  String get repPrintPdf;

  /// No description provided for @repExpError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur dépenses : {erreur}'**
  String repExpError(String erreur);

  /// No description provided for @repLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les données : {erreur}'**
  String repLoadError(String erreur);

  /// No description provided for @repSearchClient.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un client'**
  String get repSearchClient;

  /// No description provided for @repPaidAtSale.
  ///
  /// In fr, this message translates to:
  /// **'{devise} • payé à la vente'**
  String repPaidAtSale(String devise);

  /// No description provided for @repCreditsGiven.
  ///
  /// In fr, this message translates to:
  /// **'Crédits accordés'**
  String get repCreditsGiven;

  /// No description provided for @repLeftToPay.
  ///
  /// In fr, this message translates to:
  /// **'{devise} • reste à payer'**
  String repLeftToPay(String devise);

  /// No description provided for @repTapDetail.
  ///
  /// In fr, this message translates to:
  /// **'Touchez une ligne pour le détail'**
  String get repTapDetail;

  /// No description provided for @repByShop.
  ///
  /// In fr, this message translates to:
  /// **'Par boutique'**
  String get repByShop;

  /// No description provided for @repTop.
  ///
  /// In fr, this message translates to:
  /// **'Produits les plus vendus'**
  String get repTop;

  /// No description provided for @repDormant.
  ///
  /// In fr, this message translates to:
  /// **'Ne bougent pas'**
  String get repDormant;

  /// No description provided for @repAmountsNote.
  ///
  /// In fr, this message translates to:
  /// **'Montants en {devise} • Comparaison avec la période précédente de même durée.'**
  String repAmountsNote(String devise);

  /// No description provided for @repVsPrevNone.
  ///
  /// In fr, this message translates to:
  /// **'— vs période préc.'**
  String get repVsPrevNone;

  /// No description provided for @repVsPrev.
  ///
  /// In fr, this message translates to:
  /// **'{pct} % vs période préc.'**
  String repVsPrev(String pct);

  /// No description provided for @repNoActivity.
  ///
  /// In fr, this message translates to:
  /// **'Aucune activité sur cette période'**
  String get repNoActivity;

  /// No description provided for @repNetMargin.
  ///
  /// In fr, this message translates to:
  /// **'Marge nette'**
  String get repNetMargin;

  /// No description provided for @repNetSalesShort.
  ///
  /// In fr, this message translates to:
  /// **'CA net'**
  String get repNetSalesShort;

  /// No description provided for @repGrossMarginShort.
  ///
  /// In fr, this message translates to:
  /// **'Marge brute'**
  String get repGrossMarginShort;

  /// No description provided for @repBasket.
  ///
  /// In fr, this message translates to:
  /// **'Panier {montant}'**
  String repBasket(String montant);

  /// No description provided for @repDepositsKept.
  ///
  /// In fr, this message translates to:
  /// **'Acomptes conservés'**
  String get repDepositsKept;

  /// No description provided for @repLossesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pertes : articles abîmés'**
  String get repLossesTitle;

  /// No description provided for @repNoData.
  ///
  /// In fr, this message translates to:
  /// **'Aucune donnée sur cette période'**
  String get repNoData;

  /// No description provided for @repSalesShort.
  ///
  /// In fr, this message translates to:
  /// **'CA'**
  String get repSalesShort;

  /// No description provided for @repNbShort.
  ///
  /// In fr, this message translates to:
  /// **'Ventes'**
  String get repNbShort;

  /// No description provided for @repCreditsShort.
  ///
  /// In fr, this message translates to:
  /// **'Crédits'**
  String get repCreditsShort;

  /// No description provided for @repStockShort.
  ///
  /// In fr, this message translates to:
  /// **'Stock (achat)'**
  String get repStockShort;

  /// No description provided for @repNSales.
  ///
  /// In fr, this message translates to:
  /// **'{n} vente(s)'**
  String repNSales(String n);

  /// No description provided for @repPieces.
  ///
  /// In fr, this message translates to:
  /// **'{n} pièce(s)'**
  String repPieces(String n);

  /// No description provided for @repAndMore.
  ///
  /// In fr, this message translates to:
  /// **'… et {n} autre(s)'**
  String repAndMore(String n);

  /// No description provided for @repAllSold.
  ///
  /// In fr, this message translates to:
  /// **'Tous les produits en stock se sont vendus 👍'**
  String get repAllSold;

  /// No description provided for @repTiedUp.
  ///
  /// In fr, this message translates to:
  /// **'{n} produit(s) • {montant} immobilisés (prix d\'achat)'**
  String repTiedUp(String n, String montant);

  /// No description provided for @repStockN.
  ///
  /// In fr, this message translates to:
  /// **'Stock : {n}'**
  String repStockN(String n);

  /// No description provided for @repWhoOwes.
  ///
  /// In fr, this message translates to:
  /// **'Qui doit encore'**
  String get repWhoOwes;

  /// No description provided for @repPeriodSales.
  ///
  /// In fr, this message translates to:
  /// **'Ventes de la période'**
  String get repPeriodSales;

  /// No description provided for @repUnitCost.
  ///
  /// In fr, this message translates to:
  /// **'Prix d\'achat unitaire : {montant}'**
  String repUnitCost(String montant);

  /// No description provided for @repMarginPerItem.
  ///
  /// In fr, this message translates to:
  /// **'Marge par article'**
  String get repMarginPerItem;

  /// No description provided for @repSaleCost.
  ///
  /// In fr, this message translates to:
  /// **'Vente : {vente} | Achat : {achat}'**
  String repSaleCost(String vente, String achat);

  /// No description provided for @repExpByCat.
  ///
  /// In fr, this message translates to:
  /// **'Charges et dépenses par catégorie'**
  String get repExpByCat;

  /// No description provided for @repPctOfCosts.
  ///
  /// In fr, this message translates to:
  /// **'{pct} % des charges'**
  String repPctOfCosts(String pct);

  /// No description provided for @repNetResult.
  ///
  /// In fr, this message translates to:
  /// **'Résultat net'**
  String get repNetResult;

  /// No description provided for @repSold.
  ///
  /// In fr, this message translates to:
  /// **'Vendu'**
  String get repSold;

  /// No description provided for @repAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant'**
  String get repAmount;

  /// No description provided for @repStockValue.
  ///
  /// In fr, this message translates to:
  /// **'Stock / valeur achat'**
  String get repStockValue;

  /// No description provided for @repDormantInfo.
  ///
  /// In fr, this message translates to:
  /// **'En stock, aucune vente'**
  String get repDormantInfo;

  /// No description provided for @repCostsExpenses.
  ///
  /// In fr, this message translates to:
  /// **'Charges et dépenses'**
  String get repCostsExpenses;

  /// No description provided for @rateAdjustTip.
  ///
  /// In fr, this message translates to:
  /// **'Ajuster le taux du {devise}'**
  String rateAdjustTip(String devise);

  /// No description provided for @rateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Taux de change (USD → {code})'**
  String rateTitle(String code);

  /// No description provided for @rateAdjustInfo.
  ///
  /// In fr, this message translates to:
  /// **'Ajuster le taux officiel / marché pour {devise} :'**
  String rateAdjustInfo(String devise);

  /// No description provided for @rateUpdate.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour'**
  String get rateUpdate;

  /// No description provided for @bakTitle.
  ///
  /// In fr, this message translates to:
  /// **'💾 Sauvegarde complète'**
  String get bakTitle;

  /// No description provided for @bakInfo.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les données dans un fichier à garder (WhatsApp, Drive). Conseil : chaque semaine et avant une grosse opération.'**
  String get bakInfo;

  /// No description provided for @bakReady.
  ///
  /// In fr, this message translates to:
  /// **'💾 Sauvegarde prête'**
  String get bakReady;

  /// No description provided for @bakError.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde impossible (internet nécessaire) : {erreur}'**
  String bakError(String erreur);

  /// No description provided for @shopLabel.
  ///
  /// In fr, this message translates to:
  /// **'Boutique :'**
  String get shopLabel;

  /// No description provided for @shopDisabled.
  ///
  /// In fr, this message translates to:
  /// **'{nom} (désactivée)'**
  String shopDisabled(String nom);

  /// No description provided for @shopMemberMoved.
  ///
  /// In fr, this message translates to:
  /// **'{membre} travaille maintenant à « {boutique} »'**
  String shopMemberMoved(String membre, String boutique);

  /// No description provided for @shopChoose.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la boutique'**
  String get shopChoose;

  /// No description provided for @jrnCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'📒 Journal : qui a fait quoi'**
  String get jrnCardTitle;

  /// No description provided for @jrnCardInfo.
  ///
  /// In fr, this message translates to:
  /// **'Les actions de l\'équipe jour par jour : ventes, retours, stock, dettes…'**
  String get jrnCardInfo;

  /// No description provided for @jrnError.
  ///
  /// In fr, this message translates to:
  /// **'Journal illisible : {erreur}'**
  String jrnError(String erreur);

  /// No description provided for @jrnEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune action notée ce jour-là.'**
  String get jrnEmpty;

  /// No description provided for @jrnEveryone.
  ///
  /// In fr, this message translates to:
  /// **'Tout le monde'**
  String get jrnEveryone;

  /// No description provided for @cptMonths.
  ///
  /// In fr, this message translates to:
  /// **'janvier,février,mars,avril,mai,juin,juillet,août,septembre,octobre,novembre,décembre'**
  String get cptMonths;

  /// No description provided for @cptSynced.
  ///
  /// In fr, this message translates to:
  /// **'{n} ventes rattrapées avec succès !'**
  String cptSynced(String n);

  /// No description provided for @cptUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'Journal nettoyé et à jour.'**
  String get cptUpToDate;

  /// No description provided for @cptSyncError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la synchronisation : {erreur}'**
  String cptSyncError(String erreur);

  /// No description provided for @cptCleaned.
  ///
  /// In fr, this message translates to:
  /// **'Nettoyage terminé : {n} écriture(s) obsolète(s) supprimée(s).'**
  String cptCleaned(String n);

  /// No description provided for @cptNothingToClean.
  ///
  /// In fr, this message translates to:
  /// **'Aucune écriture obsolète trouvée.'**
  String get cptNothingToClean;

  /// No description provided for @cptCleanError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors du nettoyage : {erreur}'**
  String cptCleanError(String erreur);

  /// No description provided for @cptExportingPdf.
  ///
  /// In fr, this message translates to:
  /// **'Exportation du Grand Livre PDF en cours…'**
  String get cptExportingPdf;

  /// No description provided for @cptExportingCsv.
  ///
  /// In fr, this message translates to:
  /// **'Exportation CSV / Excel en cours…'**
  String get cptExportingCsv;

  /// No description provided for @cptReversed.
  ///
  /// In fr, this message translates to:
  /// **'Écriture extournée avec succès.'**
  String get cptReversed;

  /// No description provided for @cptReverseError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'extourne : {erreur}'**
  String cptReverseError(String erreur);

  /// No description provided for @cptConfirmDelete.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la suppression'**
  String get cptConfirmDelete;

  /// No description provided for @cptDeleteQ.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer cette écriture comptable ?'**
  String get cptDeleteQ;

  /// No description provided for @cptDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Écriture supprimée.'**
  String get cptDeleted;

  /// No description provided for @cptDeleteError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la suppression : {erreur}'**
  String cptDeleteError(String erreur);

  /// No description provided for @cptTitle.
  ///
  /// In fr, this message translates to:
  /// **'Comptabilité SYSCOHADA'**
  String get cptTitle;

  /// No description provided for @cptExportPdf.
  ///
  /// In fr, this message translates to:
  /// **'Exporter le Grand Livre PDF'**
  String get cptExportPdf;

  /// No description provided for @cptSyncTip.
  ///
  /// In fr, this message translates to:
  /// **'Synchroniser / rattraper les ventes'**
  String get cptSyncTip;

  /// No description provided for @cptCleanDup.
  ///
  /// In fr, this message translates to:
  /// **'Nettoyer les doublons'**
  String get cptCleanDup;

  /// No description provided for @cptExportCsv.
  ///
  /// In fr, this message translates to:
  /// **'Exporter CSV / Excel'**
  String get cptExportCsv;

  /// No description provided for @cptTabJournal.
  ///
  /// In fr, this message translates to:
  /// **'Journal'**
  String get cptTabJournal;

  /// No description provided for @cptTabBalance.
  ///
  /// In fr, this message translates to:
  /// **'Bilan & Synthèse'**
  String get cptTabBalance;

  /// No description provided for @cptLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de chargement : {erreur}'**
  String cptLoadError(String erreur);

  /// No description provided for @cptManual.
  ///
  /// In fr, this message translates to:
  /// **'Saisie manuelle (OD)'**
  String get cptManual;

  /// No description provided for @cptSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher libellé, compte…'**
  String get cptSearch;

  /// No description provided for @cptAcc701.
  ///
  /// In fr, this message translates to:
  /// **'701 Ventes'**
  String get cptAcc701;

  /// No description provided for @cptAcc411.
  ///
  /// In fr, this message translates to:
  /// **'411 Clients'**
  String get cptAcc411;

  /// No description provided for @cptAcc419.
  ///
  /// In fr, this message translates to:
  /// **'419 Avances'**
  String get cptAcc419;

  /// No description provided for @cptAcc571.
  ///
  /// In fr, this message translates to:
  /// **'571 Caisse'**
  String get cptAcc571;

  /// No description provided for @cptAcc521.
  ///
  /// In fr, this message translates to:
  /// **'521 Banque'**
  String get cptAcc521;

  /// No description provided for @cptAcc6.
  ///
  /// In fr, this message translates to:
  /// **'Classe 6 Charges'**
  String get cptAcc6;

  /// No description provided for @cptAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get cptAll;

  /// No description provided for @cptAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get cptAccount;

  /// No description provided for @cptNoMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucune écriture ne correspond aux critères.'**
  String get cptNoMatch;

  /// No description provided for @cptCatchUp.
  ///
  /// In fr, this message translates to:
  /// **'Rattraper les ventes passées'**
  String get cptCatchUp;

  /// No description provided for @cptReverse.
  ///
  /// In fr, this message translates to:
  /// **'Extourner (annuler)'**
  String get cptReverse;

  /// No description provided for @cptSummary.
  ///
  /// In fr, this message translates to:
  /// **'Synthèse générale'**
  String get cptSummary;

  /// No description provided for @cptCash.
  ///
  /// In fr, this message translates to:
  /// **'Trésorerie globale (571/521)'**
  String get cptCash;

  /// No description provided for @cptRevenue.
  ///
  /// In fr, this message translates to:
  /// **'Chiffre d\'affaires / ventes (701)'**
  String get cptRevenue;

  /// No description provided for @cptAdvances.
  ///
  /// In fr, this message translates to:
  /// **'Avances et acomptes reçus (419)'**
  String get cptAdvances;

  /// No description provided for @cptReceivables.
  ///
  /// In fr, this message translates to:
  /// **'Créances clients (411)'**
  String get cptReceivables;

  /// No description provided for @cptCharges.
  ///
  /// In fr, this message translates to:
  /// **'Charges et achats (classe 6)'**
  String get cptCharges;

  /// No description provided for @cptResult.
  ///
  /// In fr, this message translates to:
  /// **'Résultat estimé (ventes − charges)'**
  String get cptResult;

  /// No description provided for @cptBalanceNote.
  ///
  /// In fr, this message translates to:
  /// **'Depuis le début, jusqu\'à aujourd\'hui. Les mois terminés sont résumés une fois pour aller vite.'**
  String get cptBalanceNote;

  /// No description provided for @cptRecompute.
  ///
  /// In fr, this message translates to:
  /// **'Recalculer tout le bilan'**
  String get cptRecompute;

  /// No description provided for @ecrMin2.
  ///
  /// In fr, this message translates to:
  /// **'Une écriture doit comporter au moins 2 lignes.'**
  String get ecrMin2;

  /// No description provided for @ecrNeedAmount.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez au moins un montant au débit ou au crédit.'**
  String get ecrNeedAmount;

  /// No description provided for @ecrUnbalanced.
  ///
  /// In fr, this message translates to:
  /// **'L\'écriture n\'est pas équilibrée (écart : {ecart}).'**
  String ecrUnbalanced(String ecart);

  /// No description provided for @ecrNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle écriture'**
  String get ecrNew;

  /// No description provided for @ecrEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'écriture'**
  String get ecrEdit;

  /// No description provided for @ecrDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de l\'écriture'**
  String get ecrDate;

  /// No description provided for @ecrRef.
  ///
  /// In fr, this message translates to:
  /// **'N° de pièce / réf.'**
  String get ecrRef;

  /// No description provided for @ecrLabel.
  ///
  /// In fr, this message translates to:
  /// **'Libellé de la pièce'**
  String get ecrLabel;

  /// No description provided for @ecrLines.
  ///
  /// In fr, this message translates to:
  /// **'Lignes de l\'écriture'**
  String get ecrLines;

  /// No description provided for @ecrAddLine.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une ligne'**
  String get ecrAddLine;

  /// No description provided for @ecrAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte SYSCOHADA'**
  String get ecrAccount;

  /// No description provided for @ecrAccountHint.
  ///
  /// In fr, this message translates to:
  /// **'ex : 601100'**
  String get ecrAccountHint;

  /// No description provided for @ecrAccountName.
  ///
  /// In fr, this message translates to:
  /// **'Intitulé du compte'**
  String get ecrAccountName;

  /// No description provided for @ecrAccountNameHint.
  ///
  /// In fr, this message translates to:
  /// **'ex : Achats de marchandises'**
  String get ecrAccountNameHint;

  /// No description provided for @ecrDebit.
  ///
  /// In fr, this message translates to:
  /// **'Débit'**
  String get ecrDebit;

  /// No description provided for @ecrCredit.
  ///
  /// In fr, this message translates to:
  /// **'Crédit'**
  String get ecrCredit;

  /// No description provided for @ecrTotalDebit.
  ///
  /// In fr, this message translates to:
  /// **'Total débit : {montant}'**
  String ecrTotalDebit(String montant);

  /// No description provided for @ecrTotalCredit.
  ///
  /// In fr, this message translates to:
  /// **'Total crédit : {montant}'**
  String ecrTotalCredit(String montant);

  /// No description provided for @ecrBalanced.
  ///
  /// In fr, this message translates to:
  /// **'Équilibré'**
  String get ecrBalanced;

  /// No description provided for @ecrGap.
  ///
  /// In fr, this message translates to:
  /// **'Écart : {ecart}'**
  String ecrGap(String ecart);

  /// No description provided for @rcNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun client trouvé'**
  String get rcNone;

  /// No description provided for @rcOther.
  ///
  /// In fr, this message translates to:
  /// **'Autres clients'**
  String get rcOther;

  /// No description provided for @rcSearch.
  ///
  /// In fr, this message translates to:
  /// **'🔎 Rechercher un client'**
  String get rcSearch;

  /// No description provided for @rcName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du client…'**
  String get rcName;

  /// No description provided for @rcLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement…'**
  String get rcLoading;

  /// No description provided for @rcLoadingDebts.
  ///
  /// In fr, this message translates to:
  /// **'Chargement des dettes…'**
  String get rcLoadingDebts;

  /// No description provided for @rcOwesTotal.
  ///
  /// In fr, this message translates to:
  /// **'Doit en tout : {montant}'**
  String rcOwesTotal(String montant);

  /// No description provided for @rcOwesNothing.
  ///
  /// In fr, this message translates to:
  /// **'Ne doit rien'**
  String get rcOwesNothing;

  /// No description provided for @rcPurchasesPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Achats (période)'**
  String get rcPurchasesPeriod;

  /// No description provided for @rcPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payé'**
  String get rcPaid;

  /// No description provided for @rcPurchases.
  ///
  /// In fr, this message translates to:
  /// **'Achats sur la période'**
  String get rcPurchases;

  /// No description provided for @rcNoPurchase.
  ///
  /// In fr, this message translates to:
  /// **'Aucun achat sur cette période.'**
  String get rcNoPurchase;

  /// No description provided for @rcLeft.
  ///
  /// In fr, this message translates to:
  /// **'reste {montant}'**
  String rcLeft(String montant);

  /// No description provided for @rcDebts.
  ///
  /// In fr, this message translates to:
  /// **'Dettes et paiements (toutes périodes)'**
  String get rcDebts;

  /// No description provided for @rcNoDebt.
  ///
  /// In fr, this message translates to:
  /// **'Aucune dette enregistrée.'**
  String get rcNoDebt;

  /// No description provided for @rcCreditOf.
  ///
  /// In fr, this message translates to:
  /// **'Crédit de {montant}'**
  String rcCreditOf(String montant);

  /// No description provided for @rcSettled.
  ///
  /// In fr, this message translates to:
  /// **'soldé ✔'**
  String get rcSettled;

  /// No description provided for @iaTakePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get iaTakePhoto;

  /// No description provided for @iaPickImage.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une image ou une capture'**
  String get iaPickImage;

  /// No description provided for @iaCameraError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir l\'appareil photo : {erreur}'**
  String iaCameraError(String erreur);

  /// No description provided for @iaReading.
  ///
  /// In fr, this message translates to:
  /// **'🤖 L\'IA lit le document…\nUn grand tableau peut prendre jusqu\'à 2 minutes. Gardez l\'application ouverte.'**
  String get iaReading;

  /// No description provided for @iaTimeout.
  ///
  /// In fr, this message translates to:
  /// **'L\'IA a mis trop de temps. Essayez une photo d\'une partie du tableau (20 à 25 lignes), ou une meilleure connexion.'**
  String get iaTimeout;

  /// No description provided for @iaCut.
  ///
  /// In fr, this message translates to:
  /// **'La connexion internet s\'est coupée pendant l\'envoi. Réessayez avec un meilleur réseau.'**
  String get iaCut;

  /// No description provided for @iaFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'IA n\'a pas pu lire le document. Détail : {detail}'**
  String iaFailed(String detail);

  /// No description provided for @iaNothing.
  ///
  /// In fr, this message translates to:
  /// **'L\'IA n\'a trouvé aucun produit. Essayez une photo plus nette, bien droite.'**
  String get iaNothing;

  /// No description provided for @iaOtherCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Prix dans une autre monnaie'**
  String get iaOtherCurrency;

  /// No description provided for @iaRateQ.
  ///
  /// In fr, this message translates to:
  /// **'Les prix de ce document sont en {devise}.\nCombien de {code} pour 1 \$ ? Les prix seront convertis en dollars.'**
  String iaRateQ(String devise, String code);

  /// No description provided for @plImportPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Importer une photo'**
  String get plImportPhoto;

  /// No description provided for @plTargetShop.
  ///
  /// In fr, this message translates to:
  /// **'La marchandise sera ajoutée à la boutique :\n\n🏬 {boutique}\n\nPour une autre boutique, changez d\'abord de boutique dans l\'application.'**
  String plTargetShop(String boutique);

  /// No description provided for @plContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get plContinue;

  /// No description provided for @plImported.
  ///
  /// In fr, this message translates to:
  /// **'{n} produit(s) importé(s) ou mis à jour.'**
  String plImported(String n);

  /// No description provided for @plImportError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur d\'importation : {erreur}'**
  String plImportError(String erreur);

  /// No description provided for @plImportFile.
  ///
  /// In fr, this message translates to:
  /// **'Importer un fichier'**
  String get plImportFile;

  /// No description provided for @impFees.
  ///
  /// In fr, this message translates to:
  /// **'Frais (fret, transport, douane…)'**
  String get impFees;

  /// No description provided for @impReadByAi.
  ///
  /// In fr, this message translates to:
  /// **'🤖 Lu par l\'IA sur la facture : vérifiez avant d\'importer'**
  String get impReadByAi;

  /// No description provided for @impInvoiceDate.
  ///
  /// In fr, this message translates to:
  /// **'facture du {date}'**
  String impInvoiceDate(String date);

  /// No description provided for @arrFees.
  ///
  /// In fr, this message translates to:
  /// **'Frais (fret, transport…) : {montant}'**
  String arrFees(String montant);

  /// No description provided for @arrProfitAfterFees.
  ///
  /// In fr, this message translates to:
  /// **'Bénéfice après frais : {montant}'**
  String arrProfitAfterFees(String montant);

  /// No description provided for @arrInvoiceDate.
  ///
  /// In fr, this message translates to:
  /// **'Facture du {date}'**
  String arrInvoiceDate(String date);

  /// No description provided for @astTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demandez à Nguli'**
  String get astTitle;

  /// No description provided for @astIntro.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour ! Je connais les chiffres de votre boutique des 30 derniers jours : ventes, stock, crédits, dépenses. Posez-moi une question.'**
  String get astIntro;

  /// No description provided for @astLoading.
  ///
  /// In fr, this message translates to:
  /// **'Je lis les chiffres de la boutique…'**
  String get astLoading;

  /// No description provided for @astLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de lire les chiffres. Vérifiez internet et réessayez.'**
  String get astLoadError;

  /// No description provided for @astPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Votre question…'**
  String get astPlaceholder;

  /// No description provided for @astSuggest1.
  ///
  /// In fr, this message translates to:
  /// **'Combien ai-je vendu hier ?'**
  String get astSuggest1;

  /// No description provided for @astSuggest2.
  ///
  /// In fr, this message translates to:
  /// **'Quels produits dois-je recommander ?'**
  String get astSuggest2;

  /// No description provided for @astSuggest3.
  ///
  /// In fr, this message translates to:
  /// **'Quel vendeur vend le plus ?'**
  String get astSuggest3;

  /// No description provided for @astSuggest4.
  ///
  /// In fr, this message translates to:
  /// **'Qui me doit le plus d\'argent ?'**
  String get astSuggest4;

  /// No description provided for @astNoAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai pas de réponse. Reformulez la question.'**
  String get astNoAnswer;

  /// No description provided for @astTimeout.
  ///
  /// In fr, this message translates to:
  /// **'La réponse prend trop de temps. Vérifiez internet et réessayez.'**
  String get astTimeout;

  /// No description provided for @astError.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai pas pu répondre (internet ou service indisponible). Réessayez.'**
  String get astError;

  /// No description provided for @astDisclaimer.
  ///
  /// In fr, this message translates to:
  /// **'Réponses de l\'IA à partir des 30 derniers jours : vérifiez les chiffres importants.'**
  String get astDisclaimer;

  /// No description provided for @astMicTip.
  ///
  /// In fr, this message translates to:
  /// **'Poser la question à voix haute'**
  String get astMicTip;

  /// No description provided for @astListening.
  ///
  /// In fr, this message translates to:
  /// **'🎤 Je vous écoute… touchez ⏹ pour envoyer'**
  String get astListening;

  /// No description provided for @astMicDenied.
  ///
  /// In fr, this message translates to:
  /// **'Autorisez le micro dans les paramètres du téléphone pour parler à Nguli.'**
  String get astMicDenied;

  /// No description provided for @astReadAloud.
  ///
  /// In fr, this message translates to:
  /// **'Lire à voix haute'**
  String get astReadAloud;

  /// No description provided for @astVoiceOn.
  ///
  /// In fr, this message translates to:
  /// **'Lire les réponses à voix haute'**
  String get astVoiceOn;

  /// No description provided for @astVoiceOff.
  ///
  /// In fr, this message translates to:
  /// **'Ne plus lire les réponses'**
  String get astVoiceOff;

  /// No description provided for @astBusy.
  ///
  /// In fr, this message translates to:
  /// **'L\'IA de Google est très demandée en ce moment. Réessayez dans une minute.'**
  String get astBusy;

  /// No description provided for @astQuota.
  ///
  /// In fr, this message translates to:
  /// **'Les questions gratuites de l\'IA de Google sont épuisées pour le moment. Réessayez plus tard (le compteur repart chaque jour).'**
  String get astQuota;

  /// No description provided for @astHistory.
  ///
  /// In fr, this message translates to:
  /// **'Discussions passées'**
  String get astHistory;

  /// No description provided for @astHistoryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune discussion enregistrée pour le moment.'**
  String get astHistoryEmpty;

  /// No description provided for @astNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle discussion'**
  String get astNew;

  /// No description provided for @astDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get astDelete;

  /// No description provided for @astNbQuestions.
  ///
  /// In fr, this message translates to:
  /// **'{n} question(s)'**
  String astNbQuestions(String n);

  /// No description provided for @repItemSold.
  ///
  /// In fr, this message translates to:
  /// **'{qte} vendu(s) · marge {taux} %'**
  String repItemSold(String qte, String taux);

  /// No description provided for @repTapItem.
  ///
  /// In fr, this message translates to:
  /// **'Touchez un article pour voir chaque vente'**
  String get repTapItem;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr', 'ln', 'sw'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'ln':
      return AppLocalizationsLn();
    case 'sw':
      return AppLocalizationsSw();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
