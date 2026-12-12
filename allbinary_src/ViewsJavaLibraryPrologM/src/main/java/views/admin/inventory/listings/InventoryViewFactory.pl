% Generated Code Do Not Modify

jclass('JcInventoryViewFactory', 'JObject', [], [], [], 'views.admin.inventory.listings', class).

jmethod('JcInventoryViewFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcInventoryViewFactory', s, jnew, [],
    [ret(alloc('JcInventoryViewFactory', jinit_JcInventoryViewFactory, [], false))]).

jmethod('JcInventoryViewFactory', i, jinit_JcInventoryViewFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInventoryViewFactory', s, jm_getInstance, [l_searchRequest],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcInventorySearch', [l_searchRequest]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "InventoryViewFactory", "getInstance(SearchRequest)", l_e]))], []),
            ret(null)])], none)]).

