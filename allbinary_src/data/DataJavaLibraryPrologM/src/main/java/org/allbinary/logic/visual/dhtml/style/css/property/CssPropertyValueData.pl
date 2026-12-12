% Generated Code Do Not Modify

jclass('JcCssPropertyValueData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style.css.property', class).

jmethod('JcCssPropertyValueData', s, jclinit, [],
    [nop,
        set(sf('JcCssPropertyValueData', 'instance'), new('JcCssPropertyValueData', []))]).

    
jmethod('JcCssPropertyValueData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCssPropertyValueData', 'instance'))]).

    
jmethod('JcCssPropertyValueData', s, jnew, [],
    [ret(alloc('JcCssPropertyValueData', jinit_JcCssPropertyValueData, [], false))]).

jmethod('JcCssPropertyValueData', i, jinit_JcCssPropertyValueData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "CSS_PROPERTY_VALUE")]).

