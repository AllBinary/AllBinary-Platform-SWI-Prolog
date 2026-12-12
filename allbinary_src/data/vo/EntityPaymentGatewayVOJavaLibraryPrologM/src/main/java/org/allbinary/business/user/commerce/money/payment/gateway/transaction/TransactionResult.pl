% Generated Code Do Not Modify

jclass('JcTransactionResult', 'JObject', ['JcTransactionResultInterface'], [f_logUtil = null, f_commonStrings = null, f_keyValuePairs = null, f_result = null], [], 'org.allbinary.business.user.commerce.money.payment.gateway.transaction', class).

jmethod('JcTransactionResult', s, jclinit, [],
    [nop]).

    
jmethod('JcTransactionResult', s, jnew, [l_result],
    [ret(alloc('JcTransactionResult', jinit_JcTransactionResult, [l_result], false))]).

jmethod('JcTransactionResult', i, jinit_JcTransactionResult, [l_result],
    [ret(overload(this, [jinit_JcTransactionResult__1, jinit_JcTransactionResult__2], [['T'], ['L:JcHashMap']], [l_result]))]).

jmethod('JcTransactionResult', i, jinit_JcTransactionResult__1, [l_result],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        try([
            set(fld(this, f_result), l_result),
            local(l_tokenizer, new('JcTokenizer', [fld(scall('JcCommonSeps', jm_getInstance, []), f_AMPERSAND)])),
            local(l_tokens, send(l_tokenizer, jm_getTokensFromString, [l_result, new('JcBasicArrayListD', [])])),
            local(l_tokenizer2, new('JcTokenizer', [fld(scall('JcCommonSeps', jm_getInstance, []), f_EQUALS)])),
            local(l_hashtable, send(l_tokenizer2, jm_getTokens, [l_tokens])),
            do(send(fld(this, f_keyValuePairs), jm_putAll, [l_hashtable]))], [c(['JcException'], l_e, [
            local(l_exceptionMessage, "TransactionResult Constructor Failed"),
            do(send(fld(this, f_logUtil), jm_putF, [l_exceptionMessage, this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))])], none)]).

    
jmethod('JcTransactionResult', i, jinit_JcTransactionResult__2, [l_keyValuePairs],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(l_keyValuePairs, l_keyValuePairs),
        set(fld(this, f_result), "Needs to have the hashmap converted to string for other constructor")]).

    
jmethod('JcTransactionResult', i, jm_toString, [],
    [nop,
        ret(fld(this, f_result))]).

    
jmethod('JcTransactionResult', i, jm_toHashMap, [],
    [nop,
        ret(fld(this, f_keyValuePairs))]).

    
jmethod('JcTransactionResult', i, jm_getAllPossibleKeys, [],
    [nop,
        local(l_paymentTransactionKeysFactory, scall('JcPaymentTransactionKeysFactory', jm_getInstance, [])),
        local(l_verisignResponseKeys, new('JcBasicArrayListD', [])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_RESULT), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_PNREF), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_RESPMSG), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_AUTHCODE), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_AVSADDR), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_AVSZIP), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_ORIGRESULT), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_STATUS), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_FRAUDCODE), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_FRAUDMSG), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_ERRCODE), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_SCORE), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_REASON1), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_REASON2), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_REASON3), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION1), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION2), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION3), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION4), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION5), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION6), jm_toString, [])])),
        do(send(l_verisignResponseKeys, jm_add, [send(fld(l_paymentTransactionKeysFactory, f_EXCEPTION7), jm_toString, [])])),
        ret(l_verisignResponseKeys)]).

    
jmethod('JcTransactionResult', i, jm_getValues, [],
    [nop,
        local(l_keyVector, send(this, jm_getAllPossibleKeys, [])),
        local(l_valueVector, new('JcBasicArrayListD', [])),
        local(l_size, send(l_keyVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_key, send(l_keyVector, jm_get, [l_i])),
            if(send(fld(this, f_keyValuePairs), jm_containsKey, [l_key]), [
                do(send(l_valueVector, jm_add, [send(fld(this, f_keyValuePairs), jm_get, [l_key])]))], [
                local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
                do(send(l_valueVector, jm_add, [fld(l_stringUtil, f_EMPTY_STRING)]))])]),
        ret(l_valueVector)]).

    
jmethod('JcTransactionResult', i, jm_getPnRef, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_PNREF), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getRespMsg, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_RESPMSG), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getResult, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_RESULT), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getScore, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_SCORE), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getStatus, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_STATUS), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getFraudCode, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_FRAUDCODE), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getFraudMsg, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_FRAUDMSG), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getOrigResult, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_ORIGRESULT), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getAvsAddr, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_AVSADDR), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getAvsZip, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_AVSZIP), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getErrCode, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_ERRCODE), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getException1, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_EXCEPTION1), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getException2, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_EXCEPTION2), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getException3, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_EXCEPTION3), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getException4, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_EXCEPTION4), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getException5, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_EXCEPTION5), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getException6, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_EXCEPTION6), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getException7, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_EXCEPTION7), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getReason1, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_REASON1), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getReason2, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_REASON2), jm_toString, [])]))]).

    
jmethod('JcTransactionResult', i, jm_getReason3, [],
    [nop,
        ret(send(fld(this, f_keyValuePairs), jm_get, [send(fld(scall('JcPaymentTransactionKeysFactory', jm_getInstance, []), f_REASON3), jm_toString, [])]))]).

