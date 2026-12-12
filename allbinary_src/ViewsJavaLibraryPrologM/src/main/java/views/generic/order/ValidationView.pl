% Generated Code Do Not Modify

jclass('JcValidationView', 'JcOrderView', ['JcValidationComponentInterface'], [f_logUtil_ValidationView = null], [], 'views.generic.order', class).

jmethod('JcValidationView', s, jclinit, [],
    [nop,
        do(scall('JcOrderView', jclinit, []))]).

    
jmethod('JcValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcValidationView', jinit_JcValidationView, [l_transformInfoInterface], false))]).

jmethod('JcValidationView', i, jinit_JcValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcOrderView', jinit_JcOrderView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_ValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(eq(send(fld(this, f_order), jm_isIdValid, []), false), [
                ret(false)], [
                set(fld(this, f_orderHistory), scall('JcOrderHistoryFactory', jm_getInstance, [send(fld(this, f_order), jm_getId, [])])),
                if(or(eq(fld(this, f_orderHistory), null), eq(send(fld(this, f_orderHistory), jm_isValid, []), false)), [
                    ret(false)], []),
                local(l_orderItems, new('JcOrderItemsEntity', [])),
                set(fld(this, f_basketReview), send(l_orderItems, jm_getBasketReview, [send(fld(this, f_order), jm_getId, [])])),
                if(or(eq(fld(this, f_basketReview), null), eq(send(fld(this, f_basketReview), jm_isValid, []), false)), [
                    ret(false)], [])]),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_ValidationView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(send(fld(this, f_order), jm_isIdValid, []), false), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_order), jm_getIdValidationInfo, [])]))], [
                set(fld(this, f_orderHistory), scall('JcOrderHistoryFactory', jm_getInstance, [send(fld(this, f_order), jm_getId, [])])),
                if(or(eq(fld(this, f_orderHistory), null), eq(send(fld(this, f_orderHistory), jm_isValid, []), false)), [
                    do(send(l_stringBuffer, jm_append, ["Order History data error for: "])),
                    do(send(l_stringBuffer, jm_append, [send(fld(this, f_order), jm_getId, [])])),
                    do(send(l_stringBuffer, jm_append, ["<br />"]))], []),
                local(l_orderItems, new('JcOrderItemsEntity', [])),
                set(fld(this, f_basketReview), send(l_orderItems, jm_getBasketReview, [send(fld(this, f_order), jm_getId, [])])),
                if(eq(fld(this, f_basketReview), null), [
                    do(send(l_stringBuffer, jm_append, ["Order Items data error - does not exist for: "])),
                    do(send(l_stringBuffer, jm_append, [send(fld(this, f_order), jm_getId, [])])),
                    do(send(l_stringBuffer, jm_append, ["<br />"]))], [
                    if(eq(send(fld(this, f_basketReview), jm_isValid, []), false), [
                    do(send(l_stringBuffer, jm_append, ["Order Items data error - not valid for: "])),
                    do(send(l_stringBuffer, jm_append, [send(fld(this, f_order), jm_getId, [])])),
                    do(send(l_stringBuffer, jm_append, ["<br />"]))], [])])]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_ValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcOrderView', jm_getTransformInfoInterface, []))]).

