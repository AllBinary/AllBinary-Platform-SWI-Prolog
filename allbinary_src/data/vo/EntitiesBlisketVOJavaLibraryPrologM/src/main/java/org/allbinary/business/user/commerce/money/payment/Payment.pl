% Generated Code Do Not Modify

jclass('JcPayment', 'JObject', ['JcPaymentInterface', 'JcDomNodeInterface'], [f_name = null, f_expiration = null, f_encryption = null, f_number = null, f_id = null, f_type = null, f_tenderType = null, f_transactionType = null, f_aba = null, f_account = null, f_accountType = null, f_authorizationCode = null, f_checkNumber = null, f_checkType = null, f_driversLicense = null, f_magneticInkCheckReader = null, f_isDefault = false], [], 'org.allbinary.business.user.commerce.money.payment', class).

jmethod('JcPayment', s, jclinit, [],
    [nop]).

    
jmethod('JcPayment', s, jnew, [l_payment],
    [ret(alloc('JcPayment', jinit_JcPayment, [l_payment], false))]).

jmethod('JcPayment', i, jinit_JcPayment, [l_payment],
    [ret(overload(this, [jinit_JcPayment__1, jinit_JcPayment__2], [['L:JcHashMap'], ['L:JcServletRequest']], [l_payment]))]).

jmethod('JcPayment', i, jinit_JcPayment__1, [l_payment],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_isDefault), false),
        set(fld(this, f_name), send(l_payment, jm_get, [sf('JcPaymentData', 'NAME')])),
        set(fld(this, f_type), send(l_payment, jm_get, [sf('JcPaymentData', 'TYPE')])),
        set(fld(this, f_expiration), send(l_payment, jm_get, [sf('JcPaymentData', 'EXPIRATION')])),
        set(fld(this, f_encryption), send(l_payment, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_ENCRYPTION)])),
        set(fld(this, f_number), send(new('JcSuperCrypt', [send(fld(this, f_encryption), jm_intValue, [])]), jm_decrypt, [send(l_payment, jm_get, [sf('JcPaymentData', 'NUMBER')])])),
        set(fld(this, f_id), send(l_payment, jm_get, [sf('JcPaymentData', 'ID')])),
        local(l_def, send(l_payment, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT)])),
        if(and(ne(l_def, null), eq(send(l_def, jm_compareTo, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT)]), 0)), [
            set(fld(this, f_isDefault), true)], [
            set(fld(this, f_isDefault), false)]),
        set(fld(this, f_tenderType), send(l_payment, jm_get, [sf('JcPaymentData', 'TENDERTYPE')])),
        set(fld(this, f_transactionType), send(l_payment, jm_get, [sf('JcPaymentData', 'TRANSACTIONTYPE')])),
        set(fld(this, f_aba), send(l_payment, jm_get, [sf('JcPaymentData', 'ABA')])),
        set(fld(this, f_account), send(l_payment, jm_get, [sf('JcPaymentData', 'ACCOUNT')])),
        set(fld(this, f_accountType), send(l_payment, jm_get, [sf('JcPaymentData', 'ACCOUNTTYPE')])),
        set(fld(this, f_authorizationCode), send(l_payment, jm_get, [sf('JcPaymentData', 'AUTHORIZATIONCODE')])),
        set(fld(this, f_checkNumber), send(l_payment, jm_get, [sf('JcPaymentData', 'CHECKNUMBER')])),
        set(fld(this, f_checkType), send(l_payment, jm_get, [sf('JcPaymentData', 'CHECKTYPE')])),
        set(fld(this, f_driversLicense), send(l_payment, jm_get, [sf('JcPaymentData', 'DRIVERSLICENSE')])),
        set(fld(this, f_magneticInkCheckReader), send(l_payment, jm_get, [sf('JcPaymentData', 'MAGNETICINKCHECKREADER')]))]).

    
jmethod('JcPayment', i, jinit_JcPayment__2, [l_request],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_isDefault), false),
        set(fld(this, f_name), send(l_request, jm_getParameter, [sf('JcPaymentData', 'NAME')])),
        set(fld(this, f_type), send(l_request, jm_getParameter, [sf('JcPaymentData', 'TYPE')])),
        set(fld(this, f_expiration), send(l_request, jm_getParameter, [sf('JcPaymentData', 'EXPIRATION')])),
        set(fld(this, f_number), send(l_request, jm_getParameter, [sf('JcPaymentData', 'NUMBER')])),
        set(fld(this, f_tenderType), send(l_request, jm_getParameter, [sf('JcPaymentData', 'TENDERTYPE')])),
        set(fld(this, f_transactionType), send(l_request, jm_getParameter, [sf('JcPaymentData', 'TRANSACTIONTYPE')])),
        set(fld(this, f_aba), send(l_request, jm_getParameter, [sf('JcPaymentData', 'ABA')])),
        set(fld(this, f_account), send(l_request, jm_getParameter, [sf('JcPaymentData', 'ACCOUNT')])),
        set(fld(this, f_accountType), send(l_request, jm_getParameter, [sf('JcPaymentData', 'ACCOUNTTYPE')])),
        set(fld(this, f_authorizationCode), send(l_request, jm_getParameter, [sf('JcPaymentData', 'AUTHORIZATIONCODE')])),
        set(fld(this, f_checkNumber), send(l_request, jm_getParameter, [sf('JcPaymentData', 'CHECKNUMBER')])),
        set(fld(this, f_checkType), send(l_request, jm_getParameter, [sf('JcPaymentData', 'CHECKTYPE')])),
        set(fld(this, f_driversLicense), send(l_request, jm_getParameter, [sf('JcPaymentData', 'DRIVERSLICENSE')])),
        set(fld(this, f_magneticInkCheckReader), send(l_request, jm_getParameter, [sf('JcPaymentData', 'MAGNETICINKCHECKREADER')]))]).

    
jmethod('JcPayment', s, jnew, [],
    [ret(alloc('JcPayment', jinit_JcPayment, [], false))]).

jmethod('JcPayment', i, jinit_JcPayment, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_isDefault), false)]).

    
jmethod('JcPayment', i, jm_isValid, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_aFalse, false),
        if(or(eq(fld(this, f_name), null), eq(send(fld(this, f_name), jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
            ret(l_aFalse)], []),
        if(or(eq(fld(this, f_type), null), eq(send(fld(this, f_type), jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
            ret(l_aFalse)], []),
        if(or(eq(fld(this, f_expiration), null), eq(send(fld(this, f_expiration), jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
            ret(l_aFalse)], []),
        if(or(eq(fld(this, f_number), null), eq(send(fld(this, f_number), jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
            ret(l_aFalse)], []),
        if(cmp(gt, send(fld(this, f_number), jm_length, []), sf('JcCreditCardType', 'MAXLEN')), [
            ret(l_aFalse)], []),
        ret(true)]).

    
jmethod('JcPayment', i, jm_setTenderType, [l_value],
    [nop,
        set(fld(this, f_tenderType), l_value)]).

    
jmethod('JcPayment', i, jm_setTransactionType, [l_value],
    [nop,
        set(fld(this, f_transactionType), l_value)]).

    
jmethod('JcPayment', i, jm_setAuthorizationCode, [l_value],
    [nop,
        set(fld(this, f_authorizationCode), l_value)]).

    
jmethod('JcPayment', i, jm_setCheckType, [l_value],
    [nop,
        set(fld(this, f_checkType), l_value)]).

    
jmethod('JcPayment', i, jm_setCheckNumber, [l_value],
    [nop,
        set(fld(this, f_checkNumber), l_value)]).

    
jmethod('JcPayment', i, jm_setDriversLicense, [l_value],
    [nop,
        set(fld(this, f_driversLicense), l_value)]).

    
jmethod('JcPayment', i, jm_setMagneticInkCheckReader, [l_value],
    [nop,
        set(fld(this, f_magneticInkCheckReader), l_value)]).

    
jmethod('JcPayment', i, jm_setAba, [l_value],
    [nop,
        set(fld(this, f_aba), l_value)]).

    
jmethod('JcPayment', i, jm_setAccountType, [l_value],
    [nop,
        set(fld(this, f_accountType), l_value)]).

    
jmethod('JcPayment', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value)]).

    
jmethod('JcPayment', i, jm_setType, [l_value],
    [nop,
        set(fld(this, f_type), l_value)]).

    
jmethod('JcPayment', i, jm_setExpiration, [l_value],
    [nop,
        set(fld(this, f_expiration), l_value)]).

    
jmethod('JcPayment', i, jm_setNumber, [l_value],
    [nop,
        set(fld(this, f_number), l_value)]).

    
jmethod('JcPayment', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcPayment', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcPayment', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcPayment', i, jm_getExpiration, [],
    [nop,
        ret(fld(this, f_expiration))]).

    
jmethod('JcPayment', i, jm_getEncryption, [],
    [nop,
        ret(fld(this, f_encryption))]).

    
jmethod('JcPayment', i, jm_getNumber, [],
    [nop,
        ret(fld(this, f_number))]).

    
jmethod('JcPayment', i, jm_getTenderType, [],
    [nop,
        ret(fld(this, f_tenderType))]).

    
jmethod('JcPayment', i, jm_getTransactionType, [],
    [nop,
        ret(fld(this, f_transactionType))]).

    
jmethod('JcPayment', i, jm_getAba, [],
    [nop,
        ret(fld(this, f_aba))]).

    
jmethod('JcPayment', i, jm_getAccount, [],
    [nop,
        ret(fld(this, f_account))]).

    
jmethod('JcPayment', i, jm_getAccountType, [],
    [nop,
        ret(fld(this, f_accountType))]).

    
jmethod('JcPayment', i, jm_getAuthorizationCode, [],
    [nop,
        ret(fld(this, f_authorizationCode))]).

    
jmethod('JcPayment', i, jm_getCheckNumber, [],
    [nop,
        ret(fld(this, f_checkNumber))]).

    
jmethod('JcPayment', i, jm_getCheckType, [],
    [nop,
        ret(fld(this, f_checkType))]).

    
jmethod('JcPayment', i, jm_getDriversLicense, [],
    [nop,
        ret(fld(this, f_driversLicense))]).

    
jmethod('JcPayment', i, jm_getMagneticInkCheckReader, [],
    [nop,
        ret(fld(this, f_magneticInkCheckReader))]).

    
jmethod('JcPayment', i, jm_getLastFour, [],
    [nop,
        if(and(cmp(gt, send(fld(this, f_number), jm_length, []), sf('JcPaymentData', 'MIN')), cmp(le, send(fld(this, f_number), jm_length, []), sf('JcPaymentData', 'MAX'))), [
            ret(send(fld(this, f_number), jm_substring, [bin(i, sub, send(fld(this, f_number), jm_length, []), 4)]))], [
            ret("Invalid #")])]).

    
jmethod('JcPayment', i, jm_isDefault, [],
    [nop,
        ret(fld(this, f_isDefault))]).

    
jmethod('JcPayment', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'NAME'), fld(this, f_name)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'TYPE'), fld(this, f_type)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'EXPIRATION'), fld(this, f_expiration)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'NUMBER'), send(this, jm_getLastFour, [])])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'TENDERTYPE'), fld(this, f_tenderType)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'TRANSACTIONTYPE'), fld(this, f_transactionType)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'ABA'), fld(this, f_aba)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'ACCOUNT'), fld(this, f_account)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'ACCOUNTTYPE'), fld(this, f_accountType)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'AUTHORIZATIONCODE'), fld(this, f_authorizationCode)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'CHECKNUMBER'), fld(this, f_checkNumber)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'DRIVERSLICENSE'), fld(this, f_driversLicense)])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'MAGNETICINKCHECKREADER'), fld(this, f_magneticInkCheckReader)])),
        if(fld(this, f_isDefault), [
            do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT), fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT)]))], [
            do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]),
        ret(l_hashMap)]).

    
jmethod('JcPayment', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(this, jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcPaymentData', 'PAYMENT'), l_hashMap])),
        ret(l_node)]).

    
jmethod('JcPayment', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcPayment', i, jm_view, [],
    [nop,
        ret(null)]).

    
jmethod('JcPayment', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcPayment', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcPayment', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

