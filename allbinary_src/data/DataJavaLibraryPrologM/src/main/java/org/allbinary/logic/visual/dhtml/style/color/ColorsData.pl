% Generated Code Do Not Modify

jclass('JcColorsData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style.color', class).

jmethod('JcColorsData', s, jclinit, [],
    [nop,
        set(sf('JcColorsData', 'instance'), new('JcColorsData', []))]).

    
jmethod('JcColorsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorsData', 'instance'))]).

    
jmethod('JcColorsData', s, jnew, [],
    [ret(alloc('JcColorsData', jinit_JcColorsData, [], false))]).

jmethod('JcColorsData', i, jinit_JcColorsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "COLORS_NAME")]).

