% Generated Code Do Not Modify

jclass('JcCssPropertyData', 'JObject', [], [f_NAME = null, f_VALUES = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style.css.property', class).

jmethod('JcCssPropertyData', s, jclinit, [],
    [nop,
        set(sf('JcCssPropertyData', 'instance'), new('JcCssPropertyData', []))]).

    
jmethod('JcCssPropertyData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCssPropertyData', 'instance'))]).

    
jmethod('JcCssPropertyData', s, jnew, [],
    [ret(alloc('JcCssPropertyData', jinit_JcCssPropertyData, [], false))]).

jmethod('JcCssPropertyData', i, jinit_JcCssPropertyData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "CSS_PROPERTY_NAME"),
        set(fld(this, f_VALUES), "CSS_PROPERTY_VALUES")]).

