% Generated Code Do Not Modify

jclass('JcTitleView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_title = null], ['NAME' = null], 'org.allbinary.logic.visual.transform.template.customizer.widgets.title', class).

jmethod('JcTitleView', s, jclinit, [],
    [nop,
        set(sf('JcTitleView', 'NAME'), "None")]).

    
jmethod('JcTitleView', s, jnew, [],
    [ret(alloc('JcTitleView', jinit_JcTitleView, [], false))]).

jmethod('JcTitleView', i, jinit_JcTitleView, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_title), sf('JcTitleView', 'NAME'))]).

    
jmethod('JcTitleView', s, jnew, [l_node],
    [ret(alloc('JcTitleView', jinit_JcTitleView, [l_node], false))]).

jmethod('JcTitleView', i, jinit_JcTitleView, [l_node],
    [ret(overload(this, [jinit_JcTitleView__1, jinit_JcTitleView__2], [['L:JcNode'], ['L:JcHashMap']], [l_node]))]).

jmethod('JcTitleView', i, jinit_JcTitleView__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        local(l_titleTextNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcTitleData', jm_getInstance, []), f_TEXT), send(l_node, jm_getChildNodes, [])])),
        local(l_valueNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'VALUE'), send(l_titleTextNode, jm_getChildNodes, [])])),
        set(fld(this, f_title), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_valueNode])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_title)]), [
            set(fld(this, f_title), sf('JcTitleView', 'NAME'))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Title: "), str(send(this, jm_getTitle, []))), this, "Consructor()"]))], [])]).

    
jmethod('JcTitleView', i, jinit_JcTitleView__2, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcTitleView', i, jm_getTitle, [],
    [nop,
        ret(fld(this, f_title))]).

    
jmethod('JcTitleView', i, jm_getFormData, [l_hashMap],
    [nop,
        set(fld(this, f_title), send(l_hashMap, jm_get, [fld(scall('JcTitleData', jm_getInstance, []), f_TEXT)])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_title)]), [
            set(fld(this, f_title), sf('JcTitleView', 'NAME'))], [])]).

    
jmethod('JcTitleView', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcTitleData', jm_getInstance, []), f_TEXT), send(this, jm_getTitle, [])])),
        ret(l_hashMap)]).

    
jmethod('JcTitleView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(this, jm_toHashMap, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("TitleView HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toXmlNode()"]))], []),
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcTitleData', jm_getInstance, []), f_NAME), l_hashMap]))]).

