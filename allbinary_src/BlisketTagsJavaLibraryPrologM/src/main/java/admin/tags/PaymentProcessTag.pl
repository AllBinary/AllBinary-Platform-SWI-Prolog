% Generated Code Do Not Modify

jclass('JcPaymentProcessTag', 'JcStoreValidationTransformTag', [], [f_logUtil_PaymentProcessTag = null], [], 'admin.tags', class).

jmethod('JcPaymentProcessTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcPaymentProcessTag', s, jnew, [],
    [ret(alloc('JcPaymentProcessTag', jinit_JcPaymentProcessTag, [], false))]).

jmethod('JcPaymentProcessTag', i, jinit_JcPaymentProcessTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, [])),
        set(fld(this, f_logUtil_PaymentProcessTag), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPaymentProcessTag', i, jm_process, [],
    [nop,
        try([
            local(l_anyType, send(new('JcPaymentProcessHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_PROCESS), null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LICENSINGERROR)]), [
                do(send(fld(this, f_logUtil_PaymentProcessTag), jm_put, ["LicensingException", this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil_PaymentProcessTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcPaymentProcessTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(or(or(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR')]), 0), eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEORDERANDEVALBODY')]), 0)), eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEFORMEVALBODYONERROR')]), 0)), [
                do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(send(this, jm_process, [])), str("<br />"))])),
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR')]), 0), [
                    ret(fld(this, f_SKIP_BODY))], [
                    ret(fld(this, f_EVAL_BODY_INCLUDE))])], [
                throw(new('JcException', ["No Such Payment Processing Command"]))])], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

