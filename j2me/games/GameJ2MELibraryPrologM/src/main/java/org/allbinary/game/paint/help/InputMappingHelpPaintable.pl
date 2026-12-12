% Generated Code Do Not Modify

jclass('JcInputMappingHelpPaintable', 'JcHelpPaintable', [], [f_logUtil = null, f_commonStrings = null, f_commonSeps = null, f_stringUtil = null, f_basicColorFactory = null, f_NONE = null, f_EMPTY_STRING = null, f_gameInputMappingArray = null, f_keyMappingArray = null, f_actionBasicColor = null, f_inputBasicColorArray = null, f_selectedBasicColor = null, f_updateMyFontProperties = null], ['AND' = null, 'SEP' = null, 'MORE_THAN_TWO_IN_LIST_AND' = null], 'org.allbinary.game.paint.help', class).

jmethod('JcInputMappingHelpPaintable', s, jclinit, [],
    [nop,
        do(scall('JcHelpPaintable', jclinit, [])),
        set(sf('JcInputMappingHelpPaintable', 'AND'), " and "),
        set(sf('JcInputMappingHelpPaintable', 'SEP'), ", "),
        set(sf('JcInputMappingHelpPaintable', 'MORE_THAN_TWO_IN_LIST_AND'), ", and ")]).

    
jmethod('JcInputMappingHelpPaintable', s, jnew, [l_gameInputMappingArray, l_backgroundBasicColor, l_basicColor],
    [ret(alloc('JcInputMappingHelpPaintable', jinit_JcInputMappingHelpPaintable, [l_gameInputMappingArray, l_backgroundBasicColor, l_basicColor], false))]).

jmethod('JcInputMappingHelpPaintable', i, jinit_JcInputMappingHelpPaintable, [l_gameInputMappingArray, l_backgroundBasicColor, l_basicColor],
    [nop,
        do(nv(this, 'JcHelpPaintable', jinit_JcHelpPaintable, ["Input Mapping", l_backgroundBasicColor, l_basicColor])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_NONE), fld(scall('JcGameKeyFactory', jm_getInstance, []), f_NONE)),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_keyMappingArray), newarr([0], null)),
        set(fld(this, f_actionBasicColor), fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ZERO_ARRAY)),
        set(fld(this, f_inputBasicColorArray), newarr([0, 0], null)),
        set(fld(this, f_updateMyFontProperties), new('JcUpdateMyFontProperties', [])),
        set(fld(this, f_gameInputMappingArray), l_gameInputMappingArray),
        do(send(this, jm_update, [fld(this, f_NONE), fld(this, f_NONE)])),
        if(or(eq(l_backgroundBasicColor, fld(fld(this, f_basicColorFactory), f_WHITE)), eq(l_basicColor, fld(fld(this, f_basicColorFactory), f_WHITE))), [
            set(fld(this, f_selectedBasicColor), fld(fld(this, f_basicColorFactory), f_RED))], [
            set(fld(this, f_selectedBasicColor), fld(fld(this, f_basicColorFactory), f_WHITE))])]).

    
jmethod('JcInputMappingHelpPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcHelpPaintable', jm_updateMeasurement, [l_graphics]))], []),
        local(l_font, send(l_graphics, jm_getFont, [])),
        local(l_updateMyFontProperties, new('JcUpdateMyFontProperties', [])),
        set(fld(l_updateMyFontProperties, f_charHeight), send(l_font, jm_getHeight, [])),
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_inputInfo, fld(this, f_inputInfo)),
        local(l_size, alen(l_inputInfo)),
        set(fld(l_updateMyFontProperties, f_actionStringArray), newarr([l_size], null)),
        set(fld(l_updateMyFontProperties, f_keymappingBeginWidthArray), newarr([l_size], 0)),
        set(fld(l_updateMyFontProperties, f_actionStringDeltaXArray), newarr([l_size], 0)),
        set(fld(l_updateMyFontProperties, f_inputDeltaXArray), newarr([l_size, 0], 0)),
        set(fld(l_updateMyFontProperties, f_sepArray), newarr([l_size, 0], null)),
        set(fld(l_updateMyFontProperties, f_sepWidthArray), newarr([l_size, 0], 0)),
        local(l_list, null),
        local(l_keyMappings, null),
        local(l_actionString, null),
        local(l_input, null),
        local(l_size2, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_list, idx(fld(this, f_keyMappingArray), l_index)),
            set(l_keyMappings, send(this, jm_get, [l_list])),
            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
            set(l_actionString, send(send(send(send(send(l_stringMaker, jm_append, [idx(l_inputInfo, l_index)]), jm_append, [fld(fld(this, f_commonSeps), f_COLON)]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_toString, [])),
            set(idx(fld(l_updateMyFontProperties, f_actionStringArray), l_index), l_actionString),
            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
            set(idx(fld(l_updateMyFontProperties, f_keymappingBeginWidthArray), l_index), bin(i, shr, send(l_font, jm_stringWidth, [send(send(send(l_stringMaker, jm_append, [idx(fld(l_updateMyFontProperties, f_actionStringArray), l_index)]), jm_append, [l_keyMappings]), jm_toString, [])]), 1)),
            set(idx(fld(l_updateMyFontProperties, f_actionStringDeltaXArray), l_index), send(l_font, jm_stringWidth, [l_actionString])),
            set(l_size2, send(l_list, jm_size, [])),
            set(idx(fld(l_updateMyFontProperties, f_inputDeltaXArray), l_index), newarr([l_size2], 0)),
            set(idx(fld(l_updateMyFontProperties, f_sepArray), l_index), newarr([l_size2], null)),
            set(idx(fld(l_updateMyFontProperties, f_sepWidthArray), l_index), newarr([l_size2], 0)),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [do(pre(l_index2, i, 1))], [
                set(l_input, idx(fld(l_list, f_objectArray), l_index2)),
                set(idx(idx(fld(l_updateMyFontProperties, f_inputDeltaXArray), l_index), l_index2), send(l_font, jm_stringWidth, [send(l_input, jm_getName, [])])),
                set(idx(idx(fld(l_updateMyFontProperties, f_sepArray), l_index), l_index2), fld(this, f_EMPTY_STRING)),
                if(cmp(lt, bin(i, add, l_index2, 1), send(l_list, jm_size, [])), [
                    if(eq(send(l_list, jm_size, []), 2), [
                        set(idx(idx(fld(l_updateMyFontProperties, f_sepArray), l_index), l_index2), sf('JcInputMappingHelpPaintable', 'AND'))], [
                        if(eq(bin(i, add, l_index2, 2), send(l_list, jm_size, [])), [
                            set(idx(idx(fld(l_updateMyFontProperties, f_sepArray), l_index), l_index2), sf('JcInputMappingHelpPaintable', 'MORE_THAN_TWO_IN_LIST_AND'))], [
                            set(idx(idx(fld(l_updateMyFontProperties, f_sepArray), l_index), l_index2), sf('JcInputMappingHelpPaintable', 'SEP'))])])], []),
                if(ne(idx(idx(fld(l_updateMyFontProperties, f_sepArray), l_index), l_index2), fld(this, f_EMPTY_STRING)), [
                    set(idx(idx(fld(l_updateMyFontProperties, f_sepWidthArray), l_index), l_index2), send(l_font, jm_stringWidth, [idx(idx(fld(l_updateMyFontProperties, f_sepArray), l_index), l_index2)]))], [])])]),
        set(fld(this, f_updateMyFontProperties), l_updateMyFontProperties),
        do(sup(this, 'JcHelpPaintable', jm_updateMeasurement, [l_graphics]))]).

    
jmethod('JcInputMappingHelpPaintable', i, jm_update, [l_selectedGameKey, l_selectedInput],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(l_stringMaker, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, ["selected GameKey: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_selectedGameKey])]), jm_append, [" Input: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_selectedInput])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
        local(l_gameKeyMapping, send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, [])),
        local(l_size, alen(fld(this, f_gameInputMappingArray))),
        local(l_keyInfo, newarr([l_size], null)),
        local(l_keyMappingArray, newarr([l_size], null)),
        local(l_actionBasicColor, newarr([l_size], null)),
        local(l_inputBasicColorArray, newarr([l_size], null)),
        local(l_gameInputMapping, null),
        local(l_gameKey, null),
        local(l_list, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_gameInputMapping, idx(fld(this, f_gameInputMappingArray), l_index)),
            set(l_gameKey, send(l_gameInputMapping, jm_getGameKey, [])),
            set(l_list, send(send(l_gameKeyMapping, jm_getInputMapping, []), jm_getMappedInput, [l_gameKey])),
            local(l_size2, send(l_list, jm_size, [])),
            set(idx(l_inputBasicColorArray, l_index), newarr([l_size2], null)),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [do(pre(l_index2, i, 1))], [
                set(idx(idx(l_inputBasicColorArray, l_index), l_index2), fld(this, f_basicColor))]),
            if(eq(l_gameKey, l_selectedGameKey), [
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, ["Found: selected GameKey: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_selectedGameKey])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                set(idx(l_actionBasicColor, l_index), fld(this, f_selectedBasicColor)),
                local(l_indexOfSelectedInput, send(l_list, jm_indexOf, [l_selectedInput])),
                if(cmp(ge, l_indexOfSelectedInput, 0), [
                    do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, ["Found: selected Input: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_selectedInput])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                    set(idx(idx(l_inputBasicColorArray, l_index), l_indexOfSelectedInput), fld(this, f_selectedBasicColor))], [])], [
                set(idx(l_actionBasicColor, l_index), fld(this, f_basicColor))]),
            set(idx(l_keyInfo, l_index), send(l_gameInputMapping, jm_getName, [])),
            set(idx(l_keyMappingArray, l_index), l_list)]),
        set(fld(this, f_keyMappingArray), l_keyMappingArray),
        set(fld(this, f_actionBasicColor), l_actionBasicColor),
        set(fld(this, f_inputBasicColorArray), l_inputBasicColorArray),
        do(sup(this, 'JcHelpPaintable', jm_setInputInfoP, [l_keyInfo])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcInputMappingHelpPaintable', i, jm_get, [l_keyList],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_key, null),
        local(l_size, send(l_keyList, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_key, idx(fld(l_keyList, f_objectArray), l_index)),
            do(send(l_stringBuffer, jm_append, [send(l_key, jm_getName, [])])),
            if(cmp(lt, bin(i, add, l_index, 1), send(l_keyList, jm_size, [])), [
                if(eq(send(l_keyList, jm_size, []), 2), [
                    do(send(l_stringBuffer, jm_append, [sf('JcInputMappingHelpPaintable', 'AND')]))], [
                    if(eq(bin(i, add, l_index, 2), send(l_keyList, jm_size, [])), [
                        do(send(l_stringBuffer, jm_append, [sf('JcInputMappingHelpPaintable', 'MORE_THAN_TWO_IN_LIST_AND')]))], [
                        do(send(l_stringBuffer, jm_append, [sf('JcInputMappingHelpPaintable', 'SEP')]))])])], [])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcInputMappingHelpPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcHelpPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_halfWidth, send(fld(this, f_displayInfo), jm_getLastHalfWidth, [])),
        do(send(l_graphics, jm_setColor, [send(fld(this, f_basicColor), jm_intValue, [])])),
        do(send(l_graphics, jm_drawString, [fld(this, f_title), bin(i, sub, l_halfWidth, fld(this, f_titleBeginWidth)), fld(fld(this, f_updateMyFontProperties), f_charHeight), fld(this, f_anchor)])),
        local(l_inputInfo, fld(this, f_inputInfo)),
        local(l_size, alen(l_inputInfo)),
        local(l_y, 0),
        local(l_deltaX, 0),
        local(l_size2, 0),
        local(l_actionString, null),
        local(l_input, null),
        local(l_list, null),
        local(l_sep, null),
        local(l_beginWidth, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_y, bin(i, mul, bin(i, add, l_index, 3), fld(fld(this, f_updateMyFontProperties), f_charHeight))),
            set(l_deltaX, 0),
            set(l_list, idx(fld(this, f_keyMappingArray), l_index)),
            set(l_size2, send(l_list, jm_size, [])),
            set(l_beginWidth, idx(fld(fld(this, f_updateMyFontProperties), f_keymappingBeginWidthArray), l_index)),
            do(send(l_graphics, jm_setColor, [send(idx(fld(this, f_actionBasicColor), l_index), jm_intValue, [])])),
            set(l_actionString, idx(fld(fld(this, f_updateMyFontProperties), f_actionStringArray), l_index)),
            do(send(l_graphics, jm_drawString, [l_actionString, bin(i, add, bin(i, sub, l_halfWidth, l_beginWidth), l_deltaX), l_y, fld(this, f_anchor)])),
            set(l_deltaX, bin(i, add, l_deltaX, idx(fld(fld(this, f_updateMyFontProperties), f_actionStringDeltaXArray), l_index))),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [do(pre(l_index2, i, 1))], [
                set(l_input, idx(fld(l_list, f_objectArray), l_index2)),
                do(send(l_graphics, jm_setColor, [send(idx(idx(fld(this, f_inputBasicColorArray), l_index), l_index2), jm_intValue, [])])),
                do(send(l_graphics, jm_drawString, [send(l_input, jm_getName, []), bin(i, add, bin(i, sub, l_halfWidth, l_beginWidth), l_deltaX), l_y, fld(this, f_anchor)])),
                set(l_deltaX, bin(i, add, l_deltaX, idx(idx(fld(fld(this, f_updateMyFontProperties), f_inputDeltaXArray), l_index), l_index2))),
                set(l_sep, idx(idx(fld(fld(this, f_updateMyFontProperties), f_sepArray), l_index), l_index2)),
                do(send(l_graphics, jm_setColor, [send(fld(this, f_basicColor), jm_intValue, [])])),
                do(send(l_graphics, jm_drawString, [l_sep, bin(i, add, bin(i, sub, l_halfWidth, l_beginWidth), l_deltaX), l_y, fld(this, f_anchor)])),
                set(l_deltaX, bin(i, add, l_deltaX, idx(idx(fld(fld(this, f_updateMyFontProperties), f_sepWidthArray), l_index), l_index2)))])])]).

