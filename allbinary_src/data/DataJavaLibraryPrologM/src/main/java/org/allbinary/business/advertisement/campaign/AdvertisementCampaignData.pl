% Generated Code Do Not Modify

jclass('JcAdvertisementCampaignData', 'JObject', [], [f_NAME = null, f_DESCRIPTION = null, f_CONFIG = null], ['instance' = null], 'org.allbinary.business.advertisement.campaign', class).

jmethod('JcAdvertisementCampaignData', s, jclinit, [],
    [nop,
        set(sf('JcAdvertisementCampaignData', 'instance'), new('JcAdvertisementCampaignData', []))]).

    
jmethod('JcAdvertisementCampaignData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAdvertisementCampaignData', 'instance'))]).

    
jmethod('JcAdvertisementCampaignData', s, jnew, [],
    [ret(alloc('JcAdvertisementCampaignData', jinit_JcAdvertisementCampaignData, [], false))]).

jmethod('JcAdvertisementCampaignData', i, jinit_JcAdvertisementCampaignData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "ADVERTISEMENTCAMPAIGN_NAME"),
        set(fld(this, f_DESCRIPTION), "ADVERTISEMENTCAMPAIGN_DESCRIPTION"),
        set(fld(this, f_CONFIG), "ADVERTISEMENTCAMPAIGN_CONFIG")]).

