% Generated Code Do Not Modify

jclass('JcBasketTag', 'JcCustomTagSupport', [], [f_logUtil = null, f_command = null, f_storeName = null, f_propertiesHashMap = null], [], 'admin.tags', class).

jmethod('JcBasketTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcBasketTag', s, jnew, [],
    [ret(alloc('JcBasketTag', jinit_JcBasketTag, [], false))]).

jmethod('JcBasketTag', i, jinit_JcBasketTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasketTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcBasketTag', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcBasketTag', i, jm_isBasketEmpty, [],
    [nop,
        try([
            local(l_anyType, send(new('JcBasketHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["isBasketEmpty", null])),
            local(l_emptyBoolean, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_emptyBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isBasketEmpty()", l_e]))], []),
            ret(true)])], none)]).

    
jmethod('JcBasketTag', i, jm_addItemToBasket, [],
    [nop,
        try([
            local(l_anyType, send(new('JcBasketRequestHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["addItemToBasket", null])),
            local(l_emptyBoolean, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_emptyBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to add item from Basket"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "addItemToBasket()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcBasketTag', i, jm_removeItemFromBasket, [],
    [nop,
        try([
            local(l_anyType, send(new('JcBasketRequestHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["removeItemFromBasket", null])),
            local(l_emptyBoolean, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_emptyBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to remove item from Basket"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "removeItemFromBasket()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcBasketTag', i, jm_adjustBasket, [],
    [nop,
        try([
            local(l_anyType, send(new('JcBasketRequestHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["adjustBasket", null])),
            local(l_emptyBoolean, send(l_method, jm_invoke, [l_anyType, null])),
            ret(send(l_emptyBoolean, jm_booleanValue, []))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to Adjust Basket"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "adjustBasket()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcBasketTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(fld(this, f_command), null), [
                set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                do(send(fld(this, f_propertiesHashMap), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
                if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcBasketData', 'INSERT')]), 0), [
                    if(not(send(this, jm_addItemToBasket, [])), [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_println, ["Item is not currently being sold.<p/>"]))], [])], [
                    if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcBasketData', 'DELETE')]), 0), [
                    do(send(this, jm_removeItemFromBasket, []))], [
                    if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcBasketData', 'ADJUST')]), 0), [
                    do(send(this, jm_adjustBasket, []))], [
                    if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcBasketData', 'ISEMPTY')]), 0), [
                    if(send(this, jm_isBasketEmpty, []), [
                        ret(fld(this, f_EVAL_BODY_INCLUDE))], [
                        ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], [])])])])], []),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], none)]).

