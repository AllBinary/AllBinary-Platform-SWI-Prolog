% Generated Code Do Not Modify

jclass('JcInventoryTag', 'JcStoreValidationTransformTag', [], [f_logUtil_InventoryTag = null], [], 'tags.generic.inventory', class).

jmethod('JcInventoryTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcInventoryTag', s, jnew, [],
    [ret(alloc('JcInventoryTag', jinit_JcInventoryTag, [], false))]).

jmethod('JcInventoryTag', i, jinit_JcInventoryTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, [])),
        set(fld(this, f_logUtil_InventoryTag), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInventoryTag', i, jm_search, [],
    [nop,
        try([
            local(l_anyType, send(new('JcInventoryHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["search", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [l_result]))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to search Inventory by keyword"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_InventoryTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "search()", l_e]))], []),
            try([
                do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_error), str("<br>"))])),
                do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(cat(str("Exception: "), str(l_e))), str("<br>"))]))], [c(['JcException'], l_e2, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LICENSINGERROR)]), [
                    do(send(fld(this, f_logUtil_InventoryTag), jm_put, ["Exception in Exception Handling", this, "search()", l_e]))], [])])], none)])], none)]).

    
jmethod('JcInventoryTag', i, jm_viewSummary, [],
    [nop,
        try([
            local(l_anyType, send(new('JcInventoryHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["viewSummary", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [l_result]))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to View Summary"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_InventoryTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "viewSummary()", l_e]))], []),
            try([
                do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_error), str("<br>"))])),
                do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(cat(str("Exception: "), str(l_e))), str("<br>"))]))], [c(['JcException'], l_e2, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LICENSINGERROR)]), [
                    do(send(fld(this, f_logUtil_InventoryTag), jm_put, ["Exception in Exception Handling", this, "viewSummary())", l_e]))], [])])], none)])], none)]).

    
jmethod('JcInventoryTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'SEARCH')]), 0), [
                    do(send(this, jm_setName, ["Basic Search Inventory View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.inventory.AutoSearchValidationInventoryView"])),
                    do(send(this, jm_search, [])),
                    ret(sf('JcStoreValidationTransformTag', 'EVAL_BODY_INCLUDE'))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEWSUMMARY')]), 0), [
                    do(send(this, jm_setName, ["Basic Inventory View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.inventory.AutoValidationInventoryView"])),
                    do(send(this, jm_viewSummary, [])),
                    ret(sf('JcStoreValidationTransformTag', 'EVAL_BODY_INCLUDE'))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [
                    do(send(this, jm_setName, ["Basic Inventory View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.inventory.AutoValidationInventoryView"])),
                    ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))])])])], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

