% Generated Code Do Not Modify

jclass('JcBackgroundColorData', 'JObject', [], [f_VALUE = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style.css.property.color.background', class).

jmethod('JcBackgroundColorData', s, jclinit, [],
    [nop,
        set(sf('JcBackgroundColorData', 'instance'), new('JcBackgroundColorData', []))]).

    
jmethod('JcBackgroundColorData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBackgroundColorData', 'instance'))]).

    
jmethod('JcBackgroundColorData', s, jnew, [],
    [ret(alloc('JcBackgroundColorData', jinit_JcBackgroundColorData, [], false))]).

jmethod('JcBackgroundColorData', i, jinit_JcBackgroundColorData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_VALUE), "background-color")]).

