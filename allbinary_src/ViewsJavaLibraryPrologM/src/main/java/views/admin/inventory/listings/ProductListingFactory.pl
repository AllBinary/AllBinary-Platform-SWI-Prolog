% Generated Code Do Not Modify

jclass('JcProductListingFactory', 'JObject', [], [], [], 'views.admin.inventory.listings', class).

jmethod('JcProductListingFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcProductListingFactory', s, jnew, [],
    [ret(alloc('JcProductListingFactory', jinit_JcProductListingFactory, [], false))]).

jmethod('JcProductListingFactory', i, jinit_JcProductListingFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProductListingFactory', s, jm_getInstance, [l_searchRequest],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcProductListing', [l_searchRequest]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "ProductListingFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

