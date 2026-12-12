% Generated Code Do Not Modify

jclass('JcStylesData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style', class).

jmethod('JcStylesData', s, jclinit, [],
    [nop,
        set(sf('JcStylesData', 'instance'), new('JcStylesData', []))]).

    
jmethod('JcStylesData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStylesData', 'instance'))]).

    
jmethod('JcStylesData', s, jnew, [],
    [ret(alloc('JcStylesData', jinit_JcStylesData, [], false))]).

jmethod('JcStylesData', i, jinit_JcStylesData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "STYLES_NAME")]).

