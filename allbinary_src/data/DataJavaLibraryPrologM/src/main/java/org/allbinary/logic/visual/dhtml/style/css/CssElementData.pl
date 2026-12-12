% Generated Code Do Not Modify

jclass('JcCssElementData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style.css', class).

jmethod('JcCssElementData', s, jclinit, [],
    [nop,
        set(sf('JcCssElementData', 'instance'), new('JcCssElementData', []))]).

    
jmethod('JcCssElementData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCssElementData', 'instance'))]).

    
jmethod('JcCssElementData', s, jnew, [],
    [ret(alloc('JcCssElementData', jinit_JcCssElementData, [], false))]).

jmethod('JcCssElementData', i, jinit_JcCssElementData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "CSS_ELEMENT_NAME")]).

