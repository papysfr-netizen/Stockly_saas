// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lingala (`ln`).
class AppLocalizationsLn extends AppLocalizations {
  AppLocalizationsLn([String locale = 'ln']) : super(locale);

  @override
  String get appTitle => 'Nguli';

  @override
  String get settings => 'Bibongisi';

  @override
  String get storeInfo => 'Sango ya magazini';

  @override
  String get storeName => 'Nkombo ya magazini';

  @override
  String get address => 'Adresi';

  @override
  String get phone => 'Telefone';

  @override
  String get saveInfo => 'Bomba sango';

  @override
  String get bccSection => 'Motuya ya BCC mpe mbongo';

  @override
  String get bccRate => 'Motuya ya mbongo (BCC)';

  @override
  String get activeCurrency => 'Mbongo ya liboso';

  @override
  String get appLanguage => 'Lokota ya programe';

  @override
  String get reportsExport => 'Kobimisa ba données';

  @override
  String get exportExcel => 'Bimisa biloko na Excel';

  @override
  String get dbMaintenance => 'Kobongisa';

  @override
  String get mergeDuplicates => 'Sangisa biloko oyo ezali mbala mibale';

  @override
  String get teamManagement => 'Ekipi mpe ba ndingisa';

  @override
  String get teamManagementSubtitle =>
      'Bakisa basali mpe bongisa makoki na bango';

  @override
  String get navAccueil => 'Ebandeli';

  @override
  String get navCaisse => 'Kesi';

  @override
  String get navStock => 'Biloko';

  @override
  String get navRapport => 'Lapolo';

  @override
  String get navParametres => 'Mibongiseli';

  @override
  String accHello(String prenom) {
    return 'Mbote $prenom 👋';
  }

  @override
  String get tauxTitle => 'Motuya ya dolare lelo';

  @override
  String get cancel => 'Tika';

  @override
  String get save => 'Kobomba';

  @override
  String get accToday => 'LELO';

  @override
  String get accOfSales => 'ya biteki';

  @override
  String get accCashed => 'Mbongo ezwami';

  @override
  String get accCredit => 'Niongo';

  @override
  String get accExpenses => 'Bibimisi';

  @override
  String accCashInDrawer(String montant) {
    return 'Mbongo na kesi lelo : $montant';
  }

  @override
  String accDiscounts(String montant) {
    return 'Bakitisi talo : $montant';
  }

  @override
  String get accSendSummary => 'Tinda bokuse ya lelo';

  @override
  String get accExpense => 'Mbimisi';

  @override
  String get accSales => 'Biteki';

  @override
  String get accClientAccounts => 'Ba compte ya bakiliya';

  @override
  String get accAccounting => 'Botangi mbongo';

  @override
  String get accHelp => 'Lisalisi';

  @override
  String accTodaySales(int count) {
    return 'Biteki ya lelo ($count)';
  }

  @override
  String get accNoSales =>
      'Naino biteki te lelo.\nFina « Kesi » mpo na kobanda.';

  @override
  String get accClient => 'Mosombi';

  @override
  String accRemaining(String montant) {
    return 'etikali $montant';
  }

  @override
  String get accMainShop => 'Magazini monene';

  @override
  String get resMorning => 'Mbote';

  @override
  String get resAfternoon => 'Mbote';

  @override
  String get resEvening => 'Mbote';

  @override
  String get resNoSales => 'Naino biteki te lelo. Mosala malamu! 💪';

  @override
  String get resTodayPrefix => 'Lelo, ';

  @override
  String resSalesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'biteki $count',
      one: 'eteki 1',
    );
    return '$_temp0';
  }

  @override
  String get resFor => ' ya ';

  @override
  String get resGained => '. Ozwi litomba ya ';

  @override
  String get resLoss => '. Sikawa, bobungisi ya ';

  @override
  String get todoTitle => '📋 Oyo ya kosala lelo';

  @override
  String get todoNothing => '✅ Eloko ya nsoko te. Nyonso ezali malamu!';

  @override
  String todoOwes(String nom, String montant) {
    return '$nom azali na niongo na yo $montant';
  }

  @override
  String todoOtherClients(int count) {
    return '…mpe bakiliya mosusu $count';
  }

  @override
  String todoOut(String nom) {
    return '$nom : esili';
  }

  @override
  String todoLow(int count, String nom) {
    return 'Etikali kaka $count ya $nom';
  }

  @override
  String todoOtherProducts(int count) {
    return '…mpe biloko mosusu $count ya kosomba lisusu';
  }

  @override
  String get actSee => 'Tala';

  @override
  String get actAll => 'Nyonso';

  @override
  String get caisseNoCompany => 'Libunga: kompanyi eponami te.';

  @override
  String caisseOutOfStock(String nom) {
    return '$nom esili na stock!';
  }

  @override
  String caisseStockLimit(int count) {
    return 'Ndelo ya stock ekoki ($count)';
  }

  @override
  String caisseAdded(String nom) {
    return '$nom ebakisami na panier!';
  }

  @override
  String caisseNoBarcode(String code) {
    return 'Eloko moko te na kode : $code';
  }

  @override
  String get caisseSearch => 'Luka eloko…';

  @override
  String get caisseScan => 'Tanga kode-barre';

  @override
  String errorPrefix(String message) {
    return 'Libunga : $message';
  }

  @override
  String get caisseNoProducts =>
      'Biloko ezali te.\nBakisa biloko na yo na « Biloko ».';

  @override
  String get caisseHint =>
      'Simba eloko mpo na kobakisa • simba ntango molai: motango';

  @override
  String get caisseNoMatch => 'Eloko moko te ekokani na oyo olukaki.';

  @override
  String caisseCheckout(String montant) {
    return 'Zwa mbongo $montant';
  }

  @override
  String get caisseNoName => 'Kombo te';

  @override
  String get caisseOut => 'Esili';

  @override
  String get caissePriceNeedsPermission =>
      'Kobongola talo esengeli ndingisa ya « Bakitisi mpe kobimisa ».';

  @override
  String get cartTitle => 'Panier';

  @override
  String get cartEmpty => 'Panier na yo ezali pamba';

  @override
  String cartCount(int count) {
    return 'Panier (biloko $count)';
  }

  @override
  String get cartClear => 'Longola nyonso na panier';

  @override
  String cartNormalPrice(String montant) {
    return 'Talo ya momesano : $montant';
  }

  @override
  String get cartLoss => 'Koteka na bobungisi';

  @override
  String addTitle(String nom) {
    return 'Bakisa $nom';
  }

  @override
  String lossConfirm(String nom) {
    return 'Talo ya $nom ezali na se ya talo ya kosomba.\nOlingi solo koteka na talo oyo?';
  }

  @override
  String get noCorrect => 'Te, bongisa';

  @override
  String get yesSell => 'Iyo, teka';

  @override
  String stockAvailable(int count) {
    return 'Biloko ezali : $count';
  }

  @override
  String unitPrice(String code) {
    return 'Talo ya moko ($code)';
  }

  @override
  String discountPerPiece(String montant) {
    return 'Bokitisi : $montant mpo na moko';
  }

  @override
  String get fixedPrice =>
      'Talo ebongwanaka te (ndingisa ya « Bakitisi mpe kobimisa » esengeli)';

  @override
  String lossWithCost(String montant) {
    return 'Ozali koteka na bobungisi! Talo ya kosomba : $montant';
  }

  @override
  String get lossBelowCost =>
      'Bobungisi: talo oyo ezali na se ya talo ya kosomba.';

  @override
  String get qtyInvalid => 'Motango ebongi te';

  @override
  String maxAvailable(int count) {
    return 'Motango monene : $count';
  }

  @override
  String get quantity => 'Motango';

  @override
  String get subtotal => 'Motango ya ndambo :';

  @override
  String qtyOverStock(int count) {
    return 'Motango eleki stock oyo ezali ($count)';
  }

  @override
  String get outOfStockGeneric => 'Eloko esili!';

  @override
  String get sellAtLoss => 'Teka na bobungisi';

  @override
  String get add => 'Bakisa';

  @override
  String priceFor(String nom) {
    return 'Talo ya $nom';
  }

  @override
  String get agreedPrice => 'Talo ya boyokani (mpo na moko)';

  @override
  String get normalPriceBtn => 'Talo ya momesano';

  @override
  String get validate => 'Ndima';

  @override
  String get payTitle => 'Silisa eteki mpe kofuta';

  @override
  String get payClientName => 'Kombo ya mosombi';

  @override
  String get payPhone => 'Telefone (ndakisa: +243...)';

  @override
  String payClientAccount(String montant) {
    return 'Compte ya mosombi : $montant';
  }

  @override
  String get payUse => 'Salela';

  @override
  String payPaidByAccount(String montant, String solde) {
    return 'Efutami na compte : $montant • Mbongo etikali : $solde';
  }

  @override
  String get payMethod => 'Lolenge';

  @override
  String get payStatus => 'Ezalela';

  @override
  String get payCash => 'Mbongo ya maboko';

  @override
  String get payCard => 'Karte ya banki';

  @override
  String get payTransfer => 'Kotinda na banki';

  @override
  String get payPaid => 'Efutami';

  @override
  String get payDebt => 'Niongo';

  @override
  String get payPartial => 'Kofuta ndambo';

  @override
  String get payInvoiceTotal => 'Motango ya fakture :';

  @override
  String get payPaidByClientAccount => 'Efutami na compte ya mosombi :';

  @override
  String get payToCollect => 'Kozwa sikoyo :';

  @override
  String payAllIn(String code) {
    return 'Nyonso na $code';
  }

  @override
  String payRestIn(String code) {
    return 'Oyo etikali na $code';
  }

  @override
  String payReceived(String code) {
    return 'Mbongo ezwami ($code)';
  }

  @override
  String get payRemaining => 'Oyo etikali kofuta :';

  @override
  String payChange(String code) {
    return 'Mbongo ya kozongisa ($code) :';
  }

  @override
  String get payDelivery => 'Bopesi';

  @override
  String get payDeliveredNow => 'Epesami sikoyo';

  @override
  String get payDeliverLater => 'Ekopesama na nsima';

  @override
  String get payPickupBefore => 'Kozwa liboso ya';

  @override
  String payDeadline(String date) {
    return 'Mokolo ya suka : $date — mosombi akomonana na « Ya kopesa ».';
  }

  @override
  String payDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mikolo $count',
      one: 'mokolo 1',
    );
    return '$_temp0';
  }

  @override
  String get payReceiptActions => 'Makambo ya resi :';

  @override
  String get payPrintReceipt => 'Bimisa resi';

  @override
  String get paySendWhatsApp => 'Tinda na WhatsApp';

  @override
  String get paySendSms => 'Tinda na SMS';

  @override
  String get payValidate => 'Ndima mpe zwa mbongo';

  @override
  String payBalanceChanged(String montant) {
    return 'Mbongo ya mosombi ebongwani (ezali : $montant \$). Kufisa mpe zongisa « Salela » mpo na kotanga lisusu.';
  }

  @override
  String get payNotSaved => 'Eteki EBOMBAMI TE';

  @override
  String payDenied(String code) {
    return 'Serveur eboyi eteki oyo (ndingisa ekoki te).\n\nEloko moko te ebombami: eteki te, stock te, kesi te.\nPesa naino biloko te: yebisa mokambi.\n\nKode : $code';
  }

  @override
  String payNotSavedOther(String detail) {
    return 'Eloko moko te ebombami.\n\n$detail';
  }

  @override
  String get payUnderstood => 'Nayoki';

  @override
  String get paySaved => 'Eteki ebombami malamu!';

  @override
  String paySavedPickup(String date) {
    return 'Eteki ebombami — ezwama liboso ya $date.';
  }

  @override
  String payNewBalance(String montant) {
    return ' Mbongo ya sika ya mosombi : $montant.';
  }

  @override
  String payError(String message) {
    return 'Libunga na tango ya kondima : $message';
  }

  @override
  String get debtNewClient => 'Niongo ya sika ya mosombi';

  @override
  String get debtNewSupplier => 'Niongo ya sika ya mosombisi';

  @override
  String get debtClientName => 'Kombo ya mosombi *';

  @override
  String get debtSupplierName => 'Kombo ya mosombisi *';

  @override
  String get debtInvoiceRef => 'Nimero ya fakture / Référence';

  @override
  String get debtTotal => 'Motango mobimba *';

  @override
  String get debtAlreadyPaid => 'Mbongo esili kofutama (kofuta ndambo)';

  @override
  String get debtPickDueDate => 'Pona mokolo ya kofuta';

  @override
  String debtDueDate(String date) {
    return 'Mokolo ya kofuta : $date';
  }

  @override
  String get debtNote => 'Ntina (soki olingi)';

  @override
  String get debtPaidOverTotal => 'Mbongo efutami eleki motango mobimba.';

  @override
  String debtPaymentTitle(String nom) {
    return 'Kofuta : $nom';
  }

  @override
  String debtInvoiceNo(String numero) {
    return 'Fakture nimero : $numero';
  }

  @override
  String debtRemainingNow(String montant) {
    return 'Oyo etikali kofuta sikoyo : $montant';
  }

  @override
  String get debtPaymentAmount => 'Motango ya kofuta';

  @override
  String debtHelperSurplus(String montant) {
    return 'Etikali : $montant. Oyo eleki ekoki kokende na compte ya mosombi.';
  }

  @override
  String debtMax(String montant) {
    return 'Motango monene : $montant';
  }

  @override
  String get debtPaymentMode => 'Lolenge ya kofuta';

  @override
  String get debtCashDesk => 'Mbongo ya maboko (kesi)';

  @override
  String get debtCheck => 'Chèque';

  @override
  String get debtEnterAmount => 'Koma motango.';

  @override
  String debtTooHighNoPhone(String montant) {
    return 'Eleki mingi. Motango monene : $montant (mosombi azali na nimero te: compte ezali te)';
  }

  @override
  String debtTooHigh(String montant) {
    return 'Eleki mingi. Motango monene : $montant';
  }

  @override
  String get debtGivesMore => 'Mosombi apesi koleka';

  @override
  String debtSurplusQuestion(
      String dette, String donne, String surplus, String nom) {
    return 'Niongo : $dette\nApesi : $donne\n\nTia $surplus na compte ya $nom?\nAkoki kosalela yango mpo na bisombi oyo ekoya.';
  }

  @override
  String get debtYesAccount => 'Iyo, na compte na ye';

  @override
  String debtSettled(String montant, String nom) {
    return 'Niongo esili. $montant etiami na compte ya $nom.';
  }

  @override
  String get debtPendingNet => ' (ekotindama soki internet ezongi)';

  @override
  String debtPaymentSaved(String montant) {
    return 'Kofuta ya $montant ebombami.';
  }

  @override
  String get debtValidatePayment => 'Ndima kofuta';

  @override
  String get debtScreenTitle => 'Ba niongo';

  @override
  String get debtExport => 'Bimisa';

  @override
  String get debtExportExcel => 'Bimisa na Excel';

  @override
  String get debtPrintPdf => 'Bimisa / PDF';

  @override
  String get debtTabClients => 'Bakiliya';

  @override
  String get debtTabSuppliers => 'Basombisi';

  @override
  String debtLoadError(String message) {
    return 'Libunga na kofungola : $message';
  }

  @override
  String get debtAdd => 'Bakisa niongo';

  @override
  String get ageToday => 'Lelo';

  @override
  String get ageYesterday => 'Lobi';

  @override
  String ageDays(int count) {
    return 'Mikolo $count eleki';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sanza $count eleki',
      one: 'Sanza 1 eleki',
    );
    return '$_temp0';
  }

  @override
  String get whatsAppError => 'Ekoki kofungola WhatsApp te na telefone oyo.';

  @override
  String get debtEmptyClients => 'Niongo ya mosombi ezali te';

  @override
  String get debtEmptySuppliers => 'Niongo ya mosombisi ezali te';

  @override
  String get debtEmptyClientsHint =>
      'Biteki na niongo to ya ndambo ekomonana awa yango moko.';

  @override
  String get debtEmptySuppliersHint =>
      'Bakisa awa oyo ozali na niongo epai ya basombisi na bouton « Bakisa niongo ».';

  @override
  String get noResults => 'Eloko moko te';

  @override
  String get noResultsHint => 'Meka filtre mosusu to boluki mosusu.';

  @override
  String get debtToCollect => 'KOZWA (BAKILIYA)';

  @override
  String get debtToPay => 'KOFUTA (BASOMBISI)';

  @override
  String debtOpenFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ba dosie efungwami',
      one: 'dosie efungwami',
    );
    return '$_temp0';
  }

  @override
  String debtClientsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'basombi',
      one: 'mosombi',
    );
    return '$_temp0';
  }

  @override
  String debtSuppliersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'basombisi',
      one: 'mosombisi',
    );
    return '$_temp0';
  }

  @override
  String debtLateCount(int count) {
    return 'eleki ntango ($count)';
  }

  @override
  String get debtSearchClients => 'Luka mosombi, fakture, telefone…';

  @override
  String get debtSearchSuppliers => 'Luka mosombisi, fakture…';

  @override
  String get filterOngoing => 'Ezali kokoba';

  @override
  String get filterRecent => 'Ya sika (< mikolo 30)';

  @override
  String get filterLate => 'Eleki ntango';

  @override
  String get filterPartial => 'Ya ndambo';

  @override
  String get filterSettled => 'Esili kofutama';

  @override
  String get statusSettled => 'Efutami';

  @override
  String get statusPartial => 'Ndambo';

  @override
  String get statusUnpaid => 'Efutami te';

  @override
  String invoiceShort(String numero) {
    return 'Fakt. $numero';
  }

  @override
  String paidOf(String paye, String total) {
    return 'Efutami $paye na $total';
  }

  @override
  String lastPayment(String date) {
    return 'Kofuta ya suka $date';
  }

  @override
  String get remind => 'Kundolisa';

  @override
  String get message => 'Nsango';

  @override
  String get collect => 'Zwa';

  @override
  String get pay => 'Futa';

  @override
  String printFailed(String message) {
    return 'Ekoki kobimisa te : $message';
  }

  @override
  String get printerTitle => 'Masini ya kobimisa';

  @override
  String get printerPhoneOnly => 'Mibongiseli ya telefone oyo kaka';

  @override
  String get printerPaperWidth => 'Monene ya papie';

  @override
  String get printer58 => '58 mm (moke)';

  @override
  String get printer80 => '80 mm (monene)';

  @override
  String get printerAfterSale => 'Sima ya eteki, resi…';

  @override
  String get printerPrints => 'Ebimi na papie';

  @override
  String get printerPrintsHint =>
      'Lininisa ya kobimisa ya Android (masini etiami na telefone)';

  @override
  String get printerPdf => 'Etindami lokola PDF';

  @override
  String get printerPdfHint =>
      'WhatsApp, Bluetooth, e-mail… (soki masini ezali te)';

  @override
  String get printerTest => 'Bimisa resi ya komeka';

  @override
  String get crashTest => 'Meka ba lapolo ya mabunga';

  @override
  String get crashDebugOnly =>
      'Ba lapolo etindamaka kaka na APK (na nsinga te).';

  @override
  String get crashSent =>
      'Lapolo ya komeka etindami. Ekomonana na Firebase sima ya miniti mwa moke.';

  @override
  String get guideTitle => 'Litambwisi ya kosalela';

  @override
  String get guideSubtitle => 'Ndenge ya koteka, kozwa niongo, kobimisa…';

  @override
  String get guideSearch => 'Luka: niongo, motuya ya dolare, kobimisa…';

  @override
  String guideNotFound(String mot) {
    return 'Eloko moko te emonani mpo na « $mot ».';
  }

  @override
  String get guideOwnerOnly => 'Nkolo / mokambi';

  @override
  String stockDeleted(String nom) {
    return '« $nom » elongwami.';
  }

  @override
  String stockDeletedOffline(String nom) {
    return '« $nom » elongwami na telefone. Ekotindama soki internet ezongi.';
  }

  @override
  String stockDeleteError(String message) {
    return 'Libunga na tango ya kolongola : $message';
  }

  @override
  String get stockAnalyzing => 'Ezali kotala...';

  @override
  String stockImported(int count) {
    return 'Biloko $count ekotisami to ebongisami!';
  }

  @override
  String stockImportError(String message) {
    return 'Libunga na kokotisa : $message';
  }

  @override
  String stockConnected(String nom) {
    return 'Okoti: $nom';
  }

  @override
  String get stockImportTooltip => 'Kotisa Excel / CSV / Packing List';

  @override
  String get myAccount => 'Compte na ngai';

  @override
  String get changePassword => 'Bongola mot de passe na ngai';

  @override
  String get logout => 'Kobima';

  @override
  String get stockNoProduct => 'Eloko moko te emonani.';

  @override
  String get stockProducts => 'Biloko';

  @override
  String get stockValue => 'Motuya ya stock';

  @override
  String get stockCannotDelete => 'Ekoki kolongolama te';

  @override
  String stockCannotDeleteMsg(String nom, int count) {
    return '« $nom » ezali naino na biloko $count na stock.\n\nTia liboso stock na 0 (botangi to bobungisi), mpo bobungisi emonana na mitango.';
  }

  @override
  String get stockDeleteTitle => 'Longola eloko';

  @override
  String stockDeleteConfirm(String nom) {
    return 'Olingi solo kolongola « $nom »?\n\nEkozonga lisusu te.';
  }

  @override
  String get delete => 'Longola';

  @override
  String get stockNewProduct => 'Eloko ya sika';

  @override
  String stockQty(int count) {
    return 'Stock: $count';
  }

  @override
  String get stockAlert => 'Stock ezali kosila';

  @override
  String get edit => 'Bongisa';

  @override
  String get prodDefaultName => 'Eloko ezali na kombo te';

  @override
  String get prodBarcodeUsed => 'Kode-barre esalelami kala';

  @override
  String prodBarcodeUsedMsg(String nom, String stock, String prix) {
    return 'Kode oyo ezali kala ya:\n\n« $nom »\nStock : $stock  •  Talo : $prix \$\n\nOlingi kofungola eloko oyo mpo na kobongisa yango (ndakisa kobakisa stock)?';
  }

  @override
  String get prodOpenThis => 'Fungola eloko oyo';

  @override
  String get prodNoCompany => 'Kompanyi emonani te. Bima mpe kota lisusu.';

  @override
  String get prodSavedOffline =>
      'Ebombami na telefone. Ekotindama soki internet ezongi.';

  @override
  String get prodUpdated => 'Eloko ebongisami!';

  @override
  String get prodAdded => 'Eloko ebakisami!';

  @override
  String prodSaveError(String message) {
    return 'Libunga na tango ya kobomba : $message';
  }

  @override
  String get prodEditTitle => 'Bongisa eloko';

  @override
  String get prodImportPacking => 'Kotisa Packing List (Excel / CSV)';

  @override
  String get prodOrManual => 'TO KOMA YO MOKO';

  @override
  String get prodImageUrl => 'Lien ya foto';

  @override
  String get prodImageUrlOpt => 'Lien ya foto (soki olingi)';

  @override
  String get prodName => 'Kombo ya eloko *';

  @override
  String get prodNameHint => 'ndakisa: T-Shirt ya coton';

  @override
  String get prodNameRequired => 'Kombo esengeli';

  @override
  String get prodBarcode => 'Kode-barre';

  @override
  String get prodBarcodeHint => 'Tanga / Koma';

  @override
  String get prodCategory => 'Lolenge';

  @override
  String get prodBuyPrice => 'Talo ya kosomba (\$)';

  @override
  String get prodInvalidPrice => 'Talo ebongi te';

  @override
  String get prodSellPrice => 'Talo ya koteka (\$)*';

  @override
  String get prodPriceRequired => 'Talo esengeli';

  @override
  String get prodStock => 'Stock *';

  @override
  String get prodInitialStock => 'Stock ya ebandeli *';

  @override
  String get prodStockRequired => 'Stock esengeli';

  @override
  String get prodWholeNumber => 'Motango mobimba';

  @override
  String get prodAlertLevel => 'Ndelo ya kokebisa';

  @override
  String get prodSaving => 'Ezali kobomba...';

  @override
  String get prodUpdate => 'Bongisa';

  @override
  String get prodSave => 'Bomba eloko';

  @override
  String get msgLanguage => 'Monoko ya nsango';

  @override
  String get sumDays =>
      'Mokolo ya liboso,Mokolo ya mibale,Mokolo ya misato,Mokolo ya minei,Mokolo ya mitano,Mposo,Lomingo';

  @override
  String get sumAllShops => 'Ba magazini nyonso';

  @override
  String sumSales(int count, String montant) {
    return 'Biteki : $count ya $montant';
  }

  @override
  String sumCollected(String montant) {
    return 'Mbongo ezwami : $montant';
  }

  @override
  String sumCredit(String montant) {
    return 'Niongo : $montant';
  }

  @override
  String sumExpenses(String montant) {
    return 'Bibimisi : $montant';
  }

  @override
  String sumCash(String montant) {
    return '💵 Mbongo na kesi : $montant';
  }

  @override
  String sumProfit(String montant) {
    return '📈 Litomba : $montant';
  }

  @override
  String sumRate(String taux) {
    return 'Motuya : 1 \$ = $taux FC';
  }

  @override
  String sumSentBy(String nom) {
    return 'Etindami na $nom — Nguli';
  }

  @override
  String get logoutQuestion => 'Kobima?';

  @override
  String get logoutWarning =>
      'Okozala na kokota lisusu na e-mail mpe mot de passe na yo.';

  @override
  String get exportDone => 'Kobimisa na Excel esili malamu!';

  @override
  String exportError(String message) {
    return 'Libunga na kobimisa : $message';
  }

  @override
  String get attention => 'Keba';

  @override
  String get mergeConfirm =>
      'Olingi solo kosangisa biloko oyo ezali mbala mibale? Ekozonga lisusu te.';

  @override
  String get mergeDone => 'Biloko ya mbala mibale esili kopetolama!';

  @override
  String get confirmBtn => 'Ndima';

  @override
  String get backfillTitle => 'Bongisa motuya ya biteki ya kala';

  @override
  String get backfillExplain =>
      'Biteki ya kala oyo ezali naino na ekomeli « Kobima ya stock » te ekozwa yango, na mokolo na yango ya ebandeli.\n\nMotuya etangami na talo ya kosomba ya SIKOYO ya eloko moko na moko.\n\nOkoki kozongela yango kozanga likama: eteki etangamaka mbala mibale te.';

  @override
  String get launch => 'Banda';

  @override
  String get backfillRunning => 'Ezali kobongisa…';

  @override
  String get backfillNothing => 'Eloko ya kobongisa ezali te';

  @override
  String get backfillDone => 'Kobongisa esili';

  @override
  String backfillAllDone(String count) {
    return 'Biteki nyonso ($count) ezali kala na ekomeli « Kobima ya stock ».';
  }

  @override
  String backfillResult(String nb, String total, String cout) {
    return 'Biteki $nb ebongisami na $total.\n\nMotuya ya biloko ebakisami : $cout \$';
  }

  @override
  String backfillNoPrice(String count) {
    return '⚠️ Biloko $count ezali na talo ya kosomba te: motuya na yango etangami 0. Tia talo ya kosomba sima zongela.';
  }

  @override
  String get backfillOffline =>
      'Ebombami na telefone: ekotindama soki internet ezongi.';

  @override
  String get error => 'Libunga';

  @override
  String backfillFailed(String message) {
    return 'Kobongisa ekokaki kosalema te : $message';
  }

  @override
  String get maintTitle => 'Kobongisa mpe base de données';

  @override
  String get shopTitle => 'Magazini na ngai';

  @override
  String get shopCardSubtitle => 'Salá mpe kamba bisika na yo ya koteka';

  @override
  String get shopNew => 'Magazini ya sika';

  @override
  String get shopEditTitle => 'Bongola magazini';

  @override
  String get shopNameLabel => 'Kombo ya magazini *';

  @override
  String get shopNameHint => 'Ndakisa: Magazini ya Birere';

  @override
  String get shopNameError => 'Koma kombo (ata ba lettre 2)';

  @override
  String get shopAddress => 'Adresi (soki olingi)';

  @override
  String get shopPhone => 'Telefone (soki olingi)';

  @override
  String shopCreated(String nom) {
    return 'Magazini « $nom » esalemi';
  }

  @override
  String get shopUpdated => 'Magazini ebongolami';

  @override
  String shopReactivated(String nom) {
    return '« $nom » efungwami lisusu';
  }

  @override
  String shopDeactivated(String nom) {
    return '« $nom » ekangami';
  }

  @override
  String get shopTransfersTooltip => 'Botindi biloko';

  @override
  String shopLoadError(String message) {
    return 'Ekoki te kofungola magazini : $message';
  }

  @override
  String get shopInfo =>
      'Biloko ya magazini monene = biloko nyonso − biloko ya magazini mosusu. Salela « Tinda biloko » mpo na kotindela magazini biloko, mpe « Talo na magazini moko na moko » mpo na kobongisa talo na zando moko na moko.';

  @override
  String get shopTransferTitle => 'Tinda biloko';

  @override
  String get shopTransferSubtitle =>
      'Tinda biloko uta magazini moko kino na mosusu';

  @override
  String get shopPricesTitle => 'Talo na magazini moko na moko';

  @override
  String get shopPricesSubtitle =>
      'Bongisa talo ya koteka na zando ya magazini moko na moko';

  @override
  String get shopMainBadge => 'Monene';

  @override
  String get shopDisabledBadge => 'Ekangami';

  @override
  String get shopNoAddress => 'Adresi ezali te';

  @override
  String get shopDeactivate => 'Kanga';

  @override
  String get shopReactivate => 'Fungola lisusu';

  @override
  String get teamTitle => 'Bokambi ya ekipe';

  @override
  String get teamOwnerOnly => 'Kaka nkolo ya magazini nde akoki kokota awa.';

  @override
  String get teamNoMembers =>
      'Mosali moko te naino.\nFina « Mosali ya sika » mpo na kosala compte ya kesie to ya mokambi.';

  @override
  String get teamNewMember => 'Mosali ya sika';

  @override
  String get teamAccountCreated => 'Compte esalemi';

  @override
  String teamGiveInfo(String nom) {
    return 'Pesa $nom makambo oyo :';
  }

  @override
  String get teamLogin => 'Kombo ya kokota';

  @override
  String get teamPassword => 'Mot de passe';

  @override
  String get teamNoteNow =>
      'Koma yango sikawa : mot de passe ekomonana lisusu te.';

  @override
  String get teamCopy => 'Kopi';

  @override
  String get teamCopied => 'Ekopiami!';

  @override
  String get teamFullName => 'Kombo mobimba';

  @override
  String get teamNameRequired => 'Kombo esengeli';

  @override
  String get teamLoginLabel => 'Kombo ya kokota (ndakisa: grace)';

  @override
  String teamLoginPreview(String login) {
    return 'Kokota : $login';
  }

  @override
  String get teamLoginMin => 'Ata ba lettre to ba chiffre 3';

  @override
  String get teamPasswordMin => 'Ata ba caractère 6';

  @override
  String get teamRole => 'Mosala';

  @override
  String get teamRoleLabel => 'Mosala:';

  @override
  String get roleOwner => 'Nkolo';

  @override
  String get roleManager => 'Mokambi';

  @override
  String get roleCashier => 'Kesie';

  @override
  String get teamManagerInfo =>
      'Mokambi azali na ndingisa nyonso. Okoki kolongola mosusu sima.';

  @override
  String get teamCashierInfo =>
      'Kesie azali na ndingisa moko te ya sipesiale. Okoki kopesa ye sima.';

  @override
  String get teamCreateAccount => 'Salá compte';

  @override
  String teamYou(String nom) {
    return '$nom (yo)';
  }

  @override
  String get teamOwnerAll => 'Nkolo azali na makoki nyonso.';

  @override
  String get teamRoleChanged => 'Mosala ebongwani';

  @override
  String get teamActive => 'Compte ezali kosala';

  @override
  String get teamCanLogin => 'Akoki kokota';

  @override
  String get teamDisabledInfo => 'Ekangami : akoki kosala lisusu te';

  @override
  String get teamReactivated => 'Compte efungwami lisusu';

  @override
  String get teamDeactivated => 'Compte ekangami';

  @override
  String teamPermissions(int count, int total) {
    return 'Ndingisa ($count/$total)';
  }

  @override
  String get teamManagerDefault => 'Mpo na mokambi : nyonso endimami';

  @override
  String get teamCashierDefault => 'Mpo na kesie : eloko ya sipesiale te';

  @override
  String teamPermGranted(String perm, String nom) {
    return '« $perm » endimami mpo na $nom';
  }

  @override
  String teamPermRemoved(String perm, String nom) {
    return '« $perm » elongolami epai ya $nom';
  }

  @override
  String get permFinances => 'Kotala mbongo';

  @override
  String get permFinancesDesc =>
      'Litomba mpe bobungisi, botangi mbongo, talo ya kosomba mpe matomba.';

  @override
  String get permReturns => 'Bozongisi mpe kolongola';

  @override
  String get permReturnsDesc =>
      'Koma bozongisi to longola eteki oyo biloko ezwami naino te.';

  @override
  String get permStock => 'Kokamba biloko';

  @override
  String get permStockDesc =>
      'Bakisa, bongola, longola biloko, kotisa fichier.';

  @override
  String get permDiscounts => 'Bakitisi mpe kobimisa';

  @override
  String get permDiscountsDesc =>
      'Kobongola talo na kesi mpe kobimisa mbongo na compte ya mosombi.';

  @override
  String get permMaintenance => 'Kobongisa ba données';

  @override
  String get permMaintenanceDesc =>
      'Mibongiseli : kobongisa ba prix ya kosomba, kosangisa biloko mibale.';

  @override
  String get histTitle => 'Lisolo ya biteki';

  @override
  String get histSearch => 'Mosombi, telefone to nimero ya fakture…';

  @override
  String get histToday => 'Lelo';

  @override
  String get hist7Days => 'Mikolo 7';

  @override
  String get hist30Days => 'Mikolo 30';

  @override
  String get histAllTime => 'Nyonso';

  @override
  String histLoadError(String message) {
    return 'Libunga na kofungola : $message';
  }

  @override
  String histSalesOf(String nom) {
    return 'Biteki ya $nom';
  }

  @override
  String get histTotal => 'Nyonso';

  @override
  String get histRemaining => 'Etikali';

  @override
  String get histNoResult => 'Eteki moko te mpo na boluki oyo.';

  @override
  String get histPaid => 'Efutami';

  @override
  String get histPartial => 'Ndambo';

  @override
  String get histDebt => 'Niongo';

  @override
  String get histCancelledSale => 'Elongolami';

  @override
  String get histToDeliver => 'Ya kopesa';

  @override
  String get histDelivered => 'Epesami';

  @override
  String get histPartialCancel => 'Elongolami ndambo';

  @override
  String get histFullReturn => 'Ezongisami nyonso';

  @override
  String get histPartialReturn => 'Ezongisami ndambo';

  @override
  String histInvoice(String numero) {
    return 'Fakture $numero';
  }

  @override
  String get histPrint => 'Kobimisa na papier';

  @override
  String get histShare => 'Kabola (WhatsApp, e-mail…)';

  @override
  String histInvoiceError(String message) {
    return 'Ekoki te kosala fakture : $message';
  }

  @override
  String histDeliveredOn(String date) {
    return 'Epesami mokolo $date';
  }

  @override
  String get histItems => 'Biloko';

  @override
  String histReturnedQty(int count) {
    return '↩ $count ezongisami';
  }

  @override
  String histCancelledQty(int count) {
    return '✕ $count elongolami';
  }

  @override
  String get histReturned => 'Ezongisami';

  @override
  String get histCancelled => 'Elongolami';

  @override
  String get histNetTotal => 'Nyonso ya solo';

  @override
  String get histToPay => 'Etikali kofuta';

  @override
  String get histMethod => 'Lolenge';

  @override
  String get histSoldBy => 'Eteki na';

  @override
  String get histDeliveredBy => 'Epesami na';

  @override
  String get histPdfButton => 'Fakture PDF (kobimisa / WhatsApp)';

  @override
  String get histDeliveryNote => 'Mokanda ya kopesa';

  @override
  String get histReturnGoods => 'Kozongisa biloko';

  @override
  String get histCancelSale => 'Longola eteki (ezwami naino te)';

  @override
  String histArticles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'biloko $count',
      one: 'eloko 1',
    );
    return '$_temp0';
  }

  @override
  String histBy(String nom) {
    return 'na $nom';
  }

  @override
  String get histWalkIn => 'Mosombi ya nzela';

  @override
  String get ddMotif => 'Ntina';

  @override
  String get ddNoItems => 'Eloko moko te : niongo ebakisami na loboko.';

  @override
  String get ddItemsError => 'Ekoki te kofungola biloko.';

  @override
  String get ddCall => 'Benga';

  @override
  String get ddPdf => 'Fakture PDF';

  @override
  String get ddDetails => 'Makambo';

  @override
  String ddDiscount(String montant) {
    return 'Bakitisi talo : $montant';
  }

  @override
  String ddDate(String date) {
    return 'Mokolo : $date';
  }

  @override
  String get ddPayments => 'Lisolo ya bofuti';

  @override
  String get ddPaidBefore => 'Efutamaki liboso (na eteki to liboso)';

  @override
  String get ddNoPayments => 'Bofuti moko te naino.';

  @override
  String get payMotif => 'Ntina ya niongo (soki olingi)';

  @override
  String get payMotifHint => 'Ndakisa: akofuta mokolo ya mitano sima ya zando';

  @override
  String accDebtsCollected(String montant) {
    return 'Baniongo efutami : $montant';
  }

  @override
  String accDebtsCollectedTitle(int count) {
    return 'Baniongo efutami lelo ($count)';
  }

  @override
  String get repChoiceTitle => 'Bokuse nini otinda?';

  @override
  String get repShort => 'Bokuse ya mokuse';

  @override
  String get repShortHint => 'Ba total ya lelo';

  @override
  String get repDetailed => 'Lapolo ya mobimba';

  @override
  String get repDetailedHint =>
      'Eteki moko moko, biloko, bateki, bibimisi, baniongo, stock';

  @override
  String repSales(int count, String montant) {
    return '🛒 BITEKI ($count) : $montant';
  }

  @override
  String get repProducts => '📦 BILOKO ETEKAMI';

  @override
  String get repBySeller => '👤 NA MOTEKI';

  @override
  String get repByMethod => '💳 NA LOLENGE YA KOFUTA';

  @override
  String repExpenses(String montant) {
    return '💸 BIBIMISI ($montant)';
  }

  @override
  String repDebtsCollected(String montant) {
    return '💰 BANIONGO EFUTAMI ($montant)';
  }

  @override
  String repNewCredits(String montant) {
    return '📝 BANIONGO YA SIKA ($montant)';
  }

  @override
  String get repToReorder => '⚠️ YA KOSOMBA LISUSU';

  @override
  String repCredit(String montant) {
    return 'niongo $montant';
  }

  @override
  String repMore(int count) {
    return '…mpe $count mosusu';
  }

  @override
  String get retCancelTitle => 'Longola eteki';

  @override
  String get retNoCancelRight =>
      'Kaka mokambi mpe nkolo nde bakoki kolongola eteki.';

  @override
  String get retNoReturnRight =>
      'Kaka mokambi mpe nkolo nde bakoki kokoma bozongisi.';

  @override
  String retTooLate(String date, int jours, int limite) {
    return 'Ntango ya kozongisa eleki : eteki ya $date (mikolo $jours eleki, ndelo mikolo $limite).\n\nKaka nkolo nde akoki kondima bozongisi oyo.';
  }

  @override
  String get retNothingToCancel =>
      'Eloko te ya kolongola na eteki oyo.\n\nBiloko nyonso esilaki kopesama na mosombi to kolongolama. Soki azongisi yango, salela « Kozongisa biloko ».';

  @override
  String get retNothingToReturn =>
      'Eloko te ya kozongisa na eteki oyo.\n\nTo nyonso ezongisamaki, to biloko epesami naino te na mosombi (na likambo yango, salela « Longola eteki »).';

  @override
  String get retModeAvoirHint =>
      'Mbongo ebakisami na compte ya mosombi : akoki kosalela yango na kesi.';

  @override
  String get retModeKeepHint =>
      'Magazini ebombi mbongo (avance ezongisami te).';

  @override
  String get retModeCashHint => 'Mbongo ebimi na kesi.';

  @override
  String retSaleOf(String date, String age) {
    return 'Eteki ya $date • $age';
  }

  @override
  String retInvoiceAmount(String montant) {
    return 'Fakture : $montant';
  }

  @override
  String retStillOwes(String montant) {
    return 'Mosombi azali naino na niongo : $montant';
  }

  @override
  String get retCancelInfo =>
      'Biloko mosombi azwaki yango te : ezongi na stock mpe eteki elongolami mpo na biloko oyo.';

  @override
  String retLateAccepted(int jours) {
    return 'Ntango eleki (mikolo $jours) : bozongisi endimami na nkolo lokola likambo ya sipesiale.';
  }

  @override
  String get retItemsToCancel => 'Biloko ya kolongola';

  @override
  String get retItemsReturned => 'Biloko ezongisami';

  @override
  String retPrice(String montant) {
    return 'Talo : $montant';
  }

  @override
  String retNotPicked(int count) {
    return 'ezwami te : $count';
  }

  @override
  String retReturnable(int count) {
    return 'ekoki kozongisama : $count';
  }

  @override
  String retAlreadyReturned(int count) {
    return 'esilaki kozongisama : $count';
  }

  @override
  String get retResell => 'Zongisa na koteka';

  @override
  String get retDamaged => 'Ebebi (bobungisi)';

  @override
  String get retCancelAll => 'Longola nyonso';

  @override
  String get retCancelReason => 'Ntina ya kolongola *';

  @override
  String get retReturnReason => 'Ntina ya kozongisa *';

  @override
  String get retCancelHint => 'Ndakisa : mosombi ayaki te, ntango eleki…';

  @override
  String get retReturnHint => 'Ndakisa : bonene ebongi te, mabe ya kosala…';

  @override
  String retCancelledAmount(String montant) {
    return 'Mbongo elongolami : $montant';
  }

  @override
  String retReturnAmount(String montant) {
    return 'Mbongo ya bozongisi : $montant';
  }

  @override
  String retDeducted(String montant) {
    return 'Elongolami na niongo ya mosombi : $montant';
  }

  @override
  String retAlreadyPaid(String montant) {
    return 'Mosombi asilaki kofuta : $montant';
  }

  @override
  String retToGiveBack(String montant) {
    return 'Ya kozongisela mosombi : $montant';
  }

  @override
  String get retCash => 'Mbongo ya maboko';

  @override
  String get retCredit => 'Avoir';

  @override
  String get retKeep => 'Bomba';

  @override
  String get retPhoneLabel => 'Telefone ya compte ya mosombi *';

  @override
  String get retPhoneError => 'Avoir esengeli telefone ya mosombi';

  @override
  String get retChooseItems => 'Pona biloko';

  @override
  String retValidateCancel(String montant) {
    return 'Ndima bolongoli ($montant)';
  }

  @override
  String retValidateReturn(String montant) {
    return 'Ndima bozongisi ($montant)';
  }

  @override
  String get retNeedReason => 'Koma ntina mpo na kondima.';

  @override
  String get retConfirmCancel => 'Ndima bolongoli';

  @override
  String get retConfirmReturn => 'Ndima bozongisi';

  @override
  String get retDamagedShort => 'ebebi';

  @override
  String retAmount(String montant) {
    return 'Mbongo : $montant';
  }

  @override
  String retDamagedCount(int count) {
    return 'Biloko $count ebebi : ezongi na stock te.';
  }

  @override
  String retCreditTo(String montant, String tel) {
    return 'Avoir ya $montant etiami na compte $tel.';
  }

  @override
  String get retIrreversible => 'Mosala oyo ekoki kozongisama te.';

  @override
  String get retBack => 'Zonga';

  @override
  String get retValidate => 'Ndima';

  @override
  String get retCancelSaved => 'Bolongoli ebombami.';

  @override
  String get retReturnSaved => 'Bozongisi ebombami.';

  @override
  String retGiveCash(String montant) {
    return 'Zongisela mosombi $montant na mbongo ya maboko.';
  }

  @override
  String retCreditAdded(String montant, String solde) {
    return 'Avoir ya $montant ebakisami na compte ya mosombi (solde ya sika : $solde).';
  }

  @override
  String retDepositKept(String montant) {
    return 'Avance ya $montant ebombami na magazini.';
  }

  @override
  String retDebtReduced(String montant) {
    return 'Niongo ya mosombi ekiti na $montant.';
  }

  @override
  String get retOffline => '(ekotindama ntango internet ekozonga)';

  @override
  String get caisseNoShopProducts =>
      'Biloko ezali te na stock ya magazini oyo.\nBakisa biloko (kosomba to kotinda uta na magazini monene).';

  @override
  String stockShowOut(int count) {
    return 'Tala oyo esili ($count)';
  }

  @override
  String get stockShowInStock => 'Zonga na biloko ezali na stock';

  @override
  String get livTitle => 'Ya kopesa';

  @override
  String livButtonLate(int count) {
    return 'Ya kopesa ($count eleki ntango)';
  }

  @override
  String get livNoneTitle => 'Biloko moko te ezali kozela kopesama';

  @override
  String get livNoneSub => 'Basombi nyonso bazwi biloko na bango.';

  @override
  String livWaitingLate(int count, int late) {
    return 'Basombi $count bazali kozela — $late eleki ntango';
  }

  @override
  String livWaiting(int count) {
    return 'Basombi $count bazali kozela biloko na bango';
  }

  @override
  String get livNoWhatsapp => 'Ekoki te kofungola WhatsApp.';

  @override
  String get livHandOverTitle => 'Kopesa biloko';

  @override
  String livClient(String nom) {
    return 'Mosombi : $nom';
  }

  @override
  String get livWhatNow => 'Lakisa nini mosombi azali kozwa sikoyo :';

  @override
  String get livAllGiven => 'Nyonso esilaki kopesama.';

  @override
  String livRemainDone(int reste, int deja) {
    return 'Etikali $reste (esilaki kopesama : $deja)';
  }

  @override
  String livToHand(int count) {
    return 'Ya kopesa : $count';
  }

  @override
  String get livChooseOne => 'Pona ata eloko moko ya kopesa.';

  @override
  String livPartialAfter(int count) {
    return 'Kobima ndambo : biloko $count ekotikala kozwa.';
  }

  @override
  String get livComplete => 'Kopesa mobimba : nyonso epesami.';

  @override
  String livWarnUnpaid(String montant) {
    return 'Keba : etikali $montant ya kofuta.';
  }

  @override
  String get livValidateExit => 'Ndima kobima';

  @override
  String get livAllDelivered => 'Iyo, nyonso epesami';

  @override
  String get livSavedOffline =>
      'Kobima ekomami na telefone. Ekotindama ntango internet ekozonga.';

  @override
  String livCompleteSaved(String client) {
    return 'Kopesa mobimba ekomami mpo na $client.';
  }

  @override
  String livPartialSaved(int count) {
    return 'Kobima ndambo ekomami : etikali biloko $count ya kozwa.';
  }

  @override
  String livLatePassed(String date) {
    return 'Ntango eleki (ndelo : $date)';
  }

  @override
  String livLateDays(int jours, String date) {
    return 'Ntango eleki na mikolo $jours (ndelo : $date)';
  }

  @override
  String livPickToday(String date) {
    return 'Ya kozwa lelo (ndelo : $date)';
  }

  @override
  String livPickTomorrow(String date) {
    return 'Ya kozwa liboso ya lobi mpokwa ($date)';
  }

  @override
  String livPickBefore(String date, int jours) {
    return 'Ya kozwa liboso ya $date (mikolo $jours etikali)';
  }

  @override
  String livCall(String tel) {
    return 'Benga $tel';
  }

  @override
  String get livPartial => 'Epesami ndambo';

  @override
  String livSoldOn(String date) {
    return 'Etekisami na $date';
  }

  @override
  String livSoldOnBy(String date, String vendeur) {
    return 'Etekisami na $date na $vendeur';
  }

  @override
  String get livStillToHand => 'Etikali kopesa :';

  @override
  String get livToHandColon => 'Ya kopesa :';

  @override
  String get livNothingToHand => 'eloko te ya kopesa';

  @override
  String livOutOf(String count) {
    return '(na $count)';
  }

  @override
  String livHanded(int count) {
    return 'epesami : $count';
  }

  @override
  String livCancelled(int count) {
    return '$count elongolami';
  }

  @override
  String get livAlreadyOut => 'Esilaki kobima :';

  @override
  String livUnpaid(String montant) {
    return 'Etikali kofuta : $montant — kozwa yango liboso ya kopesa';
  }

  @override
  String get livRemind => 'Kundolisa';

  @override
  String get livMarkDelivered => 'Tia lokola epesami';

  @override
  String livBy(String nom) {
    return '(na $nom)';
  }

  @override
  String get ccDepositTitle => 'Kotia mbongo ya mosombi';

  @override
  String get ccWithdrawTitle => 'Kobimisa mbongo ya mosombi';

  @override
  String get ccPhoneLabel => 'Telefone ya mosombi *';

  @override
  String get ccPhoneShort => 'Nimero ezali mokuse mingi';

  @override
  String get ccNameLabel => 'Nkombo ya mosombi';

  @override
  String get ccAmountLabel => 'Motuya (USD) *';

  @override
  String get ccMoreThanBalance => 'Eleki mbongo oyo ezali';

  @override
  String ccAvailable(String montant) {
    return 'Mbongo ezali : $montant';
  }

  @override
  String get ccCash => 'Mbongo ya maboko';

  @override
  String get ccSaveDeposit => 'Koma kotia mbongo';

  @override
  String get ccSaveWithdraw => 'Koma kobimisa mbongo';

  @override
  String ccDepositSaved(String montant) {
    return 'Kotia $montant ekomami.';
  }

  @override
  String ccWithdrawSaved(String montant) {
    return 'Kobimisa $montant ekomami.';
  }

  @override
  String get ccNewDeposit => 'Kotia mbongo ya sika';

  @override
  String get ccSearchHint => 'Nkombo to telefone…';

  @override
  String ccCount(int count) {
    return 'Basombi $count bazali na compte';
  }

  @override
  String ccTotalKept(String montant) {
    return 'Mbongo ya basombi ebombami : $montant';
  }

  @override
  String get ccNone =>
      'Compte ya mosombi ezali te.\nFina « Kotia mbongo ya sika » mpo na kosala yango.';

  @override
  String get ccAccountTitle => 'Compte ya mosombi';

  @override
  String get ccAvailableLabel => 'Mbongo ezali';

  @override
  String get ccDeposit => 'Kotia';

  @override
  String get ccWithdraw => 'Kobimisa';

  @override
  String get ccSendStatement => 'Tinda relevé na WhatsApp';

  @override
  String get ccHistory => 'Lisolo';

  @override
  String get ccNoMovement => 'Mouvement moko te.';

  @override
  String ccDateBy(String date, String nom) {
    return '$date • na $nom';
  }

  @override
  String ccBalanceAfter(String montant) {
    return 'Mbongo etikali : $montant';
  }

  @override
  String get depSearchHint => 'Luka mbongo ebimi...';

  @override
  String get depTitle => 'Bafuti mpe Mbongo ebimi';

  @override
  String get depTabAll => 'Bafuti nyonso';

  @override
  String get depTabByCat => 'Na lolenge';

  @override
  String get depExport => 'Kobimisa';

  @override
  String get depColDate => 'Mokolo';

  @override
  String get depColTitle => 'Motó / Ntina';

  @override
  String get depColCategory => 'Lolenge';

  @override
  String get depColAmount => 'Motuya';

  @override
  String get depColAuthor => 'Mokomi';

  @override
  String get depColNote => 'Likebisi';

  @override
  String get depReportTitle => 'Rapport ya Bafuti mpe Mbongo ebimi';

  @override
  String get depToExcel => 'Kobimisa na Excel';

  @override
  String get depPrintPdf => 'Kobimisa / PDF';

  @override
  String get depTotalAll => 'Motango mobimba ya mbongo ebimi';

  @override
  String depTotalFor(String categorie) {
    return 'Motango mpo na : $categorie';
  }

  @override
  String depNoResult(String recherche) {
    return 'Eloko te mpo na « $recherche »';
  }

  @override
  String get depNone => 'Mbongo ebimi moko te ekomami.';

  @override
  String depNote(String note) {
    return 'Likebisi : $note';
  }

  @override
  String get depEdit => 'Kobongola';

  @override
  String get depDelete => 'Kolongola';

  @override
  String get depAdd => 'Bakisa mbongo ebimi';

  @override
  String get depDeleteTitle => 'Kolongola mbongo ebimi';

  @override
  String get depDeleteConfirm =>
      'Ozali na ntembe te ya kolongola mbongo ebimi oyo?';

  @override
  String get depInvalidAmount => 'Svp tia motuya ya malamu (> 0)';

  @override
  String get depEdited => 'Mbongo ebimi ebongolami!';

  @override
  String get depSaved => 'Mbongo ebimi ekomami!';

  @override
  String depSaveError(String erreur) {
    return 'Libunga na ntango ya kokoma : $erreur';
  }

  @override
  String get depFormEdit => 'Bongola mbongo ebimi';

  @override
  String get depFormNew => 'Koma mbongo ebimi';

  @override
  String get depReasonRequired => 'Ntina esengeli';

  @override
  String get depReasonLabel => 'Ntina / Motó';

  @override
  String get depReasonHint => 'ndakisa: Lifuti ya ndako, Courant...';

  @override
  String get depAmountRequired => 'Motuya esengeli';

  @override
  String get depAmountInvalid => 'Motuya ezali malamu te';

  @override
  String get depCategoryLabel => 'Lolenge ya mbongo ebimi';

  @override
  String depDate(String date) {
    return 'Mokolo : $date';
  }

  @override
  String get depNoteLabel => 'Likebisi (ezali na bosenga te)';

  @override
  String get depSaveChanges => 'Koma mbongwana';

  @override
  String get depSaveExpense => 'Koma mbongo ebimi';

  @override
  String get depCatAll => 'Nyonso';

  @override
  String get depCatRent => 'Lifuti ya ndako';

  @override
  String get depCatSalaries => 'Lifuti ya basali';

  @override
  String get depCatUtilities => 'Courant mpe Mai';

  @override
  String get depCatTransport => 'Transport / Esanzi';

  @override
  String get depCatTaxes => 'Mpako';

  @override
  String get depCatMaintenance => 'Kobongisa';

  @override
  String get depCatMarketing => 'Publicité';

  @override
  String get depCatOther => 'Mosusu';

  @override
  String get blTraceTitle => 'Bolandeli esengeli';

  @override
  String blTraceMsg(String montant, String seuil) {
    return 'Mokanda oyo ya kopesa biloko ezali $montant USD (eleki ndelo ya $seuil USD).\n\nMpo na bokengi ya mbongo mpe bolandeli, nkombo ya mosombi mpe nimero ya telefone esengeli.';
  }

  @override
  String get blTitle => 'Mokanda ya kopesa biloko';

  @override
  String get blPrint => 'Imprimer';

  @override
  String get blShare => 'Kokabola (WhatsApp, e-mail…)';

  @override
  String blPdfError(String erreur) {
    return 'Ekoki te kosala PDF : $erreur';
  }

  @override
  String get blPrintShare => 'Imprimer / Kokabola';

  @override
  String get blMyShop => 'Magazini na ngai';

  @override
  String blPhoneShort(String tel) {
    return 'Tel : $tel';
  }

  @override
  String get blDeliveredTo => 'MOSOMBI APESAMI :';

  @override
  String get blCounterClient => 'Mosombi ya comptoir';

  @override
  String blAddress(String adresse) {
    return 'Adresi : $adresse';
  }

  @override
  String get blNotSpecified => 'Elobami te';

  @override
  String blPhone(String tel) {
    return 'Telefone : $tel';
  }

  @override
  String get blColItem => 'Eloko';

  @override
  String get blColQty => 'Motango';

  @override
  String get blColUnit => 'Ntalo';

  @override
  String get blColTotal => 'Nyonso';

  @override
  String get blGrandTotal => 'MOTANGO MOBIMBA : ';

  @override
  String get blDeliverer => 'Mopesi / Motindi';

  @override
  String get blCustomerSign => 'Mosombi (andimi)';

  @override
  String get panRateTitle => 'Taux ya lelo (USD -> FC)';

  @override
  String get panRateFor1 => 'Taux mpo na USD 1';

  @override
  String get panUpdate => 'Kobongisa';

  @override
  String get panClear => 'Kolongola biloko nyonso';

  @override
  String get panEmpty => 'Panier na yo ezali pamba';

  @override
  String get panTotal => 'Motango ya kofuta :';

  @override
  String get panCheckout => 'KOFUTISA';

  @override
  String get panRateLocked =>
      'Kaka nkolo (to moto apesami ndingisa) nde akoki kobongola taux.';

  @override
  String get payCreditNeedsPhone =>
      'Mpo na koteka na niongo, koma nimero ya telefone ya mosombi (ata mituya 9).';

  @override
  String get debtClientPhone => 'Telefone ya mosombi *';

  @override
  String get debtPhoneRequired =>
      'Nimero ya telefone ya mosombi esengeli mpo na niongo (ata mituya 9).';

  @override
  String get payCreditNeedsName =>
      'Mpo na koteka na niongo, koma nkombo ya mosombi.';

  @override
  String get debtNameRequired => 'Nkombo ya mosombi esengeli mpo na niongo.';

  @override
  String get cloTitle => 'Kokanga kaisi';

  @override
  String get cloButton => 'Kanga kaisi';

  @override
  String cloDoneAt(String heure) {
    return 'Kaisi ekangami na ngonga $heure';
  }

  @override
  String get cloBoutique => 'Butiki';

  @override
  String get cloPickBoutique => 'Pona butiki oyo okokanga';

  @override
  String get cloBlindInfo =>
      'Tanga mbongo ezali na tiroir mpe koma oyo omoni. Kokoma motuya mosusu te: nkolo akokokanisa na biteki.';

  @override
  String get cloFloatMorning => 'Mbongo ya ebandeli ntongo';

  @override
  String get cloCounted => 'Mbongo etangami na tiroir';

  @override
  String get cloMobileReceived => 'Mobile Money ezwami lelo';

  @override
  String get cloMobileHint => 'Mobimba ezwami na telefone ya butiki, na dolare';

  @override
  String get cloFloatTomorrow =>
      'Mbongo etikami mpo na lobi (ezali na makambo te)';

  @override
  String get cloNote => 'Likebi (ezali na makambo te)';

  @override
  String get cloInDollars => 'Na dolare (\$)';

  @override
  String get cloInFrancs => 'Na falanga (FC)';

  @override
  String get cloSave => 'Bomba kokanga';

  @override
  String get cloConfirmTitle => 'Bomba kokanga?';

  @override
  String get cloConfirmBody => 'Soki ebombami, ekoki lisusu kobongwana te.';

  @override
  String get cloSaved => 'Kokanga ebombami. Nkolo akomona mbano.';

  @override
  String get cloAlreadyDone => 'Kaisi oyo ekangami lelo.';

  @override
  String get cloResult => 'Mbano ya kokanga';

  @override
  String get cloCash => 'Mbongo ya mabóko';

  @override
  String get cloMobile => 'Mobile Money';

  @override
  String get cloExpected => 'Ezalaki kozela';

  @override
  String get cloCountedShort => 'Etangami';

  @override
  String get cloGap => 'Bokeseni';

  @override
  String get cloOk => 'Malamu ✓';

  @override
  String cloMissing(String montant) {
    return 'Ezangi $montant';
  }

  @override
  String cloSurplus(String montant) {
    return 'Eleki na $montant';
  }

  @override
  String get cloDetail => 'Ndimbola ya oyo ezalaki kozela';

  @override
  String get cloLineFloat => 'Mbongo ya ebandeli';

  @override
  String get cloLineSales => 'Biteki';

  @override
  String get cloLineDebts => 'Banyongo efutami';

  @override
  String get cloLineDeposits => 'Mbongo batiaki na ba compte';

  @override
  String get cloLineWithdrawals => 'Mbongo babimisi na ba compte';

  @override
  String get cloLineExpenses => 'Bibimisi';

  @override
  String get cloLineSuppliers => 'Bapesi biloko bafutami';

  @override
  String get cloLineRefunds => 'Bozongisi mbongo';

  @override
  String get cloLineOther => 'Bafuti mosusu (karte, virement…), etangami te';

  @override
  String get cloExpensesHidden =>
      'Bibimisi ekoki kotangama te: oyo ezalaki kozela ekoki koleka.';

  @override
  String cloAfterSales(String nombre, String montant) {
    return 'Biteki $nombre sima ya kokanga: $montant';
  }

  @override
  String cloBy(String nom, String heure) {
    return 'Na $nom na ngonga $heure';
  }

  @override
  String get cloHistory => 'Lisolo ya kokanga';

  @override
  String get cloHistoryEmpty => 'Kokanga ezali naino te.';

  @override
  String get cloReopen => 'Fungola lisusu (longola kokanga)';

  @override
  String get cloReopenConfirm =>
      'Longola kokanga oyo? Kaisi ekoki kotangama lisusu.';

  @override
  String get cloAfterWarning =>
      'Kaisi ekangami lelo: koteka oyo ekolakisama \"sima ya kokanga\".';

  @override
  String cloRate(String taux) {
    return 'Motuya: 1 \$ = $taux FC';
  }

  @override
  String get cloLoading => 'Ezali kotanga oyo ezalaki kozela…';

  @override
  String cloDoneBy(String heure, String nom) {
    return 'Ekangami na ngonga $heure na $nom';
  }

  @override
  String get cloSavedShort => 'Kokanga ebombami.';

  @override
  String get caiTitle => 'Kaisi';

  @override
  String get caiNewProduct => 'Eloko ya sika';

  @override
  String get caiSettings => 'Mibongiseli';

  @override
  String get caiExport => 'Bimisa liste ya biloko';

  @override
  String get caiExportExcel => 'Bimisa na Excel';

  @override
  String get caiExportPdf => 'Kokokola / PDF';

  @override
  String get caiColName => 'Eloko';

  @override
  String get caiColStock => 'Stock';

  @override
  String get caiColPrice => 'Ntalo ya koteka';

  @override
  String get caiCatalogTitle => 'Liste ya biloko';

  @override
  String caiProfileError(String erreur) {
    return 'Ekoki kofungola profil na yo te: $erreur';
  }

  @override
  String get caiPickShop => 'Pona butiki ya koteka';

  @override
  String caiSellingIn(String nom) {
    return 'Koteka: $nom';
  }

  @override
  String get caiMainShop => 'Butiki ya liboso';

  @override
  String get payDeliveryNote => 'Mokanda ya bopesi';

  @override
  String get debtOrigin => 'Niongo oyo euti wapi?';

  @override
  String get debtOriginSale => 'Koteka libanda ya kaisi';

  @override
  String get debtOriginLoan => 'Mbongo ya kodefisa';

  @override
  String get debtOriginOld => 'Niongo ya kala (kayé)';

  @override
  String get debtOriginPurchase => 'Kosomba na niongo';

  @override
  String get debtOriginBorrow => 'Mbongo ya kodefa';

  @override
  String get debtFromDrawer => 'Mbongo ebimi na kaisi';

  @override
  String get debtToDrawer => 'Mbongo ekoti na kaisi';

  @override
  String get debtOldPaid => 'Esilaki kofutama liboso ya Nguli';

  @override
  String get cloLineBorrowed => 'Mbongo ya kodefa (etiami na kaisi)';

  @override
  String get cloLineLent => 'Mbongo ya kodefisa (ezwami na kaisi)';

  @override
  String get prodPricePositive => 'Ntalo ya koteka esengeli koleka 0';

  @override
  String get prodNoNegative => 'Motango ya moins te';

  @override
  String payChangeToAccount(String montant) {
    return 'Tia mbongo ya kozongisa ($montant) na compte ya client';
  }

  @override
  String get delAccount => 'Longola compte na ngai';

  @override
  String get delTitle => 'Olongola compte?';

  @override
  String get delOwnerWarning =>
      'Ozali nkolo: mombongo MOBIMBA ekolongwa libela (biloko, ba ventes, ba niongo, comptabilité, ba compte ya ba clients, ba dépenses) mpe ba employés na yo bakokota lisusu te. Sala sauvegarde liboso soki olingi kobatela ba chiffres na yo.';

  @override
  String get delEmployeeWarning =>
      'Nzela na yo ya kokota ekolongwa libela. Ba ventes osalaki etikali na ba registres ya mombongo.';

  @override
  String get delConfirmWord => 'LONGOLA';

  @override
  String get delPassword => 'Mot de passe na yo';

  @override
  String get delSmsHint =>
      'Compte ya SMS: bima, kota lisusu, sima longola na kati ya miniti 5.';

  @override
  String get delButton => 'Longola libela';

  @override
  String get delProgress =>
      'Ezali kolongola… Tika application efungwama mpe tikala na internet.';

  @override
  String get delErrPassword => 'Mot de passe ezali malamu te.';

  @override
  String get delErrRelogin =>
      'Mpo na libateli, bima, kota lisusu, sima meka lisusu na kati ya miniti 5.';

  @override
  String get delErrNetwork =>
      'Internet ezali te. Kolongola esengeli internet: meka lisusu.';

  @override
  String get delErrUnknown =>
      'Kolongola esilaki te. Meka lisusu: oyo elongwaki ekozonga te.';

  @override
  String get delDone => 'Compte na yo elongwami.';

  @override
  String delTypeConfirm(String mot) {
    return 'Mpo na kondima, koma $mot';
  }

  @override
  String get delEmployeeAskOwner =>
      'Kaka patron na yo nde akoki kolongola nzela na yo ya Nguli. Senga ye yango, to komela biso na adresse oyo ezali na politique ya confidentialité.';

  @override
  String get teamRemove => 'Longola na équipe';

  @override
  String teamRemoveQuestion(String nom) {
    return 'Olongola $nom na équipe?';
  }

  @override
  String get teamRemoveInfo =>
      'Nzela na ye elongwami libela: akokota lisusu na butiki te. Ba ventes asalaki etikali. Soki azali kaka absent, kanga ye nde.';

  @override
  String teamRemoved(String nom) {
    return '$nom alongwami na équipe';
  }

  @override
  String get accountRemovedTitle => 'Nzela elongwami';

  @override
  String get accountRemovedInfo =>
      'Nzela na yo ya butiki oyo elongwami. Benga patron soki ezali libunga.';

  @override
  String get payChangeHow => 'Zongisa mbongo na:';

  @override
  String payChangeGive(String montant) {
    return 'Pesa: $montant';
  }

  @override
  String get scanTypeCode => 'Koma code na loboko';

  @override
  String get scanTypeCodeHint => 'Koma nimero oyo ekomami na nse ya ba barres.';

  @override
  String get scanTitle => 'Scanner code-barres';

  @override
  String get scanSwitchCamera => 'Bongola caméra';

  @override
  String get scanCameraNeeded => 'Nzela ya caméra esengeli';

  @override
  String get scanCameraAllow =>
      'Pesa nzela na caméra na ba paramètres ya telefone mpo na ko scanner ba codes-barres.';

  @override
  String get retry => 'Meka lisusu';

  @override
  String scanChecking(String fait, String total) {
    return 'Ezali kotala… $fait/$total';
  }

  @override
  String get scanStepBack =>
      'Zonga sima moke: code-barres mobimba esengeli kokota na cadre';

  @override
  String get accountSuspendedTitle => 'Compte ekangami';

  @override
  String get accountSuspendedInfo =>
      'Patron akangi nzela na yo.\nBenga ye mpo afungola yango lisusu.';

  @override
  String get backToLogin => 'Zonga na kokota';

  @override
  String authError(String erreur) {
    return 'Libunga ya kokota: $erreur';
  }

  @override
  String profileLoadError(String erreur) {
    return 'Libunga na kozwa profil:\n$erreur';
  }

  @override
  String get pwdOldWrong => 'Mot de passe ya kala ezali malamu te.';

  @override
  String get pwdTooWeak =>
      'Mot de passe ya sika ezali makasi te (ba lettres 6 to koleka).';

  @override
  String get pwdTooMany => 'Bomeki ebele. Zela miniti moke.';

  @override
  String get pwdNoInternet =>
      'Internet ezali te. Kobongola mot de passe esengeli internet.';

  @override
  String get pwdRelogin =>
      'Mpo na libateli, bima, kota lisusu, sima meka lisusu.';

  @override
  String get errorUnknown => 'Libunga eyebani te.';

  @override
  String get pwdFillAll => 'Tondisa bisika nyonso misato.';

  @override
  String get pwdMin6 =>
      'Mot de passe ya sika esengeli kozala na ba lettres 6 to koleka.';

  @override
  String get pwdMismatch => 'Ba mot de passe mibale ya sika ekokani te.';

  @override
  String get pwdSameAsOld =>
      'Mot de passe ya sika esengeli kokesana na oyo ya kala.';

  @override
  String get pwdSmsAccount =>
      'Compte oyo ekotaka na mot de passe te (kokota na SMS).';

  @override
  String get pwdChanged => 'Mot de passe ebongwani malamu.';

  @override
  String errorWith(String erreur) {
    return 'Libunga: $erreur';
  }

  @override
  String get pwdChangeTitle => 'Bongola mot de passe na ngai';

  @override
  String get pwdOld => 'Mot de passe ya kala';

  @override
  String get pwdNew => 'Mot de passe ya sika';

  @override
  String get pwdMinHint => 'Ba lettres 6 to koleka';

  @override
  String get pwdConfirm => 'Ndimisa mot de passe ya sika';

  @override
  String get lotOldStock => 'Stock ya liboso ya ba arrivages';

  @override
  String get lotArrival => 'Arrivage';

  @override
  String get lotSellFrom => 'Teka na arrivage';

  @override
  String lotChoice(String nom, String reste) {
    return '$nom (etikali $reste)';
  }

  @override
  String livMsgRest(String client, String liste, String boutique) {
    return 'Mbote $client, biloko na yo oyo etikali ($liste) ezali kozela yo na $boutique. ';
  }

  @override
  String livMsgAll(String client, String liste, String boutique) {
    return 'Mbote $client, biloko na yo ($liste) ezali kozela yo na $boutique. ';
  }

  @override
  String livMsgLate(String date) {
    return 'Mokolo ya kozwa ($date) eleki: svp yaka kozwa yango noki. ';
  }

  @override
  String livMsgBefore(String date) {
    return 'Svp yaka kozwa yango liboso ya $date. ';
  }

  @override
  String livMsgToPay(String montant) {
    return 'Oyo etikali kofuta: $montant. ';
  }

  @override
  String get livMsgThanks => 'Matondo!';

  @override
  String get lotProposed => 'epesami';

  @override
  String get cloByCurrency => 'Na mbongo (fond + ba ventes na espèces)';

  @override
  String get cloDollars => 'Ba dollars';

  @override
  String get cloFrancs => 'Ba francs';

  @override
  String cloExpCounted(String attendu, String compte) {
    return 'ezelamaki $attendu · etangami $compte';
  }

  @override
  String get cloByCurrencyNote =>
      'Ba niongo, ba dépenses mpe ba dépôts ekabolami na mbongo te: bokokanisi oyo ezali malamu soki mokolo ezalaki mingi na ba ventes.';

  @override
  String accMsgBalance(String nom, String boutique, String solde) {
    return 'Mbote $nom, solde na yo na $boutique ezali $solde.';
  }

  @override
  String get accMsgLast => 'Ba mouvements ya suka:';

  @override
  String get accMsgThanks => 'Matondo mpo na confiance na yo!';

  @override
  String get accMvtDeposit => 'Dépôt';

  @override
  String get logWrong => 'Nkombo (to e-mail) to mot de passe ezali malamu te.';

  @override
  String get logDisabled => 'Compte oyo ekangami. Benga patron.';

  @override
  String get logNoInternet => 'Internet ezali te. Tala réseau na yo.';

  @override
  String get logError => 'Libunga ya kokota.';

  @override
  String get logNoProfile => 'Profil moko te ezwami mpo na compte oyo.';

  @override
  String get logOk => 'Okoti malamu!';

  @override
  String logWelcome(String nom) {
    return 'Boyei malamu $nom!';
  }

  @override
  String logDbError(String erreur) {
    return 'Libunga ya kozwa ba données: $erreur';
  }

  @override
  String get fillAll => 'Tondisa bisika nyonso.';

  @override
  String get logEnterPhone => 'Koma nimero ya telefone.';

  @override
  String logSmsError(String erreur) {
    return 'Libunga ya SMS: $erreur';
  }

  @override
  String get logSmsSent => 'Code SMS etindami!';

  @override
  String get logEnterCode => 'Koma code oyo ozwi.';

  @override
  String get logBadCode => 'Code SMS ezali malamu te.';

  @override
  String get logWithPhone => 'Kota na nimero';

  @override
  String get logWithId => 'Kota na nkombo to e-mail';

  @override
  String get logIdLabel => 'E-mail to nkombo';

  @override
  String get logIdHelp => 'Mosali: koma nkombo oyo patron apesaki yo';

  @override
  String get logPassword => 'Mot de passe';

  @override
  String get logSignIn => 'Kota';

  @override
  String get logPhoneLabel => 'Telefone (ndakisa: +243970000000)';

  @override
  String get logSendSms => 'Tinda code SMS';

  @override
  String get logCodeLabel => 'Code ya ba chiffres 6 oyo ozwi na SMS';

  @override
  String get logValidateCode => 'Ndimisa code';

  @override
  String get logNew => 'Ozali sika na Nguli?';

  @override
  String get logCreateBusiness => 'Kela mombongo';

  @override
  String get regDone => 'Mombongo mpe compte esalemi malamu!';

  @override
  String regError(String erreur) {
    return 'Libunga na komikomisa: $erreur';
  }

  @override
  String get regCreate => 'Kela mombongo na ngai';

  @override
  String get regJoin => 'Kota na Nguli';

  @override
  String get regIntro => 'Bongisa mombongo na yo mpe kamba stock na pete.';

  @override
  String get regBusinessName => 'Nkombo ya mombongo *';

  @override
  String get regBusinessHint => 'ndakisa: Établissement La Grâce';

  @override
  String get regBusinessNeeded => 'Koma nkombo ya mombongo na yo';

  @override
  String get regManagerName => 'Nkombo na yo mobimba *';

  @override
  String get regNameNeeded => 'Koma nkombo na yo';

  @override
  String get regPhone => 'Telefone (ezali na ntina te)';

  @override
  String get regEmail => 'Adresse e-mail *';

  @override
  String get regEmailNeeded => 'Koma adresse e-mail';

  @override
  String get regEmailInvalid => 'Koma adresse e-mail ya malamu';

  @override
  String get regPassword => 'Mot de passe *';

  @override
  String get regConfirm => 'Ndimisa mot de passe *';

  @override
  String get regCreating => 'Ezali kosala compte…';

  @override
  String get regHaveAccount => 'Ozali na compte kala?';

  @override
  String get cloOldSalesFc =>
      'Ba ventes ya kala: mbongo ekanisami ezongisamaki na francs.';

  @override
  String get accMvtCredit => 'Avoir (bozongisi)';

  @override
  String get accMvtPurchase => 'Bosombi';

  @override
  String get accMvtWithdrawal => 'Retrait';

  @override
  String get impConfirm => 'Ndimisa import';

  @override
  String impConfirmBody(String nouveaux, String maj, String ignores) {
    return 'Biloko ya sika $nouveaux\nBiloko $maj ebongolami\nMilongo $ignores etikami\n\n';
  }

  @override
  String get impImport => 'Kotisa';

  @override
  String get impSaving => 'Ezali kobomba…';

  @override
  String impSavingProgress(String fait, String total) {
    return 'Ezali kobomba: $fait / $total';
  }

  @override
  String get impDone => 'Import esili';

  @override
  String impDoneBody(String nouveaux, String maj, String ignores) {
    return '🟢 Biloko ya sika $nouveaux\n🔵 Biloko $maj ebongolami\n⚪ Milongo $ignores etikami';
  }

  @override
  String get impColMissing => 'ezwami te';

  @override
  String impCheck(String doute) {
    return 'Ya kotala: $doute';
  }

  @override
  String impFileLine(String nom) {
    return '📄 Fichier: $nom';
  }

  @override
  String impCodeQty(String code, String qte) {
    return 'Code: $code • Motango: $qte';
  }

  @override
  String impAlready(String nom) {
    return '📦 Ezali kala na stock: $nom';
  }

  @override
  String impCodeStock(String code, String stock) {
    return 'Code: $code • Stock: $stock';
  }

  @override
  String get impSame => 'Eloko moko';

  @override
  String get impNew => 'Eloko ya sika';

  @override
  String impStockChange(String avant, String apres) {
    return 'Stock: $avant → $apres';
  }

  @override
  String impWillCreate(String qte) {
    return 'Eloko ya sika ekosalema (biteni $qte).';
  }

  @override
  String impNewLine(String qte, String code, String achat, String vente) {
    return 'Eloko ya sika • Motango: $qte$code\nNtalo ya kosomba: $achat • Ntalo ya koteka: $vente';
  }

  @override
  String impExistsLine(
      String nom, String avant, String apres, String achat, String vente) {
    return 'Ezali kala$nom • Stock: $avant → $apres\nNtalo ya kosomba: $achat • Ntalo ya koteka: $vente';
  }

  @override
  String impSkipped(String n, String raison) {
    return 'Molongo $n etikami: $raison';
  }

  @override
  String get impPreview => 'Botali ya import';

  @override
  String get impColumns => 'Ba colonnes oyo eyebani:';

  @override
  String get impColCode => 'Code-barres';

  @override
  String get impColName => 'Nkombo';

  @override
  String get impColQty => 'Motango';

  @override
  String get impColCost => 'Ntalo ya kosomba';

  @override
  String get impColPrice => 'Ntalo ya koteka';

  @override
  String get impNoHeader =>
      'Molongo ya ba titres ezali te: bolandi A=Code, B=Nkombo, C=Motango, D=Ntalo ya kosomba, E=Ntalo ya koteka esalelami.';

  @override
  String get impType => 'Lolenge ya import:';

  @override
  String get impModeArrivalInfo =>
      'Ba motango ya fichier EBAKISAMI na stock (biloko ya sika eyei).';

  @override
  String get impModeInventoryInfo =>
      'Stock EBONGOLAMI na ba motango ya fichier (sima ya kotanga).';

  @override
  String get impSupplier => 'Mopesi biloko';

  @override
  String get impListNo => 'Nimero ya liste';

  @override
  String impChipNew(String n) {
    return '$n ya sika';
  }

  @override
  String impChipUpd(String n) {
    return '$n ebongolami';
  }

  @override
  String impChipSkip(String n) {
    return '$n etikami';
  }

  @override
  String impChipCheck(String n) {
    return '$n ya kotala';
  }

  @override
  String impToCheck(String n) {
    return 'Biloko $n ya kotala (na orange): pona mpo na moko na moko.';
  }

  @override
  String get impChecked => 'Biloko etalami ✔ (okoki kaka kobongola)';

  @override
  String get impAllSame => 'Nyonso: eloko moko';

  @override
  String get impAllNew => 'Nyonso: eloko ya sika';

  @override
  String get impEmpty => 'Eloko moko te ezwami na fichier oyo.';

  @override
  String impChooseFirst(String n) {
    return 'Pona liboso: $n ya kotala';
  }

  @override
  String impImportN(String n) {
    return 'Kotisa biloko $n';
  }

  @override
  String get impModeArrivalWarn =>
      'Mode ARRIVAGE: ba motango EKOBAKISAMA na stock.';

  @override
  String get impModeInventoryWarn =>
      'Mode INVENTAIRE: stock EKOBONGOLAMA na ba motango ya fichier.';

  @override
  String get impOffline =>
      'Internet ezali te: ba mbongwana ekotindama soki réseau ezongi.';

  @override
  String get impUnchanged => 'ebongwani te';

  @override
  String get impInventory => 'Inventaire';

  @override
  String get arrTitle => 'Ba arrivages (packing lists)';

  @override
  String get arrEmpty =>
      'Arrivage moko te naino.\n\nKotisa packing list na mode « Arrivage » (Stock → Kotisa): ekomonana awa na mopesi na biloko na yango.';

  @override
  String arrNo(String n) {
    return 'N° $n';
  }

  @override
  String get arrNoSupplier => 'Mopesi alobami te';

  @override
  String arrListLine(
      String date, String boutique, String produits, String pieces) {
    return '$date · $boutique\nBiloko $produits · biteni $pieces';
  }

  @override
  String get arrNoNet => 'Internet ezali te: meka lisusu.';

  @override
  String get arrCancelQ => 'Longola arrivage oyo?';

  @override
  String arrCancelBody(String pieces) {
    return 'Ba motango ya packing list oyo EKOLONGWA na stock (biteni $pieces). Ba ntalo oyo import ebongolaki ekobongwana te.';
  }

  @override
  String get no => 'Te';

  @override
  String get arrCancelBtn => 'Longola arrivage';

  @override
  String get arrCancelled => 'Arrivage elongwami.';

  @override
  String get arrCancelOffline =>
      'Connexion ezali te: bolongoli ekotindama soki internet ezongi.';

  @override
  String arrCancelError(String erreur) {
    return 'Bolongoli ekoki te: $erreur';
  }

  @override
  String get arrSheet => 'Fiche ya arrivage';

  @override
  String get arrNotFound => 'Arrivage ezwami te.';

  @override
  String arrPlNo(String n) {
    return 'Packing list n° $n';
  }

  @override
  String arrReceived(String date) {
    return 'Ezwamaki na $date';
  }

  @override
  String arrShop(String nom) {
    return 'Butiki: $nom';
  }

  @override
  String arrFile(String nom) {
    return 'Fichier: $nom';
  }

  @override
  String arrCounts(String produits, String pieces) {
    return 'Biloko $produits · biteni $pieces';
  }

  @override
  String arrCancelledOn(String date) {
    return 'ELONGWAMI na $date';
  }

  @override
  String get arrSales => 'Ba ventes ya arrivage oyo';

  @override
  String arrSoldLeft(String vendu, String reste) {
    return 'Etekami: biteni $vendu · Etikali: biteni $reste';
  }

  @override
  String arrRevenue(String montant) {
    return 'Mbongo ya ba ventes: $montant';
  }

  @override
  String arrCost(String montant) {
    return 'Ntalo ya biteni oyo etekami: $montant';
  }

  @override
  String arrProfit(String montant) {
    return 'Litomba: $montant';
  }

  @override
  String get arrOldestFirst =>
      'Nguli epesaka liboso stock ya kala; moteki akoki kopona mosusu.';

  @override
  String arrLineCost(String montant) {
    return 'Kosomba $montant';
  }

  @override
  String arrLinePrice(String montant) {
    return 'Koteka $montant';
  }

  @override
  String get arrLineNew => 'eloko ya sika';

  @override
  String arrLineStats(String vendu, String reste, String benefice) {
    return 'Etekami $vendu · etikali $reste · litomba $benefice';
  }

  @override
  String get arrCancelThis => 'Longola arrivage oyo';

  @override
  String get stockImportExcel => 'Fichier Excel / CSV';

  @override
  String get stockImportPhoto => 'Foto ya facture (IA)';

  @override
  String get arrMainShop => 'Butiki monene';

  @override
  String get arrCancelledTag => 'ELONGWAMI';

  @override
  String arrCancelMissing(String n) {
    return 'Biteni $n ezali lisusu na stock te (etekami to ebimisami): stock ya biloko oyo ekokita na nse ya zéro.';
  }

  @override
  String arrCancelDeleted(String n) {
    return 'Biloko $n elongwamaki uta wana: etikami.';
  }

  @override
  String trfOnly(String nom, String dispo, String boutique) {
    return '« $nom »: kaka $dispo ezali na $boutique.';
  }

  @override
  String get trfConfirm => 'Ndimisa transfert';

  @override
  String trfTotal(String n) {
    return 'Nyonso: biloko $n';
  }

  @override
  String get trfDo => 'Tinda';

  @override
  String get trfOffline =>
      'Transfert ebombami sans réseau: ekotindama soki réseau ezongi.';

  @override
  String trfDone(String de, String vers) {
    return 'Transfert esalemi: $de → $vers';
  }

  @override
  String get trfTitle => 'Ba transferts ya stock';

  @override
  String get accessRestricted => 'Nzela ekangami';

  @override
  String get oneShopOnly => 'Butiki moko kaka';

  @override
  String get searchProduct => 'Luka eloko…';

  @override
  String get trfAll => 'Tinda nyonso';

  @override
  String get trfNoProduct => 'Eloko moko te ezali';

  @override
  String get trfChooseQty => 'Pona ba motango';

  @override
  String trfSummary(String articles, String produits) {
    return 'Biloko $articles • ba produits $produits';
  }

  @override
  String trfAvailable(String n) {
    return 'Ezali: $n';
  }

  @override
  String trfQtyMax(String n) {
    return 'Motango (koleka te $n)';
  }

  @override
  String get trfNone => 'Transfert moko te';

  @override
  String get trfTabNew => 'Ya sika';

  @override
  String get trfTabHistory => 'Lisolo';

  @override
  String pbSavedOffline(String n) {
    return 'Ba ntalo $n ebombami sans réseau (ekotindama soki réseau ezongi)';
  }

  @override
  String pbSaved(String n) {
    return 'Ba ntalo $n ebombami';
  }

  @override
  String get pbChooseShop => 'Pona butiki…';

  @override
  String get pbPickShop => 'Pona butiki';

  @override
  String get pbEmptyNormal => 'Esika ya pamba = ntalo ya momesano';

  @override
  String pbChanged(String n) {
    return 'Ba ntalo $n ebongolami';
  }

  @override
  String get pbTitle => 'Ntalo na butiki moko moko';

  @override
  String pbNormal(String prix) {
    return 'Ntalo ya momesano: $prix';
  }

  @override
  String get trfNeedStock =>
      'Esengeli ndingisa « Kamba stock » mpo na kosala ba transferts.';

  @override
  String get trfNeedTwoShops =>
      'Kela ba butiki 2 to koleka (Paramètres → Ba butiki na ngai) mpo na kotinda stock.';

  @override
  String get trfAllSearch => 'Nyonso (bolukiluki)';

  @override
  String get trfNoStock => 'Butiki oyo ezali na stock ya kotinda te.';

  @override
  String get trfNoneInfo => 'Ba transferts oyo esalemi ekomonana awa.';

  @override
  String get pbNeedStock =>
      'Esengeli ndingisa « Kamba stock » mpo na kobongola ba ntalo.';

  @override
  String get pbNeedTwoShops =>
      'Kela ba butiki 2 to koleka mpo na kotia ba ntalo ekeseni.';

  @override
  String get pbPickShopInfo =>
      'Sima koma ntalo ya koteka ya eloko moko moko na butiki oyo.';

  @override
  String repColAmount(String devise) {
    return 'Mbongo ($devise)';
  }

  @override
  String get repToday => 'LELO';

  @override
  String get repYesterday => 'LOBI';

  @override
  String get rep7Days => 'MIKOLO 7';

  @override
  String get repThisMonth => 'SANZA OYO';

  @override
  String get repLastMonth => 'SANZA ELEKI';

  @override
  String get repThisYear => 'MBULA OYO';

  @override
  String get repDates => 'BA DATES…';

  @override
  String get repColItem => 'Eloko';

  @override
  String get repGross => 'Ba ventes nyonso';

  @override
  String get repReturns => 'Bozongisi mpe bolongoli';

  @override
  String get repNetSales => 'BA VENTES PETO';

  @override
  String get repCogs => 'Ntalo ya biloko oyo etekami';

  @override
  String get repGrossMargin => 'LITOMBA YA LIBOSO';

  @override
  String get repOtherIncome => 'Ba mbano mosusu (ba acomptes ebatelami)';

  @override
  String repOfWhich(String nom) {
    return 'na kati $nom';
  }

  @override
  String get repLosses => 'Ba bobungisi (biloko ebebi)';

  @override
  String get repNet => 'LITOMBA PETO';

  @override
  String get repNbSales => 'Motango ya ba ventes';

  @override
  String get repAvgBasket => 'Panier ya kati';

  @override
  String get repCashedLong => 'Mbongo ezwami (efutami na vente)';

  @override
  String get repCreditsLong => 'Ba crédits epesami (oyo etikali kofuta)';

  @override
  String get repByShopUp => 'NA BUTIKI';

  @override
  String get repShopSales => 'Ba ventes peto / motango ya ba ventes';

  @override
  String get repShopCash => 'Mbongo ezwami / ba crédits';

  @override
  String get repStockCost => 'Stock (ntalo ya kosomba)';

  @override
  String get repBySellerUp => 'NA MOTEKI';

  @override
  String repSellerLine(String nom, String n) {
    return '$nom (ba ventes $n)';
  }

  @override
  String get repTopUp => 'BILOKO OYO ETEKAMAKA MINGI';

  @override
  String get repDormantUp => 'EKOTEKAMA TE (ezali na stock, vente moko te)';

  @override
  String repFull(String periode) {
    return 'Rapport mobimba $periode';
  }

  @override
  String repFromTo(String debut, String fin) {
    return 'banda $debut tii $fin';
  }

  @override
  String get repAllShops => 'Ba butiki nyonso';

  @override
  String get repIncomeStatement => 'Compte ya litomba';

  @override
  String get repExportExcel => 'Bimisa na Excel';

  @override
  String get repPrintPdf => 'Bimisa / PDF';

  @override
  String repExpError(String erreur) {
    return 'Libunga ya ba dépenses: $erreur';
  }

  @override
  String repLoadError(String erreur) {
    return 'Ekoki te kozwa ba données: $erreur';
  }

  @override
  String get repSearchClient => 'Luka client';

  @override
  String repPaidAtSale(String devise) {
    return '$devise • efutami na vente';
  }

  @override
  String get repCreditsGiven => 'Ba crédits epesami';

  @override
  String repLeftToPay(String devise) {
    return '$devise • etikali kofuta';
  }

  @override
  String get repTapDetail => 'Simba molongo mpo na makambo mingi';

  @override
  String get repByShop => 'Na butiki';

  @override
  String get repTop => 'Biloko oyo etekamaka mingi';

  @override
  String get repDormant => 'Ekotekama te';

  @override
  String repAmountsNote(String devise) {
    return 'Ba mbongo na $devise • Ekokanisami na tango eleki ya molai moko.';
  }

  @override
  String get repVsPrevNone => '— na tango eleki';

  @override
  String repVsPrev(String pct) {
    return '$pct % na tango eleki';
  }

  @override
  String get repNoActivity => 'Mosala moko te na tango oyo';

  @override
  String get repNetMargin => 'Litomba peto';

  @override
  String get repNetSalesShort => 'Ba ventes peto';

  @override
  String get repGrossMarginShort => 'Litomba ya liboso';

  @override
  String repBasket(String montant) {
    return 'Panier $montant';
  }

  @override
  String get repDepositsKept => 'Ba acomptes ebatelami';

  @override
  String get repLossesTitle => 'Ba bobungisi: biloko ebebi';

  @override
  String get repNoData => 'Ba données ezali te na tango oyo';

  @override
  String get repSalesShort => 'Ba ventes';

  @override
  String get repNbShort => 'Ba ventes';

  @override
  String get repCreditsShort => 'Ba crédits';

  @override
  String get repStockShort => 'Stock (kosomba)';

  @override
  String repNSales(String n) {
    return 'Ba ventes $n';
  }

  @override
  String repPieces(String n) {
    return 'Biteni $n';
  }

  @override
  String repAndMore(String n) {
    return '… mpe $n mosusu';
  }

  @override
  String get repAllSold => 'Biloko nyonso ya stock etekami 👍';

  @override
  String repTiedUp(String n, String montant) {
    return 'Biloko $n • $montant ekangami (ntalo ya kosomba)';
  }

  @override
  String repStockN(String n) {
    return 'Stock: $n';
  }

  @override
  String get repWhoOwes => 'Nani azali kaka na niongo';

  @override
  String get repPeriodSales => 'Ba ventes ya tango';

  @override
  String repUnitCost(String montant) {
    return 'Ntalo ya kosomba ya moko: $montant';
  }

  @override
  String get repMarginPerItem => 'Litomba na eloko moko moko';

  @override
  String repSaleCost(String vente, String achat) {
    return 'Vente: $vente | Kosomba: $achat';
  }

  @override
  String get repExpByCat => 'Ba charges mpe ba dépenses na lolenge';

  @override
  String repPctOfCosts(String pct) {
    return '$pct % ya ba charges';
  }

  @override
  String get repNetResult => 'Litomba peto';

  @override
  String get repSold => 'Etekami';

  @override
  String get repAmount => 'Mbongo';

  @override
  String get repStockValue => 'Stock / motuya ya kosomba';

  @override
  String get repDormantInfo => 'Ezali na stock, vente moko te';

  @override
  String get repCostsExpenses => 'Ba charges mpe ba dépenses';

  @override
  String rateAdjustTip(String devise) {
    return 'Bongisa taux ya $devise';
  }

  @override
  String rateTitle(String code) {
    return 'Taux ya mbongo (USD → $code)';
  }

  @override
  String rateAdjustInfo(String devise) {
    return 'Bongisa taux ya leta / ya zando mpo na $devise:';
  }

  @override
  String get rateUpdate => 'Bongisa';

  @override
  String get bakTitle => '💾 Sauvegarde mobimba';

  @override
  String get bakInfo =>
      'Ba données nyonso na fichier moko ya kobomba (WhatsApp, Drive). Toli: poso nyonso mpe liboso ya mosala monene.';

  @override
  String get bakReady => '💾 Sauvegarde ezali prêt';

  @override
  String bakError(String erreur) {
    return 'Sauvegarde ekoki te (internet esengeli): $erreur';
  }

  @override
  String get shopLabel => 'Butiki:';

  @override
  String shopDisabled(String nom) {
    return '$nom (ekangami)';
  }

  @override
  String shopMemberMoved(String membre, String boutique) {
    return '$membre azali sikoyo kosala na « $boutique »';
  }

  @override
  String get shopChoose => 'Pona butiki';

  @override
  String get jrnCardTitle => '📒 Journal: nani asalaki nini';

  @override
  String get jrnCardInfo =>
      'Misala ya équipe mokolo na mokolo: ba ventes, bozongisi, stock, ba niongo…';

  @override
  String jrnError(String erreur) {
    return 'Journal etangami te: $erreur';
  }

  @override
  String get jrnEmpty => 'Mosala moko te ekomami mokolo wana.';

  @override
  String get jrnEveryone => 'Bato nyonso';

  @override
  String get cptMonths =>
      'Sanza ya yambo,Sanza ya mibale,Sanza ya misato,Sanza ya minei,Sanza ya mitano,Sanza ya motoba,Sanza ya nsambo,Sanza ya mwambe,Sanza ya libwa,Sanza ya zomi,Sanza ya zomi na moko,Sanza ya zomi na mibale';

  @override
  String cptSynced(String n) {
    return 'Ba ventes $n ezongisami malamu!';
  }

  @override
  String get cptUpToDate => 'Journal epetolami mpe ezali à jour.';

  @override
  String cptSyncError(String erreur) {
    return 'Libunga na synchronisation: $erreur';
  }

  @override
  String cptCleaned(String n) {
    return 'Bopetoli esili: ba écritures $n ya kala elongwami.';
  }

  @override
  String get cptNothingToClean => 'Écriture ya kala moko te ezwami.';

  @override
  String cptCleanError(String erreur) {
    return 'Libunga na bopetoli: $erreur';
  }

  @override
  String get cptExportingPdf => 'Ezali kobimisa Grand Livre PDF…';

  @override
  String get cptExportingCsv => 'Ezali kobimisa CSV / Excel…';

  @override
  String get cptReversed => 'Écriture ezongisami malamu.';

  @override
  String cptReverseError(String erreur) {
    return 'Libunga na bozongisi: $erreur';
  }

  @override
  String get cptConfirmDelete => 'Ndimisa bolongoli';

  @override
  String get cptDeleteQ => 'Olingi solo kolongola écriture oyo?';

  @override
  String get cptDeleted => 'Écriture elongwami.';

  @override
  String cptDeleteError(String erreur) {
    return 'Libunga na bolongoli: $erreur';
  }

  @override
  String get cptTitle => 'Comptabilité SYSCOHADA';

  @override
  String get cptExportPdf => 'Bimisa Grand Livre PDF';

  @override
  String get cptSyncTip => 'Synchroniser / zongisa ba ventes';

  @override
  String get cptCleanDup => 'Petola ba doublons';

  @override
  String get cptExportCsv => 'Bimisa CSV / Excel';

  @override
  String get cptTabJournal => 'Journal';

  @override
  String get cptTabBalance => 'Bilan & bokuse';

  @override
  String cptLoadError(String erreur) {
    return 'Libunga ya kozwa: $erreur';
  }

  @override
  String get cptManual => 'Kokoma na loboko (OD)';

  @override
  String get cptSearch => 'Luka libelle, compte…';

  @override
  String get cptAcc701 => '701 Ba ventes';

  @override
  String get cptAcc411 => '411 Ba clients';

  @override
  String get cptAcc419 => '419 Ba avances';

  @override
  String get cptAcc571 => '571 Caisse';

  @override
  String get cptAcc521 => '521 Banque';

  @override
  String get cptAcc6 => 'Classe 6 Ba charges';

  @override
  String get cptAll => 'Nyonso';

  @override
  String get cptAccount => 'Compte';

  @override
  String get cptNoMatch => 'Écriture moko te ekokani na ba critères.';

  @override
  String get cptCatchUp => 'Zongisa ba ventes ya kala';

  @override
  String get cptReverse => 'Zongisa (longola)';

  @override
  String get cptSummary => 'Bokuse ya nyonso';

  @override
  String get cptCash => 'Mbongo nyonso (571/521)';

  @override
  String get cptRevenue => 'Mbongo ya ba ventes (701)';

  @override
  String get cptAdvances => 'Ba avances mpe ba acomptes ezwami (419)';

  @override
  String get cptReceivables => 'Ba niongo ya ba clients (411)';

  @override
  String get cptCharges => 'Ba charges mpe ba bosombi (classe 6)';

  @override
  String get cptResult => 'Litomba ekanisami (ba ventes − ba charges)';

  @override
  String get cptBalanceNote =>
      'Banda ebandeli tii lelo. Ba sanza oyo esili ekusamaka mbala moko mpo na kokende noki.';

  @override
  String get cptRecompute => 'Tanga lisusu bilan mobimba';

  @override
  String get ecrMin2 => 'Écriture esengeli kozala na milongo 2 to koleka.';

  @override
  String get ecrNeedAmount => 'Koma ata mbongo moko na débit to na crédit.';

  @override
  String ecrUnbalanced(String ecart) {
    return 'Écriture ekokani te (bokeseni: $ecart).';
  }

  @override
  String get ecrNew => 'Écriture ya sika';

  @override
  String get ecrEdit => 'Bongola écriture';

  @override
  String get ecrDate => 'Mokolo ya écriture';

  @override
  String get ecrRef => 'N° ya pièce / réf.';

  @override
  String get ecrLabel => 'Libelle ya pièce';

  @override
  String get ecrLines => 'Milongo ya écriture';

  @override
  String get ecrAddLine => 'Bakisa molongo';

  @override
  String get ecrAccount => 'Compte SYSCOHADA';

  @override
  String get ecrAccountHint => 'ndakisa: 601100';

  @override
  String get ecrAccountName => 'Nkombo ya compte';

  @override
  String get ecrAccountNameHint => 'ndakisa: Bosombi ya biloko';

  @override
  String get ecrDebit => 'Débit';

  @override
  String get ecrCredit => 'Crédit';

  @override
  String ecrTotalDebit(String montant) {
    return 'Nyonso débit: $montant';
  }

  @override
  String ecrTotalCredit(String montant) {
    return 'Nyonso crédit: $montant';
  }

  @override
  String get ecrBalanced => 'Ekokani';

  @override
  String ecrGap(String ecart) {
    return 'Bokeseni: $ecart';
  }

  @override
  String get rcNone => 'Client moko te ezwami';

  @override
  String get rcOther => 'Ba clients mosusu';

  @override
  String get rcSearch => '🔎 Luka client';

  @override
  String get rcName => 'Nkombo ya client…';

  @override
  String get rcLoading => 'Ezali kozwa…';

  @override
  String get rcLoadingDebts => 'Ezali kozwa ba niongo…';

  @override
  String rcOwesTotal(String montant) {
    return 'Azali na niongo nyonso: $montant';
  }

  @override
  String get rcOwesNothing => 'Azali na niongo te';

  @override
  String get rcPurchasesPeriod => 'Bosombi (tango)';

  @override
  String get rcPaid => 'Efutami';

  @override
  String get rcPurchases => 'Bosombi na tango oyo';

  @override
  String get rcNoPurchase => 'Bosombi moko te na tango oyo.';

  @override
  String rcLeft(String montant) {
    return 'etikali $montant';
  }

  @override
  String get rcDebts => 'Ba niongo mpe ba bofuti (ba tango nyonso)';

  @override
  String get rcNoDebt => 'Niongo moko te ekomami.';

  @override
  String rcCreditOf(String montant) {
    return 'Crédit ya $montant';
  }

  @override
  String get rcSettled => 'efutami nyonso ✔';

  @override
  String get iaTakePhoto => 'Zwa foto';

  @override
  String get iaPickImage => 'Pona elilingi to capture';

  @override
  String iaCameraError(String erreur) {
    return 'Ekoki te kofungola caméra: $erreur';
  }

  @override
  String get iaReading =>
      '🤖 IA ezali kotanga mokanda…\nTableau monene ekoki kozwa tii miniti 2. Tika application efungwama.';

  @override
  String get iaTimeout =>
      'IA ezwi ntango mingi. Meka foto ya eteni ya tableau (milongo 20 tii 25), to connexion ya malamu.';

  @override
  String get iaCut =>
      'Internet ekatanaki na tango ya kotinda. Meka lisusu na réseau ya malamu.';

  @override
  String iaFailed(String detail) {
    return 'IA ekoki te kotanga mokanda. Makambo: $detail';
  }

  @override
  String get iaNothing =>
      'IA ezwi eloko moko te. Meka foto oyo emonani malamu, ya semba.';

  @override
  String get iaOtherCurrency => 'Ba ntalo na mbongo mosusu';

  @override
  String iaRateQ(String devise, String code) {
    return 'Ba ntalo ya mokanda oyo ezali na $devise.\n$code boni mpo na 1 \$? Ba ntalo ekobongwana na dollars.';
  }

  @override
  String get plImportPhoto => 'Kotisa foto';

  @override
  String plTargetShop(String boutique) {
    return 'Biloko ekobakisama na butiki:\n\n🏬 $boutique\n\nMpo na butiki mosusu, bongola liboso butiki na application.';
  }

  @override
  String get plContinue => 'Kokoba';

  @override
  String plImported(String n) {
    return 'Biloko $n ekotisami to ebongolami.';
  }

  @override
  String plImportError(String erreur) {
    return 'Libunga ya import: $erreur';
  }

  @override
  String get plImportFile => 'Kotisa fichier';

  @override
  String get impFees => 'Ba frais (fret, transport, douane…)';

  @override
  String get impReadByAi =>
      '🤖 IA etangi yango na facture: tala liboso ya kokotisa';

  @override
  String impInvoiceDate(String date) {
    return 'facture ya $date';
  }

  @override
  String arrFees(String montant) {
    return 'Ba frais (fret, transport…): $montant';
  }

  @override
  String arrProfitAfterFees(String montant) {
    return 'Litomba sima ya ba frais: $montant';
  }

  @override
  String arrInvoiceDate(String date) {
    return 'Facture ya $date';
  }

  @override
  String get astTitle => 'Tuna Nguli';

  @override
  String get astIntro =>
      'Mbote! Nayebi ba chiffres ya butiki na yo ya mikolo 30 eleki: ba ventes, stock, ba crédits, ba dépenses. Tuna ngai motuna.';

  @override
  String get astLoading => 'Nazali kotanga ba chiffres ya butiki…';

  @override
  String get astLoadError =>
      'Ekoki te kotanga ba chiffres. Tala internet mpe meka lisusu.';

  @override
  String get astPlaceholder => 'Motuna na yo…';

  @override
  String get astSuggest1 => 'Natekaki boni lobi?';

  @override
  String get astSuggest2 => 'Biloko nini nasengeli kosomba lisusu?';

  @override
  String get astSuggest3 => 'Moteki nani atekaka mingi?';

  @override
  String get astSuggest4 => 'Nani azali na niongo na ngai mingi?';

  @override
  String get astNoAnswer => 'Nazali na eyano te. Tuna na lolenge mosusu.';

  @override
  String get astTimeout =>
      'Eyano ezali koumela. Tala internet mpe meka lisusu.';

  @override
  String get astError =>
      'Nakokaki koyanola te (internet to service ezali te). Meka lisusu.';

  @override
  String get astDisclaimer =>
      'Biyano ya IA na mikolo 30 eleki: tala malamu ba chiffres ya ntina.';

  @override
  String get astMicTip => 'Tuna motuna na mongongo';

  @override
  String get astListening => '🎤 Nazali koyoka yo… simba ⏹ mpo na kotinda';

  @override
  String get astMicDenied =>
      'Pesa nzela na micro na ba paramètres ya telefone mpo na kosolola na Nguli.';

  @override
  String get astReadAloud => 'Tanga na mongongo';

  @override
  String get astVoiceOn => 'Tanga biyano na mongongo';

  @override
  String get astVoiceOff => 'Tanga lisusu biyano te';

  @override
  String get astBusy =>
      'IA ya Google ezali na bato ebele sikoyo. Meka lisusu nsima ya miniti moko.';

  @override
  String get astQuota =>
      'Mituna ya ofele ya IA ya Google esili mpo na sikoyo. Meka lisusu nsima (motango ebandaka lisusu mokolo na mokolo).';

  @override
  String get astHistory => 'Masolo oyo eleki';

  @override
  String get astHistoryEmpty => 'Lisolo moko te ebombami naino.';

  @override
  String get astNew => 'Lisolo ya sika';

  @override
  String get astDelete => 'Longola';

  @override
  String astNbQuestions(String n) {
    return 'mituna $n';
  }

  @override
  String repItemSold(String qte, String taux) {
    return '$qte etekami · litomba $taux %';
  }

  @override
  String get repTapItem => 'Finá eloko mpo na komona koteka nyonso';
}
