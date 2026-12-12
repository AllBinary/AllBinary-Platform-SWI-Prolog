% Generated Code Do Not Modify

jclass('JcAdvertisementSearchData', 'JObject', [], [f_TITLE = null, f_PRICE = null, f_RELEVANCY = null, f_POPULARITY = null], ['instance' = null], 'org.allbinary.business.advertisement.search', class).

jmethod('JcAdvertisementSearchData', s, jclinit, [],
    [nop,
        set(sf('JcAdvertisementSearchData', 'instance'), new('JcAdvertisementSearchData', []))]).

    
jmethod('JcAdvertisementSearchData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAdvertisementSearchData', 'instance'))]).

    
jmethod('JcAdvertisementSearchData', s, jnew, [],
    [ret(alloc('JcAdvertisementSearchData', jinit_JcAdvertisementSearchData, [], false))]).

jmethod('JcAdvertisementSearchData', i, jinit_JcAdvertisementSearchData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TITLE), "AFFILIATE_TITLE"),
        set(fld(this, f_PRICE), "AFFILIATE_PRICE"),
        set(fld(this, f_RELEVANCY), "AFFILIATE_RELEVANCY"),
        set(fld(this, f_POPULARITY), "AFFILIATE_POPULARITY")]).

