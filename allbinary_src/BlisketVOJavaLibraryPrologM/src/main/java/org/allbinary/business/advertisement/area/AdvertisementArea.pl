% Generated Code Do Not Modify

jclass('JcAdvertisementArea', 'JObject', ['JcAdvertisementAreaInterface'], [f_name = null, f_storeName = null, f_description = null, f_advertisementAreaConstraintsInterface = null, f_campaign = null], [], 'org.allbinary.business.advertisement.area', class).

jmethod('JcAdvertisementArea', s, jclinit, [],
    [nop]).

    
jmethod('JcAdvertisementArea', s, jnew, [l_hashMap],
    [ret(alloc('JcAdvertisementArea', jinit_JcAdvertisementArea, [l_hashMap], false))]).

jmethod('JcAdvertisementArea', i, jinit_JcAdvertisementArea, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), send(l_hashMap, jm_get, [fld(scall('JcAdvertisementAreaData', jm_getInstance, []), f_NAME)])),
        set(fld(this, f_storeName), send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        set(fld(this, f_description), send(l_hashMap, jm_get, [fld(scall('JcAdvertisementAreaData', jm_getInstance, []), f_DESCRIPTION)])),
        local(l_constraintsDomString, send(l_hashMap, jm_get, [fld(scall('JcAdvertisementAreaData', jm_getInstance, []), f_CONSTRAINTS)])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [l_constraintsDomString])),
        set(fld(this, f_advertisementAreaConstraintsInterface), new('JcAdvertisementAreaConstraints', [l_document])),
        set(fld(this, f_campaign), send(l_hashMap, jm_get, [fld(scall('JcAdvertisementCampaignData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcAdvertisementArea', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcAdvertisementArea', i, jm_getStoreName, [],
    [nop,
        ret(fld(this, f_storeName))]).

    
jmethod('JcAdvertisementArea', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcAdvertisementArea', i, jm_getConstraints, [],
    [nop,
        ret(fld(this, f_advertisementAreaConstraintsInterface))]).

    
jmethod('JcAdvertisementArea', i, jm_getCampaign, [],
    [nop,
        ret(fld(this, f_campaign))]).

    
jmethod('JcAdvertisementArea', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcAdvertisementArea', i, jm_setStoreName, [l_storeName],
    [nop,
        set(fld(this, f_storeName), l_storeName)]).

    
jmethod('JcAdvertisementArea', i, jm_setDescription, [l_description],
    [nop,
        set(fld(this, f_description), l_description)]).

    
jmethod('JcAdvertisementArea', i, jm_setConstraints, [l_advertisementConstraintsInterface],
    [nop,
        set(fld(this, f_advertisementAreaConstraintsInterface), fld(this, f_advertisementAreaConstraintsInterface))]).

    
jmethod('JcAdvertisementArea', i, jm_setCampaign, [l_campaign],
    [nop,
        set(fld(this, f_campaign), l_campaign)]).

