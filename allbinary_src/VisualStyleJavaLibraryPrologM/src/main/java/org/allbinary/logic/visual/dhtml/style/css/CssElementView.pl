% Generated Code Do Not Modify

jclass('JcCssElementView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_TITLE = null, f_DESCRIPTION = null, f_value = null, f_title = null, f_description = null, f_cssElementVector = null, f_cssPropertyVector = null], [], 'org.allbinary.logic.visual.dhtml.style.css', class).

jmethod('JcCssElementView', s, jclinit, [],
    [nop]).

    
jmethod('JcCssElementView', s, jnew, [],
    [ret(alloc('JcCssElementView', jinit_JcCssElementView, [], false))]).

jmethod('JcCssElementView', i, jinit_JcCssElementView, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_TITLE), "title"),
        set(fld(this, f_DESCRIPTION), "description"),
        set(fld(this, f_cssPropertyVector), new('JcBasicArrayListD', [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_title), fld(l_stringUtil, f_EMPTY_STRING)),
        set(fld(this, f_description), fld(l_stringUtil, f_EMPTY_STRING)),
        set(fld(this, f_value), fld(l_stringUtil, f_EMPTY_STRING))]).

    
jmethod('JcCssElementView', s, jnew, [l_node],
    [ret(alloc('JcCssElementView', jinit_JcCssElementView, [l_node], false))]).

jmethod('JcCssElementView', i, jinit_JcCssElementView, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_TITLE), "title"),
        set(fld(this, f_DESCRIPTION), "description"),
        try([
            local(l_valueNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'VALUE'), send(l_node, jm_getChildNodes, [])])),
            set(fld(this, f_value), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_valueNode])),
            local(l_titleValueNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [fld(this, f_TITLE), send(l_node, jm_getChildNodes, [])])),
            if(ne(l_titleValueNode, null), [
                set(fld(this, f_title), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_titleValueNode]))], [
                local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
                set(fld(this, f_title), fld(l_stringUtil, f_EMPTY_STRING))]),
            local(l_descriptionValueNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [fld(this, f_DESCRIPTION), send(l_node, jm_getChildNodes, [])])),
            if(ne(l_descriptionValueNode, null), [
                set(fld(this, f_description), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_descriptionValueNode]))], [
                set(fld(this, f_description), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Value: "]), jm_append, [fld(this, f_value)]), jm_append, [jesc("\\nTitle: ")]), jm_append, [fld(this, f_title)]), jm_append, [jesc("\\nDescription: ")]), jm_append, [fld(this, f_description)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
            local(l_cssElementStyleNodeVector, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcCssElementData', jm_getInstance, []), f_NAME), send(l_node, jm_getChildNodes, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Child Css Elements: "), str(send(l_cssElementStyleNodeVector, jm_size, []))), this, "CssElementView()"]))], []),
            set(fld(this, f_cssElementVector), scall('JcCssElementsValidationFactory', jm_getInstance, [l_cssElementStyleNodeVector])),
            local(l_nodeList, send(l_node, jm_getChildNodes, [])),
            set(fld(this, f_cssPropertyVector), scall('JcCssPropertiesValidationFactory', jm_getInstance, [l_nodeList]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Value: "]), jm_append, [fld(this, f_value)]), jm_append, [jesc("\\nTitle: ")]), jm_append, [fld(this, f_title)]), jm_append, [jesc("\\nDescription: ")]), jm_append, [fld(this, f_description)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(new('JcException', ["CssElementView"]))])], none)]).

    
jmethod('JcCssElementView', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcCssElementView', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcDomData', 'VALUE'), fld(this, f_value)])),
        do(send(l_hashMap, jm_put, [fld(this, f_TITLE), fld(this, f_title)])),
        do(send(l_hashMap, jm_put, [fld(this, f_DESCRIPTION), fld(this, f_description)])),
        ret(l_hashMap)]).

    
jmethod('JcCssElementView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(this, jm_toHashMap, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("CssView HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toXmlNode"]))], []),
        local(l_node, scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, fld(scall('JcCssElementData', jm_getInstance, []), f_NAME), l_hashMap])),
        local(l_size, send(fld(this, f_cssPropertyVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_cssPropertyDomNodeInterface, send(fld(this, f_cssPropertyVector), jm_get, [l_index])),
            do(send(l_node, jm_appendChild, [send(l_cssPropertyDomNodeInterface, jm_toXmlNode, [l_document])]))]),
        local(l_size2, send(fld(this, f_cssElementVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            local(l_cssElementDomNodeInterface, send(fld(this, f_cssElementVector), jm_get, [l_index])),
            do(send(l_node, jm_appendChild, [send(l_cssElementDomNodeInterface, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

