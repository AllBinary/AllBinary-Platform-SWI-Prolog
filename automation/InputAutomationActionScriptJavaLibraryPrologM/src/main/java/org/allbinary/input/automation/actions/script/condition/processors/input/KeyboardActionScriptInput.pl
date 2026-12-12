% Generated Code Do Not Modify

jclass('JcKeyboardActionScriptInput', 'JcBasicProfileActionScriptInput', ['JcKeyboardActionScriptInputInterface'], [f_logUtil_KeyboardActionScriptInput = null, f_keyArray = null, f_keyboardActionScriptInputJPanel = null, f_press = false, f_release = false, f_delayBetweenKeys = 0], ['NAME' = null], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcKeyboardActionScriptInput', s, jclinit, [],
    [nop,
        do(scall('JcBasicProfileActionScriptInput', jclinit, [])),
        set(sf('JcKeyboardActionScriptInput', 'NAME'), "Keyboard")]).

    
jmethod('JcKeyboardActionScriptInput', s, jnew, [l_node],
    [ret(alloc('JcKeyboardActionScriptInput', jinit_JcKeyboardActionScriptInput, [l_node], false))]).

jmethod('JcKeyboardActionScriptInput', i, jinit_JcKeyboardActionScriptInput, [l_node],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptInput', jinit_JcBasicProfileActionScriptInput, [sf('JcKeyboardActionScriptInput', 'NAME'), l_node])),
        set(fld(this, f_logUtil_KeyboardActionScriptInput), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_keyArray), arr([scall('JcKeySingletonFactory', jm_getInstance, [sf('JcKeyEvent', 'VK_0')])])),
        do(send(fld(this, f_logUtil_KeyboardActionScriptInput), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcKeyboardActionScriptInputData', 'NAME'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_actionNode, null), [
            local(l_nodeList, send(l_actionNode, jm_getChildNodes, [])),
            local(l_vector, new('JcBasicArrayListD', [])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_childNode, send(l_nodeList, jm_item, [l_index])),
                if(send(send(l_childNode, jm_getNodeName, []), jm_startsWith, [sf('JcKeyboardActionScriptInputData', 'KEY')]), [
                    local(l_keyString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(l_vector, jm_add, [scall('JcInteger', jm_valueOf, [l_keyString])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcKeyboardActionScriptInputData', 'DELAY_BETWEEN_KEYS')]), 0), [
                    local(l_time, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(this, jm_setDelayBetweenKeys, [send(scall('JcInteger', jm_valueOf, [l_time]), jm_intValue, [])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcKeyboardActionScriptInputData', 'PRESS')]), 0), [
                    local(l_value, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(this, jm_setPress, [l_value]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcKeyboardActionScriptInputData', 'RELEASE')]), 0), [
                    local(l_value, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(this, jm_setRelease, [l_value]))], [
                    throw(new('JcException', ["Action Script Input Unknown Node"]))])])])])]),
            do(send(this, jm_setKeyArray, [send(l_vector, jm_toArrayType, [newarr([send(l_vector, jm_size, [])], null)])]))], [
            throw(new('JcException', ["Action Script Input Node Null"]))]),
        do(send(this, jm_setAllowsChildren, [false])),
        if(and(not(send(this, jm_isPress, [])), not(send(this, jm_isRelease, []))), [
            do(send(this, jm_setNormal, []))], []),
        set(fld(this, f_keyboardActionScriptInputJPanel), new('JcKeyboardActionScriptInputJPanel', [this]))]).

    
jmethod('JcKeyboardActionScriptInput', s, jnew, [],
    [ret(alloc('JcKeyboardActionScriptInput', jinit_JcKeyboardActionScriptInput, [], false))]).

jmethod('JcKeyboardActionScriptInput', i, jinit_JcKeyboardActionScriptInput, [],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptInput', jinit_JcBasicProfileActionScriptInput, [sf('JcKeyboardActionScriptInput', 'NAME')])),
        set(fld(this, f_logUtil_KeyboardActionScriptInput), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_keyArray), arr([scall('JcKeySingletonFactory', jm_getInstance, [sf('JcKeyEvent', 'VK_0')])])),
        if(and(not(send(this, jm_isPress, [])), not(send(this, jm_isRelease, []))), [
            do(send(this, jm_setNormal, []))], []),
        do(send(this, jm_setAllowsChildren, [false])),
        do(send(this, jm_setTime, [120])),
        set(fld(this, f_keyboardActionScriptInputJPanel), new('JcKeyboardActionScriptInputJPanel', [this]))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_getDelayBetweenKeys, [],
    [nop,
        ret(fld(this, f_delayBetweenKeys))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_setDelayBetweenKeys, [l_delayBetweenKeys],
    [nop,
        set(fld(this, f_delayBetweenKeys), l_delayBetweenKeys)]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_isPress, [],
    [nop,
        ret(fld(this, f_press))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_setPress, [l_press],
    [nop,
        set(fld(this, f_press), l_press)]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_isRelease, [],
    [nop,
        ret(fld(this, f_release))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_setRelease, [l_release],
    [nop,
        set(fld(this, f_release), l_release)]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_isNormal, [],
    [nop,
        ret(and(send(this, jm_isRelease, []), send(this, jm_isPress, [])))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_setNormal, [],
    [nop,
        do(send(this, jm_setPress, [true])),
        do(send(this, jm_setRelease, [true]))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_getKeyArray, [],
    [nop,
        ret(fld(this, f_keyArray))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_setKeyArray, [l_keyArray],
    [nop,
        if(ne(l_keyArray, null), [
            do(send(fld(this, f_logUtil_KeyboardActionScriptInput), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(alen(l_keyArray))), this, "setKeyArray"]))], []),
        set(fld(this, f_keyArray), l_keyArray)]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_showDialog, [],
    [nop,
        do(send(send(fld(this, f_keyboardActionScriptInputJPanel), jm_getKeyActionJDialog, []), jm_setVisible, [true]))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_getText, [],
    [nop,
        ret(send(this, jm_getText, [send(this, jm_getKeyArray, [])]))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_setText, [l_text],
    [nop,
        do(send(fld(this, f_logUtil_KeyboardActionScriptInput), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(l_text)), this, "setText"])),
        local(l_integerArray, send(this, jm_integerArrayValue, [l_text])),
        do(send(this, jm_setKeyArray, [l_integerArray]))]).

    
jmethod('JcKeyboardActionScriptInput', s, jm_getText, [l_integerArray],
    [nop,
        local(l_index, 0),
        local(l_stringBuffer, new('JcStringMaker', [])),
        while(cmp(lt, l_index, alen(l_integerArray)), [
            local(l_nextInteger, idx(l_integerArray, l_index)),
            if(scall('JcKeyUtil', jm_isNormallyDisplayed, [l_nextInteger]), [
                do(send(l_stringBuffer, jm_append, [scall('JcKeyEvent', jm_getKeyText, [l_nextInteger])]))], [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("&#"), str(l_nextInteger))), str(";"))]))]),
            do(pre(l_index, i, 1))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_integerArrayValue, [l_text],
    [nop,
        do(send(fld(this, f_logUtil_KeyboardActionScriptInput), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(l_text)), this, "integerArrayValue"])),
        local(l_vector, new('JcBasicArrayListD', [])),
        local(l_index, 0),
        while(cmp(lt, l_index, send(l_text, jm_length, [])), [
            local(l_aChar, send(l_text, jm_charAt, [l_index])),
            if(eq(l_aChar, 38), [
                if(eq(send(l_text, jm_charAt, [bin(i, add, l_index, 1)]), 35), [
                    local(l_endIndex, sendh(l_text, jm_indexOf, [59, bin(i, add, l_index, 1)], ['C', '_'])),
                    if(ne(l_endIndex, neg(i, 1)), [
                        local(l_nextCharString, send(l_text, jm_substring, [bin(i, add, l_index, 2), l_endIndex])),
                        do(send(fld(this, f_logUtil_KeyboardActionScriptInput), jm_putF, [cat(str(cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)), str(" Char String: "))), str(l_nextCharString)), this, "integerArrayValue"])),
                        do(send(l_vector, jm_add, [scall('JcInteger', jm_valueOf, [send(l_nextCharString, jm_substring, [l_index, send(l_nextCharString, jm_length, [])])])])),
                        set(l_index, bin(i, add, bin(i, add, l_index, send(l_nextCharString, jm_length, [])), 3)),
                        continue], [])], [])], []),
            do(send(l_vector, jm_add, [send(scall('JcKeySingletonFactory', jm_getHashtable, []), jm_get, [chs(l_aChar)])])),
            do(pre(l_index, i, 1))]),
        local(l_integerArray, send(l_vector, jm_toArrayType, [newarr([send(l_vector, jm_size, [])], null)])),
        ret(l_integerArray)]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(send(this, jm_getKeyArray, []))), [do(pre(l_index, i, 1))], [
            do(send(l_hashMap, jm_put, [cat(str(sf('JcKeyboardActionScriptInputData', 'KEY')), str(l_index)), str(idx(send(this, jm_getKeyArray, []), l_index))]))]),
        do(send(l_hashMap, jm_put, [sf('JcKeyboardActionScriptInputData', 'DELAY_BETWEEN_KEYS'), str(send(this, jm_getDelayBetweenKeys, []))])),
        do(send(l_hashMap, jm_put, [sf('JcKeyboardActionScriptInputData', 'PRESS'), str(send(this, jm_isPress, []))])),
        do(send(l_hashMap, jm_put, [sf('JcKeyboardActionScriptInputData', 'RELEASE'), str(send(this, jm_isRelease, []))])),
        do(send(fld(this, f_logUtil_KeyboardActionScriptInput), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcBasicProfileActionScriptInput', jm_toXmlNode, [l_document]))], []),
        local(l_node, sup(this, 'JcBasicProfileActionScriptInput', jm_toXmlNode, [l_document])),
        do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcKeyboardActionScriptInputData', 'NAME'), send(this, jm_toHashMap, [])])])),
        ret(l_node)]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_process, [l_frame],
    [nop,
        do(scall('JcKeyboardInputAutomationProcessor', jm_process, [this]))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_log, [],
    [nop,
        do(send(fld(this, f_logUtil_KeyboardActionScriptInput), jm_putF, [send(this, jm_toString, []), this, "log"]))]).

    
jmethod('JcKeyboardActionScriptInput', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcBasicProfileActionScriptInput', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [" Text: "])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getText, [])])),
        do(send(l_stringBuffer, jm_append, [" isPress: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isPress, [])])),
        do(send(l_stringBuffer, jm_append, [" isRelease: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isRelease, [])])),
        do(send(l_stringBuffer, jm_append, [" Between Key Delay: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getDelayBetweenKeys, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

