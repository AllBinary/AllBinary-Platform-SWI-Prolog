% Generated Code Do Not Modify

jclass('JcColorData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style.color', class).

jmethod('JcColorData', s, jclinit, [],
    [nop,
        set(sf('JcColorData', 'instance'), new('JcColorData', []))]).

    
jmethod('JcColorData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorData', 'instance'))]).

    
jmethod('JcColorData', s, jnew, [],
    [ret(alloc('JcColorData', jinit_JcColorData, [], false))]).

jmethod('JcColorData', i, jinit_JcColorData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "COLOR_NAME")]).

