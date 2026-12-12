% Generated Code Do Not Modify

jclass('JcBasicViewData', 'JObject', [], [f_GENERICDIR = null, f_USERDIR = null, f_ADDRESSDIR = null, f_BILLINGADDRESSDIR = null, f_SHIPPINGADDRESSDIR = null, f_COMMERCEDIR = null, f_INVENTORYDIR = null, f_BASKETDIR = null, f_ITEMDIR = null, f_MONEYDIR = null, f_SHIPPINGDIR = null, f_ORDERDIR = null, f_ORDEREMAILDIR = null, f_ORDERHISTORYDIR = null, f_ORDERREVIEWDIR = null, f_PAYMENTDIR = null, f_GENERATIONDIR = null, f_PRODUCTSDIR = null, f_IGNOREXMLXSL = null, f_REVIEWORDERVIEWXSL = null, f_ORDERVIEWXSL = null, f_INVENTORYXSL = null, f_BASKETXSL = null, f_CHECKOUTBASKETXSL = null, f_MINIBASKETXSL = null, f_BILLINGADDRESSCHANGEFORMXSL = null, f_BILLINGADDRESSINPUTFORMXSL = null, f_BILLINGADDRESSVIEWXSL = null, f_SHIPPINGADDRESSCHANGEFORMXSL = null, f_SHIPPINGADDRESSINPUTFORMXSL = null, f_SHIPPINGADDRESSVIEWXSL = null, f_NEWTAXADDRESSXSL = null, f_EDITTAXADDRESSXSL = null, f_SHIPPINGMETHODSXSL = null, f_ORDERCUSTOMEREMAILVIEWXSL = null, f_ORDERMANAGEREMAILVIEWXSL = null, f_EDITCUSTOMERXSL = null, f_ORDERHISTORYXSL = null, f_PAYMENTVIEWXSL = null, f_SUMMARYXSL = null, f_PAYMENTGATEWAYOPTIONSXSL = null, f_MAKEPAYMENTVIEWXSL = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcBasicViewData', s, jclinit, [],
    [nop,
        set(sf('JcBasicViewData', 'instance'), new('JcBasicViewData', []))]).

    
jmethod('JcBasicViewData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicViewData', 'instance'))]).

    
jmethod('JcBasicViewData', s, jnew, [],
    [ret(alloc('JcBasicViewData', jinit_JcBasicViewData, [], false))]).

jmethod('JcBasicViewData', i, jinit_JcBasicViewData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_GENERICDIR), "generic/"),
        set(fld(this, f_USERDIR), cat(str(fld(this, f_GENERICDIR)), str("user/"))),
        set(fld(this, f_ADDRESSDIR), cat(str(fld(this, f_USERDIR)), str("address/"))),
        set(fld(this, f_BILLINGADDRESSDIR), cat(str(fld(this, f_ADDRESSDIR)), str("billing/"))),
        set(fld(this, f_SHIPPINGADDRESSDIR), cat(str(fld(this, f_ADDRESSDIR)), str("shipping/"))),
        set(fld(this, f_COMMERCEDIR), cat(str(fld(this, f_USERDIR)), str("commerce/"))),
        set(fld(this, f_INVENTORYDIR), cat(str(fld(this, f_COMMERCEDIR)), str("inventory/"))),
        set(fld(this, f_BASKETDIR), cat(str(fld(this, f_INVENTORYDIR)), str("basket/"))),
        set(fld(this, f_ITEMDIR), cat(str(fld(this, f_INVENTORYDIR)), str("item/"))),
        set(fld(this, f_MONEYDIR), cat(str(fld(this, f_COMMERCEDIR)), str("money/"))),
        set(fld(this, f_SHIPPINGDIR), cat(str(fld(this, f_COMMERCEDIR)), str("shipping/"))),
        set(fld(this, f_ORDERDIR), cat(str(fld(this, f_INVENTORYDIR)), str("order/"))),
        set(fld(this, f_ORDEREMAILDIR), cat(str(fld(this, f_ORDERDIR)), str("email/"))),
        set(fld(this, f_ORDERHISTORYDIR), cat(str(fld(this, f_ORDERDIR)), str("history/"))),
        set(fld(this, f_ORDERREVIEWDIR), cat(str(fld(this, f_ORDERDIR)), str("review/"))),
        set(fld(this, f_PAYMENTDIR), cat(str(fld(this, f_MONEYDIR)), str("payment/"))),
        set(fld(this, f_GENERATIONDIR), cat(str(fld(this, f_GENERICDIR)), str("generation/"))),
        set(fld(this, f_PRODUCTSDIR), cat(str(fld(this, f_GENERICDIR)), str("products/"))),
        set(fld(this, f_IGNOREXMLXSL), cat(str(fld(this, f_GENERICDIR)), str("ignoreXmlView.xsl"))),
        set(fld(this, f_REVIEWORDERVIEWXSL), cat(str(fld(this, f_ORDERREVIEWDIR)), str("reviewOrderView.xsl"))),
        set(fld(this, f_ORDERVIEWXSL), fld(this, f_REVIEWORDERVIEWXSL)),
        set(fld(this, f_INVENTORYXSL), cat(str(fld(this, f_INVENTORYDIR)), str("inventory.xsl"))),
        set(fld(this, f_BASKETXSL), cat(str(fld(this, f_BASKETDIR)), str("basket.xsl"))),
        set(fld(this, f_CHECKOUTBASKETXSL), cat(str(fld(this, f_BASKETDIR)), str("staticBasket.xsl"))),
        set(fld(this, f_MINIBASKETXSL), cat(str(fld(this, f_BASKETDIR)), str("miniBasket.xsl"))),
        set(fld(this, f_BILLINGADDRESSCHANGEFORMXSL), cat(str(fld(this, f_BILLINGADDRESSDIR)), str("billingAddressChangeForm.xsl"))),
        set(fld(this, f_BILLINGADDRESSINPUTFORMXSL), cat(str(fld(this, f_BILLINGADDRESSDIR)), str("billingAddressInputForm.xsl"))),
        set(fld(this, f_BILLINGADDRESSVIEWXSL), cat(str(fld(this, f_BILLINGADDRESSDIR)), str("billingAddressView.xsl"))),
        set(fld(this, f_SHIPPINGADDRESSCHANGEFORMXSL), cat(str(fld(this, f_SHIPPINGADDRESSDIR)), str("shippingAddressChangeForm.xsl"))),
        set(fld(this, f_SHIPPINGADDRESSINPUTFORMXSL), cat(str(fld(this, f_SHIPPINGADDRESSDIR)), str("shippingAddressInputForm.xsl"))),
        set(fld(this, f_SHIPPINGADDRESSVIEWXSL), cat(str(fld(this, f_SHIPPINGADDRESSDIR)), str("shippingAddressView.xsl"))),
        set(fld(this, f_NEWTAXADDRESSXSL), cat(str(fld(this, f_SHIPPINGADDRESSDIR)), str("newTaxAddressView.xsl"))),
        set(fld(this, f_EDITTAXADDRESSXSL), cat(str(fld(this, f_SHIPPINGADDRESSDIR)), str("editTaxAddressView.xsl"))),
        set(fld(this, f_SHIPPINGMETHODSXSL), cat(str(fld(this, f_SHIPPINGDIR)), str("shippingMethods.xsl"))),
        set(fld(this, f_ORDERCUSTOMEREMAILVIEWXSL), cat(str(fld(this, f_ORDEREMAILDIR)), str("orderCustomerEmailView.xsl"))),
        set(fld(this, f_ORDERMANAGEREMAILVIEWXSL), cat(str(fld(this, f_ORDEREMAILDIR)), str("orderManagerEmailView.xsl"))),
        set(fld(this, f_EDITCUSTOMERXSL), cat(str(fld(this, f_USERDIR)), str("editCustomerInputForm.xsl"))),
        set(fld(this, f_ORDERHISTORYXSL), cat(str(fld(this, f_ORDERHISTORYDIR)), str("orderHistory.xsl"))),
        set(fld(this, f_PAYMENTVIEWXSL), cat(str(fld(this, f_PAYMENTDIR)), str("paymentView.xsl"))),
        set(fld(this, f_SUMMARYXSL), cat(str(fld(this, f_ITEMDIR)), str("summary/summary.xsl"))),
        set(fld(this, f_PAYMENTGATEWAYOPTIONSXSL), cat(str(fld(this, f_PAYMENTDIR)), str("paymentGatewayOptions.xsl"))),
        set(fld(this, f_MAKEPAYMENTVIEWXSL), cat(str(cat(str(fld(this, f_PAYMENTDIR)), str("invoice/"))), str("makePayment.xsl")))]).

