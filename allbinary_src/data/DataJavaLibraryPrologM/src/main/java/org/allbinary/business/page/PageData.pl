% Generated Code Do Not Modify

jclass('JcPageData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.business.page', class).

jmethod('JcPageData', s, jclinit, [],
    [nop,
        set(sf('JcPageData', 'instance'), new('JcPageData', []))]).

    
jmethod('JcPageData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPageData', 'instance'))]).

    
jmethod('JcPageData', s, jnew, [],
    [ret(alloc('JcPageData', jinit_JcPageData, [], false))]).

jmethod('JcPageData', i, jinit_JcPageData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "PAGE_NAME")]).

