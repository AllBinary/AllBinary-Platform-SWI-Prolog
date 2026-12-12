% Generated Code Do Not Modify

jclass('JcValidationViewHelper', 'JcViewHelper', ['JcValidationComponentInterface'], [f_logUtil_ValidationViewHelper = null, f_viewInterface = null], [], 'taghelpers', class).

jmethod('JcValidationViewHelper', s, jclinit, [],
    [nop,
        do(scall('JcViewHelper', jclinit, []))]).

    
jmethod('JcValidationViewHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcValidationViewHelper', jinit_JcValidationViewHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcValidationViewHelper', i, jinit_JcValidationViewHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcViewHelper', jinit_JcViewHelper, [l_hashMap, l_pageContext])),
        set(fld(this, f_logUtil_ValidationViewHelper), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_viewInterface), send(this, jm_getViewObject, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
            do(send(fld(this, f_logUtil_ValidationViewHelper), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcValidationViewHelper', i, jm_isValid, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil_ValidationViewHelper), jm_putF, ["Started", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(send(fld(this, f_viewInterface), jm_isValid, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ValidationViewHelper), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcValidationViewHelper', i, jm_validationInfo, [],
    [nop,
        try([
            ret(send(fld(this, f_viewInterface), jm_validationInfo, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ValidationViewHelper), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "validationInfo()", l_e]))], []),
            ret("Unknown Validation Error")])], none)]).

    
jmethod('JcValidationViewHelper', i, jm_toValidationInfoDoc, [],
    [nop,
        try([
            ret(send(fld(this, f_viewInterface), jm_toValidationInfoDoc, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ValidationViewHelper), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toValidationInfoDoc()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcValidationViewHelper', i, jm_toValidationInfoNode, [l_document],
    [nop,
        try([
            ret(send(fld(this, f_viewInterface), jm_toValidationInfoNode, [l_document]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ValidationViewHelper), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toValidationInfoNode()", l_e]))], []),
            ret(null)])], none)]).

