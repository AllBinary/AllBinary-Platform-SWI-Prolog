% Generated Code Do Not Modify

jclass('JcAdvertisementAreasEntityFactory', 'JObject', [], [], ['CLASSNAME' = null], 'org.allbinary.data.tables.advertisement.areas', class).

jmethod('JcAdvertisementAreasEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcAdvertisementAreasEntityFactory', 'CLASSNAME'), "org.allbinary.data.tables.AdvertisementEntity")]).

    
jmethod('JcAdvertisementAreasEntityFactory', s, jnew, [],
    [ret(alloc('JcAdvertisementAreasEntityFactory', jinit_JcAdvertisementAreasEntityFactory, [], false))]).

jmethod('JcAdvertisementAreasEntityFactory', i, jinit_JcAdvertisementAreasEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdvertisementAreasEntityFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcAdvertisementAreasEntity', []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "AdvertisementAreasEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

