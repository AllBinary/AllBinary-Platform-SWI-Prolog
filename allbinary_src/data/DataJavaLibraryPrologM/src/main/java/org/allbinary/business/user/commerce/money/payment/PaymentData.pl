% Generated Code Do Not Modify

jclass('JcPaymentData', 'JObject', [], [], ['MIN' = 0, 'MAX' = 0, 'ADDNEW' = null, 'VIEW' = null, 'SELECT' = null, 'CHANGE' = null, 'PAYMENT' = null, 'METHOD' = null, 'ID' = null, 'NUMBER' = null, 'NAME' = null, 'TYPE' = null, 'EXPIRATION' = null, 'TENDERTYPE' = null, 'TRANSACTIONTYPE' = null, 'ABA' = null, 'ACCOUNT' = null, 'ACCOUNTTYPE' = null, 'AUTHORIZATIONCODE' = null, 'CHECKNUMBER' = null, 'CHECKTYPE' = null, 'DRIVERSLICENSE' = null, 'MAGNETICINKCHECKREADER' = null], 'org.allbinary.business.user.commerce.money.payment', class).

jmethod('JcPaymentData', s, jclinit, [],
    [nop,
        set(sf('JcPaymentData', 'MIN'), 4),
        set(sf('JcPaymentData', 'MAX'), 19),
        set(sf('JcPaymentData', 'ADDNEW'), "Add New Payment"),
        set(sf('JcPaymentData', 'VIEW'), "View Payment"),
        set(sf('JcPaymentData', 'SELECT'), "Select Payment"),
        set(sf('JcPaymentData', 'CHANGE'), "Change Payment"),
        set(sf('JcPaymentData', 'PAYMENT'), "PAYMENT"),
        set(sf('JcPaymentData', 'METHOD'), "PAYMENT_METHOD"),
        set(sf('JcPaymentData', 'ID'), "PAYMENT_ID"),
        set(sf('JcPaymentData', 'NUMBER'), "PAYMENT_NUMBER"),
        set(sf('JcPaymentData', 'NAME'), "PAYMENT_NAME"),
        set(sf('JcPaymentData', 'TYPE'), "PAYMENT_TYPE"),
        set(sf('JcPaymentData', 'EXPIRATION'), "PAYMENT_EXPIRATION"),
        set(sf('JcPaymentData', 'TENDERTYPE'), "PAYMENT_TENDERTYPE"),
        set(sf('JcPaymentData', 'TRANSACTIONTYPE'), "PAYMENT_TRANSACTIONTYPE"),
        set(sf('JcPaymentData', 'ABA'), "PAYMENT_ABA"),
        set(sf('JcPaymentData', 'ACCOUNT'), "PAYMENT_ACCOUNT"),
        set(sf('JcPaymentData', 'ACCOUNTTYPE'), "PAYMENT_ACCOUNTTYPE"),
        set(sf('JcPaymentData', 'AUTHORIZATIONCODE'), "PAYMENT_AUTHORIZATIONCODE"),
        set(sf('JcPaymentData', 'CHECKNUMBER'), "PAYMENT_CHECKNUMBER"),
        set(sf('JcPaymentData', 'CHECKTYPE'), "PAYMENT_CHECKTYPE"),
        set(sf('JcPaymentData', 'DRIVERSLICENSE'), "PAYMENT_DRIVERSLICENSE"),
        set(sf('JcPaymentData', 'MAGNETICINKCHECKREADER'), "PAYMENT_MAGNETICINKCHECKREADER")]).

jmethod('JcPaymentData', s, jnew, [],
    [ret(alloc('JcPaymentData', jinit_JcPaymentData, [], false))]).

jmethod('JcPaymentData', i, jinit_JcPaymentData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

