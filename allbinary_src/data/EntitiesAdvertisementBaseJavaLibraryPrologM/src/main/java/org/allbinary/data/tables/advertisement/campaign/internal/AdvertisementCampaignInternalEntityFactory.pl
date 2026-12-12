% Generated Code Do Not Modify

jclass('JcAdvertisementCampaignInternalEntityFactory', 'JObject', [], [], ['CLASSNAME' = null], 'org.allbinary.data.tables.advertisement.campaign.internal', class).

jmethod('JcAdvertisementCampaignInternalEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcAdvertisementCampaignInternalEntityFactory', 'CLASSNAME'), "org.allbinary.data.tables.AdvertisementCampaignEntity")]).

    
jmethod('JcAdvertisementCampaignInternalEntityFactory', s, jnew, [],
    [ret(alloc('JcAdvertisementCampaignInternalEntityFactory', jinit_JcAdvertisementCampaignInternalEntityFactory, [], false))]).

jmethod('JcAdvertisementCampaignInternalEntityFactory', i, jinit_JcAdvertisementCampaignInternalEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdvertisementCampaignInternalEntityFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcAdvertisementCampaignInternalEntity', []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "AdvertisementCampaignEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

