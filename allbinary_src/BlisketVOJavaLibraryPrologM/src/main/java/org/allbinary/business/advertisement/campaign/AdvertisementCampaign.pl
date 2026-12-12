% Generated Code Do Not Modify

jclass('JcAdvertisementCampaign', 'JObject', ['JcAdvertisementCampaignInterface'], [f_hashMap = null], [], 'org.allbinary.business.advertisement.campaign', class).

jmethod('JcAdvertisementCampaign', s, jclinit, [],
    [nop]).

    
jmethod('JcAdvertisementCampaign', s, jnew, [l_hashMap],
    [ret(alloc('JcAdvertisementCampaign', jinit_JcAdvertisementCampaign, [l_hashMap], false))]).

jmethod('JcAdvertisementCampaign', i, jinit_JcAdvertisementCampaign, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_hashMap), l_hashMap)]).

    
jmethod('JcAdvertisementCampaign', i, jm_getComponent, [],
    [nop,
        ret(null)]).

    
jmethod('JcAdvertisementCampaign', i, jm_getName, [],
    [nop,
        ret(send(fld(this, f_hashMap), jm_get, [fld(scall('JcAdvertisementCampaignData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcAdvertisementCampaign', i, jm_setComponentName, [l_name],
    [nop,
        do(send(fld(this, f_hashMap), jm_put, [sf('JcDynamicObjectData', 'NAME'), l_name]))]).

    
jmethod('JcAdvertisementCampaign', i, jm_setName, [l_name],
    [nop,
        do(send(fld(this, f_hashMap), jm_put, [fld(scall('JcAdvertisementCampaignData', jm_getInstance, []), f_NAME), l_name]))]).

    
jmethod('JcAdvertisementCampaign', i, jm_search, [l_advertisementSearchInterface],
    [nop,
        ret(null)]).

