% Generated Code Do Not Modify

jclass('JcPaymentGatewayTag', 'JcTableTag', [], [f_logUtil_PaymentGatewayTag = null], [], 'admin.tags', class).

jmethod('JcPaymentGatewayTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcPaymentGatewayTag', s, jnew, [],
    [ret(alloc('JcPaymentGatewayTag', jinit_JcPaymentGatewayTag, [], false))]).

jmethod('JcPaymentGatewayTag', i, jinit_JcPaymentGatewayTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        set(fld(this, f_logUtil_PaymentGatewayTag), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcPaymentGatewayHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcPaymentGatewayHelperFactory', [])]))]).

    
jmethod('JcPaymentGatewayTag', i, jm_process, [],
    [nop,
        try([
            local(l_anyType, send(new('JcPaymentGatewayHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_PROCESS), null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            do(send(fld(this, f_logUtil_PaymentGatewayTag), jm_put, ["LicensingException", this, fld(fld(this, f_commonStrings), f_PROCESS), l_e])),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcPaymentGatewayTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                if(or(or(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR')]), 0), eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEORDERANDEVALBODY')]), 0)), eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEFORMEVALBODYONERROR')]), 0)), [
                    local(l_output, send(this, jm_process, [])),
                    block([
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))]),
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR')]), 0), [
                        ret(fld(this, f_SKIP_BODY))], [
                        ret(fld(this, f_EVAL_BODY_INCLUDE))])], [
                    ret(sup(this, 'JcTableTag', jm_doStartTag, []))])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

