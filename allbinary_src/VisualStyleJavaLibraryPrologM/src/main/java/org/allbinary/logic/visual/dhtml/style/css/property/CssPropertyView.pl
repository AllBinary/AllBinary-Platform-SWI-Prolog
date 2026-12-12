% Generated Code Do Not Modify

jclass('JcCssPropertyView', 'JObject', ['JcDomNodeInterface'], [f_commonStrings = null, f_cssProperty = null], [], 'org.allbinary.logic.visual.dhtml.style.css.property', class).

jmethod('JcCssPropertyView', s, jclinit, [],
    [nop]).

    
jmethod('JcCssPropertyView', s, jnew, [l_name],
    [ret(alloc('JcCssPropertyView', jinit_JcCssPropertyView, [l_name], false))]).

jmethod('JcCssPropertyView', i, jinit_JcCssPropertyView, [l_name],
    [ret(overload(this, [jinit_JcCssPropertyView__1, jinit_JcCssPropertyView__2, jinit_JcCssPropertyView__3], [['T'], ['L:JcNode'], ['L:JcCssProperty']], [l_name]))]).

jmethod('JcCssPropertyView', i, jinit_JcCssPropertyView__1, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_cssProperty), new('JcCssProperty', [l_name]))]).

    
jmethod('JcCssPropertyView', i, jinit_JcCssPropertyView__2, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_cssProperty), new('JcCssProperty', [l_node]))]).

    
jmethod('JcCssPropertyView', i, jinit_JcCssPropertyView__3, [l_cssProperty],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_cssProperty), l_cssProperty)]).

    
jmethod('JcCssPropertyView', i, jm_getProperty, [],
    [nop,
        ret(fld(this, f_cssProperty))]).

    
jmethod('JcCssPropertyView', i, jm_toXmlNode, [l_document],
    [nop,
        ret(send(fld(this, f_cssProperty), jm_toXmlNode, [l_document]))]).

