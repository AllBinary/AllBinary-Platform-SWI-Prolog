% Generated Code Do Not Modify

jclass('JcImageActionScriptOutput', 'JcBasicProfileActionScriptOutput', ['JcImageActionScriptOutputInterface'], [f_logUtil_ImageActionScriptOutput = null, f_saved = false, f_display = false, f_imageTypes = null, f_actionScriptOutputJPanel = null], ['NAME' = null], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcImageActionScriptOutput', s, jclinit, [],
    [nop,
        do(scall('JcBasicProfileActionScriptOutput', jclinit, [])),
        set(sf('JcImageActionScriptOutput', 'NAME'), "Captures")]).

    
jmethod('JcImageActionScriptOutput', s, jnew, [l_node],
    [ret(alloc('JcImageActionScriptOutput', jinit_JcImageActionScriptOutput, [l_node], false))]).

jmethod('JcImageActionScriptOutput', i, jinit_JcImageActionScriptOutput, [l_node],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptOutput', jinit_JcBasicProfileActionScriptOutput, [sf('JcImageActionScriptOutput', 'NAME'), l_node])),
        set(fld(this, f_logUtil_ImageActionScriptOutput), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_saved), false),
        set(fld(this, f_display), false),
        do(send(fld(this, f_logUtil_ImageActionScriptOutput), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcImageActionScriptOutputData', 'NAME'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_actionNode, null), [
            local(l_nodeList, send(l_actionNode, jm_getChildNodes, [])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_childNode, send(l_nodeList, jm_item, [l_index])),
                if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcImageActionScriptOutputData', 'SAVE')]), 0), [
                    local(l_booleanString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(this, jm_setSaved, [send(l_booleanString, jm_booleanValue, [])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcImageActionScriptOutputData', 'DISPLAY')]), 0), [
                    local(l_booleanString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(this, jm_setSaved, [send(l_booleanString, jm_booleanValue, [])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcImageActionScriptOutputData', 'TYPES')]), 0), [
                    do(send(this, jm_setImageTypes, [new('JcImageTypes', [l_childNode])]))], [
                    throw(new('JcException', ["Action Script Output Unknown Node"]))])])])])], [
            throw(new('JcException', ["Action Script Output Node Null"]))]),
        do(send(this, jm_setAllowsChildren, [false])),
        set(fld(this, f_actionScriptOutputJPanel), new('JcImageActionScriptOutputJPanel', [this]))]).

    
jmethod('JcImageActionScriptOutput', s, jnew, [],
    [ret(alloc('JcImageActionScriptOutput', jinit_JcImageActionScriptOutput, [], false))]).

jmethod('JcImageActionScriptOutput', i, jinit_JcImageActionScriptOutput, [],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptOutput', jinit_JcBasicProfileActionScriptOutput, [sf('JcImageActionScriptOutput', 'NAME')])),
        set(fld(this, f_logUtil_ImageActionScriptOutput), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_saved), false),
        set(fld(this, f_display), false),
        do(send(this, jm_setImageTypes, [new('JcImageTypes', [])])),
        do(send(this, jm_setAllowsChildren, [false])),
        set(fld(this, f_actionScriptOutputJPanel), new('JcImageActionScriptOutputJPanel', [this]))]).

    
jmethod('JcImageActionScriptOutput', i, jm_getActionScriptOutputJPanel, [],
    [nop,
        ret(fld(this, f_actionScriptOutputJPanel))]).

    
jmethod('JcImageActionScriptOutput', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcImageActionScriptOutputData', 'DISPLAY'), str(send(this, jm_isDisplay, []))])),
        do(send(l_hashMap, jm_put, [sf('JcImageActionScriptOutputData', 'SAVE'), str(send(this, jm_isSaved, []))])),
        do(send(fld(this, f_logUtil_ImageActionScriptOutput), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcImageActionScriptOutput', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcBasicProfileActionScriptOutput', jm_toXmlNode, [l_document]))], []),
        local(l_node, sup(this, 'JcBasicProfileActionScriptOutput', jm_toXmlNode, [l_document])),
        local(l_newNode, scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcImageActionScriptOutputData', 'NAME'), send(this, jm_toHashMap, [])])),
        do(send(l_newNode, jm_appendChild, [send(send(this, jm_getImageTypes, []), jm_toXmlNode, [l_document])])),
        do(send(l_node, jm_appendChild, [l_newNode])),
        ret(l_node)]).

    
jmethod('JcImageActionScriptOutput', i, jm_process, [l_frame],
    [nop,
        do(scall('JcImageActionScriptOutputProcessor', jm_process, [this, l_frame]))]).

    
jmethod('JcImageActionScriptOutput', i, jm_showDialog, [],
    [nop,
        do(send(send(fld(this, f_actionScriptOutputJPanel), jm_getCapturedImageActionJDialog, []), jm_setVisible, [true]))]).

    
jmethod('JcImageActionScriptOutput', i, jm_isSaved, [],
    [nop,
        ret(fld(this, f_saved))]).

    
jmethod('JcImageActionScriptOutput', i, jm_setSaved, [l_saved],
    [nop,
        set(fld(this, f_saved), l_saved)]).

    
jmethod('JcImageActionScriptOutput', i, jm_isDisplay, [],
    [nop,
        ret(fld(this, f_display))]).

    
jmethod('JcImageActionScriptOutput', i, jm_setDisplay, [l_display],
    [nop,
        set(fld(this, f_display), l_display)]).

    
jmethod('JcImageActionScriptOutput', i, jm_future_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [" Is Save: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isSaved, [])])),
        do(send(l_stringBuffer, jm_append, [" Is Display: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isDisplay, [])])),
        do(send(l_stringBuffer, jm_append, [" "])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getImageTypes, []), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcImageActionScriptOutput', i, jm_log, [],
    [nop,
        do(send(fld(this, f_logUtil_ImageActionScriptOutput), jm_putF, [send(this, jm_future_toString, []), this, "log"]))]).

    
jmethod('JcImageActionScriptOutput', i, jm_getImageTypes, [],
    [nop,
        ret(fld(this, f_imageTypes))]).

    
jmethod('JcImageActionScriptOutput', i, jm_setImageTypes, [l_imageTypes],
    [nop,
        set(fld(this, f_imageTypes), l_imageTypes)]).

