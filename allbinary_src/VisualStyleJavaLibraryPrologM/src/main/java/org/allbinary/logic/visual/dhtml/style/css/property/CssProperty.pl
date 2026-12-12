% Generated Code Do Not Modify

jclass('JcCssProperty', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_propertyName = null, f_cssPropertyValues = null], [], 'org.allbinary.logic.visual.dhtml.style.css.property', class).

jmethod('JcCssProperty', s, jclinit, [],
    [nop]).

    
jmethod('JcCssProperty', s, jnew, [l_name],
    [ret(alloc('JcCssProperty', jinit_JcCssProperty, [l_name], false))]).

jmethod('JcCssProperty', i, jinit_JcCssProperty, [l_name],
    [ret(overload(this, [jinit_JcCssProperty__1, jinit_JcCssProperty__2], [['T'], ['L:JcNode']], [l_name]))]).

jmethod('JcCssProperty', i, jinit_JcCssProperty__1, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_propertyName), l_name),
        set(fld(this, f_cssPropertyValues), new('JcCssPropertyValues', []))]).

    
jmethod('JcCssProperty', i, jinit_JcCssProperty__2, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_propertyNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'VALUE'), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_propertyName), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_propertyNode])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_STYLE)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Name: "), str(send(this, jm_getName, []))), this, "CssProperty()"]))], []),
        local(l_propertyValuesNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcCssPropertyData', jm_getInstance, []), f_VALUES), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_cssPropertyValues), new('JcCssPropertyValues', [l_propertyValuesNode]))]).

    
jmethod('JcCssProperty', i, jm_getName, [],
    [nop,
        ret(fld(this, f_propertyName))]).

    
jmethod('JcCssProperty', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcCssPropertyData', jm_getInstance, []), f_NAME), fld(this, f_propertyName)])),
        ret(l_hashMap)]).

    
jmethod('JcCssProperty', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(this, jm_toHashMap, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("CssView HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toXmlNode()"]))], []),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcCssPropertyData', jm_getInstance, []), f_NAME), fld(this, f_propertyName)])),
        do(send(l_node, jm_appendChild, [send(fld(this, f_cssPropertyValues), jm_toXmlNode, [l_document])])),
        ret(l_node)]).

