% Generated Code Do Not Modify

jclass('JcBasicAdvertisementWebsite', 'JObject', ['JcAdvertisementWebsiteInterface'], [f_websiteId = null], [], 'org.allbinary.business.advertisement.search.website', class).

jmethod('JcBasicAdvertisementWebsite', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicAdvertisementWebsite', s, jnew, [l_websiteId],
    [ret(alloc('JcBasicAdvertisementWebsite', jinit_JcBasicAdvertisementWebsite, [l_websiteId], false))]).

jmethod('JcBasicAdvertisementWebsite', i, jinit_JcBasicAdvertisementWebsite, [l_websiteId],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_websiteId), l_websiteId)]).

    
jmethod('JcBasicAdvertisementWebsite', i, jm_toString, [],
    [nop,
        ret(fld(this, f_websiteId))]).

