% Generated Code Do Not Modify

jclass('JcMultiSelectPaintable', 'JcSelectionHudPaintable', [], [f_rootNameList = null, f_totalCharArray = null, f_rootNamesString = null, f_TOTAL = null, f_backgroundColor_MultiSelectPaintable = 0, f_totalWidth = 0, f_textLine2Y = 0], [], 'org.allbinary.game.layer', class).

jmethod('JcMultiSelectPaintable', s, jclinit, [],
    [nop,
        do(scall('JcSelectionHudPaintable', jclinit, []))]).

    
jmethod('JcMultiSelectPaintable', s, jnew, [],
    [ret(alloc('JcMultiSelectPaintable', jinit_JcMultiSelectPaintable, [], false))]).

jmethod('JcMultiSelectPaintable', i, jinit_JcMultiSelectPaintable, [],
    [nop,
        do(nv(this, 'JcSelectionHudPaintable', jinit_JcSelectionHudPaintable, [])),
        set(fld(this, f_rootNameList), new('JcBasicArrayListD', [])),
        set(fld(this, f_totalCharArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_CHAR_ARRAY)),
        set(fld(this, f_rootNamesString), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_TOTAL), "Total Selected: "),
        set(fld(this, f_backgroundColor_MultiSelectPaintable), send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_GREY), jm_intValue, []))]).

    
jmethod('JcMultiSelectPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics])),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_totalWidth), send(l_font, jm_stringWidth, [fld(this, f_TOTAL)])),
        set(fld(this, f_textLine2Y), bin(i, add, fld(this, f_y), send(l_font, jm_getHeight, [])))]).

    
jmethod('JcMultiSelectPaintable', i, jm_update, [l_list],
    [nop,
        do(send(this, jm_clear, [])),
        local(l_size, send(l_list, jm_size, [])),
        set(fld(this, f_totalCharArray), send(send(this, jm_getPrimitiveLongUtil, []), jm_getCharArray, [l_size])),
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_rtsLayer, send(l_list, jm_get, [l_index])),
            if(not(send(fld(this, f_rootNameList), jm_contains, [send(l_rtsLayer, jm_getRootName, [])])), [
                do(send(fld(this, f_rootNameList), jm_add, [send(l_rtsLayer, jm_getRootName, [])]))], [])]),
        local(l_COMMA_SEP, fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)),
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_index, bin(i, sub, send(fld(this, f_rootNameList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_rootName, send(fld(this, f_rootNameList), jm_get, [l_index])),
            do(send(l_stringBuffer, jm_append, [l_rootName])),
            if(ne(l_index, 0), [
                do(send(l_stringBuffer, jm_append, [l_COMMA_SEP]))], [])]),
        set(fld(this, f_rootNamesString), send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcMultiSelectPaintable', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_rootNameList), jm_clear, []))]).

    
jmethod('JcMultiSelectPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics]))], []),
        do(send(l_graphics, jm_setColor, [fld(this, f_backgroundColor_MultiSelectPaintable)])),
        do(send(l_graphics, jm_drawRect, [send(this, jm_getX, []), fld(this, f_y), send(this, jm_getWidth, []), send(this, jm_getHeight, [])])),
        do(send(l_graphics, jm_setColor, [send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_drawString, [fld(this, f_TOTAL), fld(this, f_textX), fld(this, f_y), 0])),
        do(send(l_graphics, jm_drawChars, [fld(this, f_totalCharArray), 0, send(send(this, jm_getPrimitiveLongUtil, []), jm_getCurrentTotalDigits, []), bin(i, add, fld(this, f_textX), fld(this, f_totalWidth)), fld(this, f_y), 0])),
        do(send(l_graphics, jm_drawString, [fld(this, f_rootNamesString), fld(this, f_textX), fld(this, f_textLine2Y), 0]))]).

