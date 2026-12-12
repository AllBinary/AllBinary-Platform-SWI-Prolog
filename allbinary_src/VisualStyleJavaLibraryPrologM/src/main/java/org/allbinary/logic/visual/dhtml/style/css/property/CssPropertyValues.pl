% Generated Code Do Not Modify

jclass('JcCssPropertyValues', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_propertyValueVector = null], [], 'org.allbinary.logic.visual.dhtml.style.css.property', class).

jmethod('JcCssPropertyValues', s, jclinit, [],
    [nop]).

    
jmethod('JcCssPropertyValues', s, jnew, [],
    [ret(alloc('JcCssPropertyValues', jinit_JcCssPropertyValues, [], false))]).

jmethod('JcCssPropertyValues', i, jinit_JcCssPropertyValues, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_propertyValueVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcCssPropertyValues', s, jnew, [l_node],
    [ret(alloc('JcCssPropertyValues', jinit_JcCssPropertyValues, [l_node], false))]).

jmethod('JcCssPropertyValues', i, jinit_JcCssPropertyValues, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_indexPropertyValueHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        set(fld(this, f_propertyValueVector), new('JcBasicArrayListD', [])),
        local(l_cssPropertyNodeVector, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcCssPropertyValueData', jm_getInstance, []), f_NAME), send(l_node, jm_getChildNodes, [])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_STYLE)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Properties: "), str(send(l_cssPropertyNodeVector, jm_size, []))), this, "CssProperties()"]))], []),
        local(l_size, send(l_cssPropertyNodeVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_cssPropertyValueNode, send(l_cssPropertyNodeVector, jm_get, [l_index])),
            local(l_valueNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'VALUE'), send(l_cssPropertyValueNode, jm_getChildNodes, [])])),
            local(l_propertyValue, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_valueNode])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_STYLE)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Property Value: "), str(l_propertyValue)), this, "CssProperties()"]))], []),
            local(l_indexNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'INDEX'), send(l_cssPropertyValueNode, jm_getChildNodes, [])])),
            local(l_indexValue, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_indexNode])),
            do(send(l_indexPropertyValueHashMap, jm_put, [l_indexValue, l_propertyValue]))]),
        local(l_size2, send(send(l_indexPropertyValueHashMap, jm_keySet, []), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            local(l_indexInt, l_index),
            local(l_propertyValue, send(l_indexPropertyValueHashMap, jm_get, [send(l_indexInt, jm_toString, [])])),
            do(send(fld(this, f_propertyValueVector), jm_add, [l_propertyValue]))])]).

    
jmethod('JcCssPropertyValues', i, jm_toHashMap, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_cssPropertyValueData, scall('JcCssPropertyValueData', jm_getInstance, [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_size, send(fld(this, f_propertyValueVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_value, send(fld(this, f_propertyValueVector), jm_get, [l_index])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [fld(l_cssPropertyValueData, f_NAME)])),
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_BRACKET_OPEN)])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_BRACKET_CLOSE)])),
            do(send(l_hashMap, jm_put, [send(l_stringBuffer, jm_toString, []), l_value])),
            do(pre(l_index, i, 1))]),
        ret(l_hashMap)]).

    
jmethod('JcCssPropertyValues', i, jm_toXmlNode, [l_document],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_hashMap, send(this, jm_toHashMap, [])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("CssPropertyValues HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toXmlNode()"]))], []),
        ret(scall('JcModDomHelper', jm_createNameValueIndexNodes, [l_document, fld(scall('JcCssPropertyData', jm_getInstance, []), f_VALUES), fld(scall('JcCssPropertyValueData', jm_getInstance, []), f_NAME), fld(this, f_propertyValueVector)]))]).

