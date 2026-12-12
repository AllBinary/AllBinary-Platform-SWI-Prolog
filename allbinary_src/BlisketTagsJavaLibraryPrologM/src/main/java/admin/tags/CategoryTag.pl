% Generated Code Do Not Modify

jclass('JcCategoryTag', 'JcTableTag', [], [f_logUtil_CategoryTag = null, f_xsl = null], [], 'admin.tags', class).

jmethod('JcCategoryTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcCategoryTag', s, jnew, [],
    [ret(alloc('JcCategoryTag', jinit_JcCategoryTag, [], false))]).

jmethod('JcCategoryTag', i, jinit_JcCategoryTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        set(fld(this, f_logUtil_CategoryTag), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcCategoryHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcCategoryRequestHelperFactory', [])]))]).

    
jmethod('JcCategoryTag', i, jm_setXsl, [l_value],
    [nop,
        set(fld(this, f_xsl), l_value)]).

    
jmethod('JcCategoryTag', i, jm_viewCategory, [],
    [nop,
        try([
            local(l_anyType, send(new('JcCategoryRequestHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["viewCategory", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to view a Category"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_CategoryTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "viewCategory()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcCategoryTag', i, jm_viewCategories, [],
    [nop,
        try([
            local(l_anyType, send(new('JcCategoryRequestHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["viewCategories", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to view a Categories"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_CategoryTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "viewCategories()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcCategoryTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                if(ne(send(this, jm_getCommand, []), null), [
                    do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_TEMPLATEFILENAME), fld(this, f_xsl)])),
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(scall('JcCategoryData', jm_getInstance, []), f_VIEW)]), 0), [
                        local(l_output, send(this, jm_viewCategory, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [l_output]))], [])], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(scall('JcCategoryData', jm_getInstance, []), f_VIEW)]), 0), [
                        local(l_output, send(this, jm_viewCategories, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [l_output]))], [])], [
                        ret(sup(this, 'JcTableTag', jm_doStartTag, []))])])], [])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

