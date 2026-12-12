% Generated Code Do Not Modify

jclass('JcAdvertisementData', 'JObject', [], [f_NAME = null, f_DESCRIPTION = null], ['instance' = null], 'org.allbinary.business.advertisement', class).

jmethod('JcAdvertisementData', s, jclinit, [],
    [nop,
        set(sf('JcAdvertisementData', 'instance'), new('JcAdvertisementData', []))]).

    
jmethod('JcAdvertisementData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAdvertisementData', 'instance'))]).

    
jmethod('JcAdvertisementData', s, jnew, [],
    [ret(alloc('JcAdvertisementData', jinit_JcAdvertisementData, [], false))]).

jmethod('JcAdvertisementData', i, jinit_JcAdvertisementData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "ADVERTISEMENT_NAME"),
        set(fld(this, f_DESCRIPTION), "ADVERTISEMENT_DESCRIPTION")]).

