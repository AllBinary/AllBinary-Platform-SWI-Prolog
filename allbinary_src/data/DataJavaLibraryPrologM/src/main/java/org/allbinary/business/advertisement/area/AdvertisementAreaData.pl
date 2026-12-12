% Generated Code Do Not Modify

jclass('JcAdvertisementAreaData', 'JObject', [], [f_NAME = null, f_DESCRIPTION = null, f_CONSTRAINTS = null], ['instance' = null], 'org.allbinary.business.advertisement.area', class).

jmethod('JcAdvertisementAreaData', s, jclinit, [],
    [nop,
        set(sf('JcAdvertisementAreaData', 'instance'), new('JcAdvertisementAreaData', []))]).

    
jmethod('JcAdvertisementAreaData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAdvertisementAreaData', 'instance'))]).

    
jmethod('JcAdvertisementAreaData', s, jnew, [],
    [ret(alloc('JcAdvertisementAreaData', jinit_JcAdvertisementAreaData, [], false))]).

jmethod('JcAdvertisementAreaData', i, jinit_JcAdvertisementAreaData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "ADVERTISEMENT_NAME"),
        set(fld(this, f_DESCRIPTION), "ADVERTISEMENT_DESCRIPTION"),
        set(fld(this, f_CONSTRAINTS), "ADVERTISEMENT_CONSTRAINTS")]).

