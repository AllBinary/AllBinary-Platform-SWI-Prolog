% Generated Code Do Not Modify

jclass('JcPaymentTypeUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_PAYMENTGATEWAYFILEPATHSTRING = null, f_SHIPPINGMETHODSFILENAME = null, f_defaultName = null, f_paymentTypeVector = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcPaymentTypeUtil', s, jclinit, [],
    [nop,
        set(sf('JcPaymentTypeUtil', 'instance'), new('JcPaymentTypeUtil', [])),
        do(scall('JcPaymentTypeUtil', jclinitBlock1, []))]).

    
jmethod('JcPaymentTypeUtil', s, jclinitBlock1, [],
    [nop]).

    
jmethod('JcPaymentTypeUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPaymentTypeUtil', 'instance'))]).

    
jmethod('JcPaymentTypeUtil', s, jnew, [],
    [ret(alloc('JcPaymentTypeUtil', jinit_JcPaymentTypeUtil, [], false))]).

jmethod('JcPaymentTypeUtil', i, jinit_JcPaymentTypeUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_SHIPPINGMETHODSFILENAME), "paymentGatewayTypes.xml"),
        set(fld(this, f_defaultName), null),
        set(fld(this, f_paymentTypeVector), new('JcBasicArrayListD', [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_sep, fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, ["generic"])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, ["user"])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, ["commerce"])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, ["money"])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, ["payment"])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, ["gateway"])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        set(fld(this, f_PAYMENTGATEWAYFILEPATHSTRING), send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcPaymentTypeUtil', i, jm_add, [l_paymentType],
    [nop,
        do(send(fld(this, f_paymentTypeVector), jm_add, [l_paymentType]))]).

    
jmethod('JcPaymentTypeUtil', i, jm_get, [l_paymentTypeString],
    [nop,
        local(l_size, send(fld(this, f_paymentTypeVector), jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_paymentType, send(fld(this, f_paymentTypeVector), jm_get, [l_i])),
            if(eq(send(send(send(l_paymentType, jm_getBasicPaymentType, []), jm_getName, []), jm_compareTo, [l_paymentTypeString]), 0), [
                ret(l_paymentType)], [])]),
        throw(new('JcException', [cat(str("Unknown PaymentType: "), str(l_paymentTypeString))]))]).

    
jmethod('JcPaymentTypeUtil', i, jm_initDefault, [l_storeName],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENT)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("initDefault Payment: "), str(fld(this, f_defaultName))), this, "initDefault"]))], []),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_defaultName)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
            do(send(l_stringBuffer, jm_append, [l_storeName])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_PAYMENTGATEWAYFILEPATHSTRING)])),
            local(l_abPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(this, f_SHIPPINGMETHODSFILENAME)])),
            local(l_data, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [l_abPath])),
            local(l_document, scall('JcDomDocumentHelper', jm_create, [l_data])),
            local(l_nodeList, send(l_document, jm_getElementsByTagName, [sf('JcPaymentGatewaysData', 'NAME')])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_node, send(l_nodeList, jm_item, [l_index])),
                local(l_defaultPaymentGatewayNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT), send(l_node, jm_getChildNodes, [])])),
                local(l_defaultPaymentGatewayNodeValue, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_defaultPaymentGatewayNode])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENT)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("DefaultPaymentGatewayNodeValue: "), str(l_defaultPaymentGatewayNodeValue)), this, "initDefault"]))], []),
                if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_defaultPaymentGatewayNodeValue])), [
                    set(fld(this, f_defaultName), l_defaultPaymentGatewayNodeValue)], [])])], [])]).

    
jmethod('JcPaymentTypeUtil', i, jm_getDefault, [l_storeName],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENT)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getDefault"]))], []),
        do(send(this, jm_initDefault, [l_storeName])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_defaultName)])), [
            ret(send(this, jm_get, [fld(this, f_defaultName)]))], []),
        throw(new('JcException', [cat(str("No Default: "), str(fld(this, f_defaultName)))]))]).

    
jmethod('JcPaymentTypeUtil', i, jm_isContain, [l_paymentType],
    [nop,
        ret(send(fld(this, f_paymentTypeVector), jm_contains, [l_paymentType]))]).

    
jmethod('JcPaymentTypeUtil', i, jm_difference, [l_a_PaymentTypeVector],
    [nop,
        local(l_diff, new('JcBasicArrayListD', [])),
        local(l_size, send(fld(this, f_paymentTypeVector), jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_paymentType, send(fld(this, f_paymentTypeVector), jm_get, [l_i])),
            if(not(send(l_a_PaymentTypeVector, jm_contains, [l_paymentType])), [
                do(send(l_diff, jm_add, [l_paymentType]))], [])]),
        ret(l_diff)]).

