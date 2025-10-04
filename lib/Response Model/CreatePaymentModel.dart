
class CreatePaymentModel {
  int? status;
  bool? success;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  CreatePaymentModel({this.status, this.success, this.statusText, this.message, this.data, this.exeTime});

  CreatePaymentModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    success = json["success"];
    statusText = json["statusText"];
    message = json["message"];
    data = json["data"] == null ? null : Data.fromJson(json["data"]);
    exeTime = json["exeTime"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["status"] = status;
    data["success"] = success;
    data["statusText"] = statusText;
    data["message"] = message;
    data["data"] = data.toJson();
      data["exeTime"] = exeTime;
    return data;
  }
}

class Data {
  String? id;
  String? object;
  dynamic afterExpiration;
  dynamic allowPromotionCodes;
  var amountSubtotal;
  var amountTotal;
  AutomaticTax? automaticTax;
  dynamic billingAddressCollection;
  dynamic cancelUrl;
  dynamic clientReferenceId;
  dynamic clientSecret;
  dynamic consent;
  dynamic consentCollection;
  var created;
  String? currency;
  dynamic currencyConversion;
  List<dynamic>? customFields;
  CustomText? customText;
  dynamic customer;
  String? customerCreation;
  dynamic customerDetails;
  dynamic customerEmail;
  var expiresAt;
  dynamic invoice;
  InvoiceCreation? invoiceCreation;
  bool? livemode;
  dynamic locale;
  Metadata1? metadata;
  String? mode;
  dynamic paymentIntent;
  dynamic paymentLink;
  String? paymentMethodCollection;
  dynamic paymentMethodConfigurationDetails;
  PaymentMethodOptions? paymentMethodOptions;
  List<String>? paymentMethodTypes;
  String? paymentStatus;
  PhoneNumberCollection? phoneNumberCollection;
  dynamic recoveredFrom;
  dynamic setupIntent;
  dynamic shippingAddressCollection;
  dynamic shippingCost;
  dynamic shippingDetails;
  List<dynamic>? shippingOptions;
  String? status;
  dynamic submitType;
  dynamic subscription;
  String? successUrl;
  TotalDetails? totalDetails;
  String? uiMode;
  String? url;

  Data({this.id, this.object, this.afterExpiration, this.allowPromotionCodes, this.amountSubtotal, this.amountTotal, this.automaticTax, this.billingAddressCollection, this.cancelUrl, this.clientReferenceId, this.clientSecret, this.consent, this.consentCollection, this.created, this.currency, this.currencyConversion, this.customFields, this.customText, this.customer, this.customerCreation, this.customerDetails, this.customerEmail, this.expiresAt, this.invoice, this.invoiceCreation, this.livemode, this.locale, this.metadata, this.mode, this.paymentIntent, this.paymentLink, this.paymentMethodCollection, this.paymentMethodConfigurationDetails, this.paymentMethodOptions, this.paymentMethodTypes, this.paymentStatus, this.phoneNumberCollection, this.recoveredFrom, this.setupIntent, this.shippingAddressCollection, this.shippingCost, this.shippingDetails, this.shippingOptions, this.status, this.submitType, this.subscription, this.successUrl, this.totalDetails, this.uiMode, this.url});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    object = json["object"];
    afterExpiration = json["after_expiration"];
    allowPromotionCodes = json["allow_promotion_codes"];
    amountSubtotal = json["amount_subtotal"];
    amountTotal = json["amount_total"];
    automaticTax = json["automatic_tax"] == null ? null : AutomaticTax.fromJson(json["automatic_tax"]);
    billingAddressCollection = json["billing_address_collection"];
    cancelUrl = json["cancel_url"];
    clientReferenceId = json["client_reference_id"];
    clientSecret = json["client_secret"];
    consent = json["consent"];
    consentCollection = json["consent_collection"];
    created = json["created"];
    currency = json["currency"];
    currencyConversion = json["currency_conversion"];
    customFields = json["custom_fields"] ?? [];
    customText = json["custom_text"] == null ? null : CustomText.fromJson(json["custom_text"]);
    customer = json["customer"];
    customerCreation = json["customer_creation"];
    customerDetails = json["customer_details"];
    customerEmail = json["customer_email"];
    expiresAt = json["expires_at"];
    invoice = json["invoice"];
    invoiceCreation = json["invoice_creation"] == null ? null : InvoiceCreation.fromJson(json["invoice_creation"]);
    livemode = json["livemode"];
    locale = json["locale"];
    metadata = json["metadata"] == null ? null : Metadata1.fromJson(json["metadata"]);
    mode = json["mode"];
    paymentIntent = json["payment_intent"];
    paymentLink = json["payment_link"];
    paymentMethodCollection = json["payment_method_collection"];
    paymentMethodConfigurationDetails = json["payment_method_configuration_details"];
    paymentMethodOptions = json["payment_method_options"] == null ? null : PaymentMethodOptions.fromJson(json["payment_method_options"]);
    paymentMethodTypes = json["payment_method_types"] == null ? null : List<String>.from(json["payment_method_types"]);
    paymentStatus = json["payment_status"];
    phoneNumberCollection = json["phone_number_collection"] == null ? null : PhoneNumberCollection.fromJson(json["phone_number_collection"]);
    recoveredFrom = json["recovered_from"];
    setupIntent = json["setup_intent"];
    shippingAddressCollection = json["shipping_address_collection"];
    shippingCost = json["shipping_cost"];
    shippingDetails = json["shipping_details"];
    shippingOptions = json["shipping_options"] ?? [];
    status = json["status"];
    submitType = json["submit_type"];
    subscription = json["subscription"];
    successUrl = json["success_url"];
    totalDetails = json["total_details"] == null ? null : TotalDetails.fromJson(json["total_details"]);
    uiMode = json["ui_mode"];
    url = json["url"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["object"] = object;
    data["after_expiration"] = afterExpiration;
    data["allow_promotion_codes"] = allowPromotionCodes;
    data["amount_subtotal"] = amountSubtotal;
    data["amount_total"] = amountTotal;
    if(automaticTax != null) {
      data["automatic_tax"] = automaticTax?.toJson();
    }
    data["billing_address_collection"] = billingAddressCollection;
    data["cancel_url"] = cancelUrl;
    data["client_reference_id"] = clientReferenceId;
    data["client_secret"] = clientSecret;
    data["consent"] = consent;
    data["consent_collection"] = consentCollection;
    data["created"] = created;
    data["currency"] = currency;
    data["currency_conversion"] = currencyConversion;
    if(customFields != null) {
      data["custom_fields"] = customFields;
    }
    if(customText != null) {
      data["custom_text"] = customText?.toJson();
    }
    data["customer"] = customer;
    data["customer_creation"] = customerCreation;
    data["customer_details"] = customerDetails;
    data["customer_email"] = customerEmail;
    data["expires_at"] = expiresAt;
    data["invoice"] = invoice;
    if(invoiceCreation != null) {
      data["invoice_creation"] = invoiceCreation?.toJson();
    }
    data["livemode"] = livemode;
    data["locale"] = locale;
    if(metadata != null) {
      data["metadata"] = metadata?.toJson();
    }
    data["mode"] = mode;
    data["payment_intent"] = paymentIntent;
    data["payment_link"] = paymentLink;
    data["payment_method_collection"] = paymentMethodCollection;
    data["payment_method_configuration_details"] = paymentMethodConfigurationDetails;
    if(paymentMethodOptions != null) {
      data["payment_method_options"] = paymentMethodOptions?.toJson();
    }
    if(paymentMethodTypes != null) {
      data["payment_method_types"] = paymentMethodTypes;
    }
    data["payment_status"] = paymentStatus;
    if(phoneNumberCollection != null) {
      data["phone_number_collection"] = phoneNumberCollection?.toJson();
    }
    data["recovered_from"] = recoveredFrom;
    data["setup_intent"] = setupIntent;
    data["shipping_address_collection"] = shippingAddressCollection;
    data["shipping_cost"] = shippingCost;
    data["shipping_details"] = shippingDetails;
    if(shippingOptions != null) {
      data["shipping_options"] = shippingOptions;
    }
    data["status"] = status;
    data["submit_type"] = submitType;
    data["subscription"] = subscription;
    data["success_url"] = successUrl;
    if(totalDetails != null) {
      data["total_details"] = totalDetails?.toJson();
    }
    data["ui_mode"] = uiMode;
    data["url"] = url;
    return data;
  }
}

class TotalDetails {
  var amountDiscount;
  var amountShipping;
  var amountTax;

  TotalDetails({this.amountDiscount, this.amountShipping, this.amountTax});

  TotalDetails.fromJson(Map<String, dynamic> json) {
    amountDiscount = json["amount_discount"];
    amountShipping = json["amount_shipping"];
    amountTax = json["amount_tax"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["amount_discount"] = amountDiscount;
    data["amount_shipping"] = amountShipping;
    data["amount_tax"] = amountTax;
    return data;
  }
}

class PhoneNumberCollection {
  bool? enabled;

  PhoneNumberCollection({this.enabled});

  PhoneNumberCollection.fromJson(Map<String, dynamic> json) {
    enabled = json["enabled"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["enabled"] = enabled;
    return data;
  }
}

class PaymentMethodOptions {
  PaymentMethodOptions();

  PaymentMethodOptions.fromJson(Map<String, dynamic> json);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    return data;
  }
}

class Metadata1 {
  Metadata1();

  Metadata1.fromJson(Map<String, dynamic> json);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    return data;
  }
}

class InvoiceCreation {
  bool? enabled;
  InvoiceData? invoiceData;

  InvoiceCreation({this.enabled, this.invoiceData});

  InvoiceCreation.fromJson(Map<String, dynamic> json) {
    enabled = json["enabled"];
    invoiceData = json["invoice_data"] == null ? null : InvoiceData.fromJson(json["invoice_data"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["enabled"] = enabled;
    if(invoiceData != null) {
      data["invoice_data"] = invoiceData?.toJson();
    }
    return data;
  }
}

class InvoiceData {
  dynamic accountTaxIds;
  dynamic customFields;
  dynamic description;
  dynamic footer;
  Metadata? metadata;
  dynamic renderingOptions;

  InvoiceData({this.accountTaxIds, this.customFields, this.description, this.footer, this.metadata, this.renderingOptions});

  InvoiceData.fromJson(Map<String, dynamic> json) {
    accountTaxIds = json["account_tax_ids"];
    customFields = json["custom_fields"];
    description = json["description"];
    footer = json["footer"];
    metadata = json["metadata"] == null ? null : Metadata.fromJson(json["metadata"]);
    renderingOptions = json["rendering_options"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["account_tax_ids"] = accountTaxIds;
    data["custom_fields"] = customFields;
    data["description"] = description;
    data["footer"] = footer;
    if(metadata != null) {
      data["metadata"] = metadata?.toJson();
    }
    data["rendering_options"] = renderingOptions;
    return data;
  }
}

class Metadata {
  Metadata();

  Metadata.fromJson(Map<String, dynamic> json);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    return data;
  }
}

class CustomText {
  dynamic afterSubmit;
  dynamic shippingAddress;
  dynamic submit;
  dynamic termsOfServiceAcceptance;

  CustomText({this.afterSubmit, this.shippingAddress, this.submit, this.termsOfServiceAcceptance});

  CustomText.fromJson(Map<String, dynamic> json) {
    afterSubmit = json["after_submit"];
    shippingAddress = json["shipping_address"];
    submit = json["submit"];
    termsOfServiceAcceptance = json["terms_of_service_acceptance"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["after_submit"] = afterSubmit;
    data["shipping_address"] = shippingAddress;
    data["submit"] = submit;
    data["terms_of_service_acceptance"] = termsOfServiceAcceptance;
    return data;
  }
}

class AutomaticTax {
  bool? enabled;
  dynamic status;

  AutomaticTax({this.enabled, this.status});

  AutomaticTax.fromJson(Map<String, dynamic> json) {
    enabled = json["enabled"];
    status = json["status"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["enabled"] = enabled;
    data["status"] = status;
    return data;
  }
}