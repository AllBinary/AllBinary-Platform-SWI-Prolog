% Generated Code Do Not Modify

jclass('JcAdvertisementsEntityFactory', 'JObject', [], [], ['CLASSNAME' = null], 'org.allbinary.data.tables.advertisement', class).

jmethod('JcAdvertisementsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcAdvertisementsEntityFactory', 'CLASSNAME'), "org.allbinary.data.tables.AdvertisementEntity")]).

    
jmethod('JcAdvertisementsEntityFactory', s, jnew, [],
    [ret(alloc('JcAdvertisementsEntityFactory', jinit_JcAdvertisementsEntityFactory, [], false))]).

jmethod('JcAdvertisementsEntityFactory', i, jinit_JcAdvertisementsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdvertisementsEntityFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcAdvertisementsEntity', []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "AdvertisementEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

