% Generated Code Do Not Modify

jclass('JcAdvertisementAreaView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_AdvertisementAreaView = null, f_advertisementAreaName = null], [], 'views.generic.advertisement.area', class).

jmethod('JcAdvertisementAreaView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcAdvertisementAreaView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAdvertisementAreaView', jinit_JcAdvertisementAreaView, [l_transformInfoInterface], false))]).

jmethod('JcAdvertisementAreaView', i, jinit_JcAdvertisementAreaView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_AdvertisementAreaView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_advertisementAreaName), send(send(this, jm_getPropertiesHashMap, []), jm_get, [fld(scall('JcAdvertisementAreaData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcAdvertisementAreaView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_advertisementAreasEntityInterface, scall('JcAdvertisementAreasEntityFactory', jm_getInstance, [])),
            local(l_advertisementAreaInterface, send(l_advertisementAreasEntityInterface, jm_get, [send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, []), fld(this, f_advertisementAreaName)])),
            ret(null)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_AdvertisementAreaView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcAdvertisementAreaView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcAdvertisementAreaView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_AdvertisementAreaView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

