% Generated Code Do Not Modify

jclass('JcStyleData', 'JObject', [], [f_NAME = null, f_NAMEMAXLEN = 0], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style', class).

jmethod('JcStyleData', s, jclinit, [],
    [nop,
        set(sf('JcStyleData', 'instance'), new('JcStyleData', []))]).

    
jmethod('JcStyleData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStyleData', 'instance'))]).

    
jmethod('JcStyleData', s, jnew, [],
    [ret(alloc('JcStyleData', jinit_JcStyleData, [], false))]).

jmethod('JcStyleData', i, jinit_JcStyleData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "STYLE_NAME"),
        set(fld(this, f_NAMEMAXLEN), 255)]).

