% Generated Code Do Not Modify

jclass('JcStaticPagesTag', 'JcTableTag', [], [f_logUtil_StaticPagesTag = null, f_xslFile = null], [], 'admin.tags', class).

jmethod('JcStaticPagesTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcStaticPagesTag', s, jnew, [],
    [ret(alloc('JcStaticPagesTag', jinit_JcStaticPagesTag, [], false))]).

jmethod('JcStaticPagesTag', i, jinit_JcStaticPagesTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        set(fld(this, f_logUtil_StaticPagesTag), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcStaticPagesHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcStaticPagesRequestHelperFactory', [])]))]).

    
jmethod('JcStaticPagesTag', i, jm_setXsl, [l_value],
    [nop,
        set(fld(this, f_xslFile), l_value)]).

    
jmethod('JcStaticPagesTag', i, jm_generateStaticPages, [],
    [nop,
        try([
            local(l_anyType, send(new('JcStaticPagesRequestHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["generateStaticPages", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to generate staticpages table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_StaticPagesTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateStaticPages()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStaticPagesTag', i, jm_makePublic, [],
    [nop,
        try([
            local(l_anyType, send(new('JcStaticPagesRequestHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["makePublic", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to makePublic"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_StaticPagesTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "makePublic()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStaticPagesTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                if(ne(send(this, jm_getCommand, []), null), [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcSearchData', 'GENERATESTATICPAGES')]), 0), [
                        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_TEMPLATEFILENAME), fld(this, f_xslFile)])),
                        local(l_output, send(this, jm_generateStaticPages, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [l_output]))], [])], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcSearchData', 'MAKEPUBLIC')]), 0), [
                        local(l_output, send(this, jm_makePublic, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [l_output]))], [])], [
                        ret(sup(this, 'JcTableTag', jm_doStartTag, []))])])], [])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

