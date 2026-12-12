% Generated Code Do Not Modify

jclass('JcMouseActionScriptInput', 'JcBasicProfileActionScriptInput', ['JcMouseActionScriptInputInterface'], [f_logUtil_MouseActionScriptInput = null, f_point = null, f_buttons = 0, f_mouseActionScriptInputJPanel = null], ['NAME' = null], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcMouseActionScriptInput', s, jclinit, [],
    [nop,
        do(scall('JcBasicProfileActionScriptInput', jclinit, [])),
        set(sf('JcMouseActionScriptInput', 'NAME'), "Mouse")]).

    
jmethod('JcMouseActionScriptInput', s, jnew, [l_node],
    [ret(alloc('JcMouseActionScriptInput', jinit_JcMouseActionScriptInput, [l_node], false))]).

jmethod('JcMouseActionScriptInput', i, jinit_JcMouseActionScriptInput, [l_node],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptInput', jinit_JcBasicProfileActionScriptInput, [sf('JcMouseActionScriptInput', 'NAME'), l_node])),
        set(fld(this, f_logUtil_MouseActionScriptInput), scall('JcLogUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil_MouseActionScriptInput), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_point), new('JcPoint', [])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcMouseActionScriptInputData', 'NAME'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_actionNode, null), [
            local(l_nodeList, send(l_actionNode, jm_getChildNodes, [])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_childNode, send(l_nodeList, jm_item, [l_index])),
                if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcMouseActionScriptInputData', 'BUTTONS')]), 0), [
                    local(l_buttons, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(this, jm_setButtonClicks, [send(scall('JcInteger', jm_valueOf, [l_buttons]), jm_intValue, [])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcMouseActionScriptInputData', 'MOVE')]), 0), [
                    local(l_mouseXNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcMouseActionScriptInputData', 'MOVE_X'), send(l_childNode, jm_getChildNodes, [])])),
                    local(l_mouseXString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_mouseXNode])),
                    local(l_mouseXInteger, scall('JcInteger', jm_valueOf, [l_mouseXString])),
                    local(l_mouseYNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcMouseActionScriptInputData', 'MOVE_Y'), send(l_childNode, jm_getChildNodes, [])])),
                    local(l_mouseYString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_mouseYNode])),
                    local(l_mouseYInteger, scall('JcInteger', jm_valueOf, [l_mouseYString])),
                    local(l_newPoint, new('JcPoint', [send(l_mouseXInteger, jm_intValue, []), send(l_mouseYInteger, jm_intValue, [])])),
                    do(send(this, jm_setPoint, [l_newPoint]))], [
                    throw(new('JcException', ["Action Script Input Unknown Node"]))])])])], [
            throw(new('JcException', ["Action Script Input Node Null"]))]),
        do(send(this, jm_setAllowsChildren, [false])),
        set(fld(this, f_mouseActionScriptInputJPanel), new('JcMouseActionScriptInputJPanel', [this]))]).

    
jmethod('JcMouseActionScriptInput', s, jnew, [],
    [ret(alloc('JcMouseActionScriptInput', jinit_JcMouseActionScriptInput, [], false))]).

jmethod('JcMouseActionScriptInput', i, jinit_JcMouseActionScriptInput, [],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptInput', jinit_JcBasicProfileActionScriptInput, [sf('JcMouseActionScriptInput', 'NAME')])),
        set(fld(this, f_logUtil_MouseActionScriptInput), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_point), new('JcPoint', [])),
        do(send(this, jm_setAllowsChildren, [false])),
        set(fld(this, f_mouseActionScriptInputJPanel), new('JcMouseActionScriptInputJPanel', [this]))]).

    
jmethod('JcMouseActionScriptInput', i, jm_setPoint, [l_point],
    [nop,
        set(fld(this, f_point), l_point)]).

    
jmethod('JcMouseActionScriptInput', i, jm_getPoint, [],
    [nop,
        ret(fld(this, f_point))]).

    
jmethod('JcMouseActionScriptInput', i, jm_getButtonClicks, [],
    [nop,
        ret(fld(this, f_buttons))]).

    
jmethod('JcMouseActionScriptInput', i, jm_setButtonClicks, [l_buttons],
    [nop,
        set(fld(this, f_buttons), l_buttons)]).

    
jmethod('JcMouseActionScriptInput', i, jm_showDialog, [],
    [nop,
        do(send(send(fld(this, f_mouseActionScriptInputJPanel), jm_getMouseActionJDialog, []), jm_setVisible, [true]))]).

    
jmethod('JcMouseActionScriptInput', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcMouseActionScriptInputData', 'BUTTONS'), str(send(this, jm_getButtonClicks, []))])),
        do(send(fld(this, f_logUtil_MouseActionScriptInput), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcMouseActionScriptInput', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcBasicProfileActionScriptInput', jm_toXmlNode, [l_document]))], []),
        local(l_node, sup(this, 'JcBasicProfileActionScriptInput', jm_toXmlNode, [l_document])),
        local(l_mouseNode, scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcMouseActionScriptInputData', 'NAME'), send(this, jm_toHashMap, [])])),
        do(send(l_node, jm_appendChild, [l_mouseNode])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcMouseActionScriptInputData', 'MOVE_X'), str(fld(send(this, jm_getPoint, []), f_x))])),
        do(send(l_hashMap, jm_put, [sf('JcMouseActionScriptInputData', 'MOVE_Y'), str(fld(send(this, jm_getPoint, []), f_y))])),
        do(send(l_mouseNode, jm_appendChild, [scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcMouseActionScriptInputData', 'MOVE'), l_hashMap])])),
        ret(l_node)]).

    
jmethod('JcMouseActionScriptInput', i, jm_process, [l_frame],
    [nop,
        do(scall('JcMouseInputAutomationProcessor', jm_process, [this]))]).

    
jmethod('JcMouseActionScriptInput', i, jm_log, [],
    [nop,
        local(l_buttonStringBuffer, new('JcStringMaker', [])),
        do(send(l_buttonStringBuffer, jm_append, ["1: "])),
        local(l_booleanFactory, scall('JcBooleanFactory', jm_getInstance, [])),
        if(ne(bin(i, and, send(this, jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON1_MASK')), 0), [
            do(send(l_buttonStringBuffer, jm_append, [fld(l_booleanFactory, f_TRUE_STRING)]))], [
            do(send(l_buttonStringBuffer, jm_append, [fld(l_booleanFactory, f_FALSE_STRING)]))]),
        do(send(l_buttonStringBuffer, jm_append, [" 2: "])),
        if(ne(bin(i, and, send(this, jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON2_MASK')), 0), [
            do(send(l_buttonStringBuffer, jm_append, [fld(l_booleanFactory, f_TRUE_STRING)]))], [
            do(send(l_buttonStringBuffer, jm_append, [fld(l_booleanFactory, f_FALSE_STRING)]))]),
        do(send(l_buttonStringBuffer, jm_append, [" 3: "])),
        if(ne(bin(i, and, send(this, jm_getButtonClicks, []), sf('JcInputEvent', 'BUTTON3_MASK')), 0), [
            do(send(l_buttonStringBuffer, jm_append, [fld(l_booleanFactory, f_TRUE_STRING)]))], [
            do(send(l_buttonStringBuffer, jm_append, [fld(l_booleanFactory, f_FALSE_STRING)]))]),
        do(send(fld(this, f_logUtil_MouseActionScriptInput), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str("Input Type: "), str(send(send(this, jm_getInputRobotInterface, []), jm_getName, [])))), str(" Point: "))), str(send(this, jm_getPoint, [])))), str(" Buttons Clicked: "))), str(send(l_buttonStringBuffer, jm_toString, []))), this, "log"]))]).

