% Generated Code Do Not Modify

jclass('JcColorAtActionScriptCondition', 'JcBasicProfileActionScriptCondition', ['JcColorAtActionScriptConditionInterface'], [f_logUtil_ColorAtActionScriptCondition = null, f_colorAtActionScriptConditionJPanel = null, f_point = null, f_colorRangeInterface = null], ['NAME' = null], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcColorAtActionScriptCondition', s, jclinit, [],
    [nop,
        do(scall('JcBasicProfileActionScriptCondition', jclinit, [])),
        set(sf('JcColorAtActionScriptCondition', 'NAME'), "If Color At")]).

    
jmethod('JcColorAtActionScriptCondition', s, jnew, [l_node],
    [ret(alloc('JcColorAtActionScriptCondition', jinit_JcColorAtActionScriptCondition, [l_node], false))]).

jmethod('JcColorAtActionScriptCondition', i, jinit_JcColorAtActionScriptCondition, [l_node],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptCondition', jinit_JcBasicProfileActionScriptCondition, [sf('JcColorAtActionScriptCondition', 'NAME'), l_node])),
        set(fld(this, f_logUtil_ColorAtActionScriptCondition), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_colorRangeInterface), new('JcColorRange', [])),
        set(fld(this, f_point), new('JcPoint', [0, 0])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcColorAtActionScriptConditionData', 'NAME'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_actionNode, null), [
            local(l_nodeList, send(l_actionNode, jm_getChildNodes, [])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_childNode, send(l_nodeList, jm_item, [l_index])),
                if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcColorAtActionScriptConditionData', 'LOCATION_X')]), 0), [
                    local(l_locationX, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    set(fld(fld(this, f_point), f_x), scall('JcInteger', jm_valueOf, [l_locationX]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcColorAtActionScriptConditionData', 'LOCATION_Y')]), 0), [
                    local(l_locationY, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    set(fld(fld(this, f_point), f_y), scall('JcInteger', jm_valueOf, [l_locationY]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcColorAtActionScriptConditionData', 'MIN_RED')]), 0), [
                    local(l_string, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(send(this, jm_getColorRangeInterface, []), jm_setMinRed, [scall('JcInteger', jm_valueOf, [l_string])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcColorAtActionScriptConditionData', 'MAX_RED')]), 0), [
                    local(l_string, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(send(this, jm_getColorRangeInterface, []), jm_setMaxRed, [scall('JcInteger', jm_valueOf, [l_string])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcColorAtActionScriptConditionData', 'MIN_GREEN')]), 0), [
                    local(l_string, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(send(this, jm_getColorRangeInterface, []), jm_setMinGreen, [scall('JcInteger', jm_valueOf, [l_string])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcColorAtActionScriptConditionData', 'MAX_GREEN')]), 0), [
                    local(l_string, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(send(this, jm_getColorRangeInterface, []), jm_setMaxGreen, [scall('JcInteger', jm_valueOf, [l_string])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcColorAtActionScriptConditionData', 'MIN_BLUE')]), 0), [
                    local(l_string, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(send(this, jm_getColorRangeInterface, []), jm_setMinBlue, [scall('JcInteger', jm_valueOf, [l_string])]))], [
                    if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcColorAtActionScriptConditionData', 'MAX_BLUE')]), 0), [
                    local(l_string, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(send(this, jm_getColorRangeInterface, []), jm_setMaxBlue, [scall('JcInteger', jm_valueOf, [l_string])]))], [])])])])])])])])])], [
            throw(new('JcException', ["Color At Action Script Condition Node Null"]))]),
        do(send(this, jm_init, []))]).

    
jmethod('JcColorAtActionScriptCondition', s, jnew, [],
    [ret(alloc('JcColorAtActionScriptCondition', jinit_JcColorAtActionScriptCondition, [], false))]).

jmethod('JcColorAtActionScriptCondition', i, jinit_JcColorAtActionScriptCondition, [],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptCondition', jinit_JcBasicProfileActionScriptCondition, [sf('JcColorAtActionScriptCondition', 'NAME')])),
        set(fld(this, f_logUtil_ColorAtActionScriptCondition), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_colorRangeInterface), new('JcColorRange', [])),
        set(fld(this, f_point), new('JcPoint', [0, 0])),
        do(send(this, jm_init, []))]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_init, [],
    [nop,
        set(fld(this, f_colorAtActionScriptConditionJPanel), new('JcColorAtActionScriptConditionJPanel', [this]))]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_getPoint, [],
    [nop,
        ret(fld(this, f_point))]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_setPoint, [l_point],
    [nop,
        set(fld(this, f_point), l_point)]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_showDialog, [],
    [nop,
        do(send(send(fld(this, f_colorAtActionScriptConditionJPanel), jm_getColorAtActionJDialog, []), jm_setVisible, [true]))]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcColorAtActionScriptConditionData', 'LOCATION_X'), str(fld(send(this, jm_getPoint, []), f_x))])),
        do(send(l_hashMap, jm_put, [sf('JcColorAtActionScriptConditionData', 'LOCATION_Y'), str(fld(send(this, jm_getPoint, []), f_y))])),
        do(send(l_hashMap, jm_put, [sf('JcColorAtActionScriptConditionData', 'MIN_RED'), str(send(send(this, jm_getColorRangeInterface, []), jm_getMinRed, []))])),
        do(send(l_hashMap, jm_put, [sf('JcColorAtActionScriptConditionData', 'MAX_RED'), str(send(send(this, jm_getColorRangeInterface, []), jm_getMaxRed, []))])),
        do(send(l_hashMap, jm_put, [sf('JcColorAtActionScriptConditionData', 'MIN_GREEN'), str(send(send(this, jm_getColorRangeInterface, []), jm_getMinGreen, []))])),
        do(send(l_hashMap, jm_put, [sf('JcColorAtActionScriptConditionData', 'MAX_GREEN'), str(send(send(this, jm_getColorRangeInterface, []), jm_getMaxGreen, []))])),
        do(send(l_hashMap, jm_put, [sf('JcColorAtActionScriptConditionData', 'MIN_BLUE'), str(send(send(this, jm_getColorRangeInterface, []), jm_getMinBlue, []))])),
        do(send(l_hashMap, jm_put, [sf('JcColorAtActionScriptConditionData', 'MAX_BLUE'), str(send(send(this, jm_getColorRangeInterface, []), jm_getMaxBlue, []))])),
        do(send(fld(this, f_logUtil_ColorAtActionScriptCondition), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcBasicProfileActionScriptCondition', jm_toXmlNode, [l_document]))], []),
        local(l_node, sup(this, 'JcBasicProfileActionScriptCondition', jm_toXmlNode, [l_document])),
        do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcColorAtActionScriptConditionData', 'NAME'), send(this, jm_toHashMap, [])])])),
        ret(l_node)]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_shouldProcess, [l_frame],
    [nop,
        local(l_capturedBufferedImageCacheable, send(scall('JcCapturedBufferedImagesCacheSingleton', jm_getInstance, []), jm_get, [l_frame])),
        local(l_bufferedImage, send(l_capturedBufferedImageCacheable, jm_getBufferedImage, [])),
        local(l_automaticCacheInterface, scall('JcColorCacheFactory', jm_getInstance, [])),
        local(l_colorInteger, send(l_bufferedImage, jm_getRGB, [fld(send(this, jm_getPoint, []), f_x), fld(send(this, jm_getPoint, []), f_y)])),
        local(l_colorCacheable, send(l_automaticCacheInterface, jm_get, [l_colorInteger])),
        local(l_color, send(l_colorCacheable, jm_getColor, [])),
        if(send(fld(this, f_colorRangeInterface), jm_isInRange, [l_color]), [
            ret(sup(this, 'JcBasicProfileActionScriptCondition', jm_shouldProcess, [l_frame]))], []),
        ret(false)]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_log, [],
    [nop,
        local(l_message, send(send(send(send(send(new('JcStringMaker', []), jm_append, ["getPoint(): "]), jm_append, [send(send(this, jm_getPoint, []), jm_toString, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]), jm_append, [send(send(this, jm_getColorRangeInterface, []), jm_toString, [])]), jm_toString, [])),
        do(send(fld(this, f_logUtil_ColorAtActionScriptCondition), jm_putF, [l_message, this, "log"]))]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_getColorRangeInterface, [],
    [nop,
        ret(fld(this, f_colorRangeInterface))]).

    
jmethod('JcColorAtActionScriptCondition', i, jm_setColorRangeInterface, [l_colorRangeInterface],
    [nop,
        set(fld(this, f_colorRangeInterface), l_colorRangeInterface)]).

