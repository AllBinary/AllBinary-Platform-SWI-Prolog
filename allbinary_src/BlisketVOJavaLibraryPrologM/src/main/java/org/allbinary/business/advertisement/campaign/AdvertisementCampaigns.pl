% Generated Code Do Not Modify

jclass('JcAdvertisementCampaigns', 'JObject', ['JcAdvertisementCampaignsInterface'], [f_advertisementsVector = null], [], 'org.allbinary.business.advertisement.campaign', class).

jmethod('JcAdvertisementCampaigns', s, jclinit, [],
    [nop]).

    
jmethod('JcAdvertisementCampaigns', s, jnew, [l_vector],
    [ret(alloc('JcAdvertisementCampaigns', jinit_JcAdvertisementCampaigns, [l_vector], false))]).

jmethod('JcAdvertisementCampaigns', i, jinit_JcAdvertisementCampaigns, [l_vector],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_advertisementsVector), fld(this, f_advertisementsVector))]).

    
jmethod('JcAdvertisementCampaigns', i, jm_add, [l_advertisementInterface],
    [nop,
        do(send(fld(this, f_advertisementsVector), jm_add, [l_advertisementInterface]))]).

    
jmethod('JcAdvertisementCampaigns', i, jm_get, [l_index],
    [nop,
        ret(send(fld(this, f_advertisementsVector), jm_get, [l_index]))]).

    
jmethod('JcAdvertisementCampaigns', i, jm_size, [],
    [nop,
        ret(send(fld(this, f_advertisementsVector), jm_size, []))]).

    
jmethod('JcAdvertisementCampaigns', i, jm_isEnabled, [],
    [nop,
        ret(true)]).

    
jmethod('JcAdvertisementCampaigns', i, jm_search, [l_advertisementSearchInterface],
    [nop,
        ret(null)]).

