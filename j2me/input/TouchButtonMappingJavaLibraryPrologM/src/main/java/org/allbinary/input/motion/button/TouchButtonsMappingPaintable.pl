% Generated Code Do Not Modify

jclass('JcTouchButtonsMappingPaintable', 'JcPaintable', [], [f_logUtil = null, f_foregroundColor = 0, f_paintableTable = null, f_touchButtonLocationHelper = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonsMappingPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcTouchButtonsMappingPaintable', s, jnew, [l_basicColor],
    [ret(alloc('JcTouchButtonsMappingPaintable', jinit_JcTouchButtonsMappingPaintable, [l_basicColor], false))]).

jmethod('JcTouchButtonsMappingPaintable', i, jinit_JcTouchButtonsMappingPaintable, [l_basicColor],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_paintableTable), newarr([0, 0], null)),
        set(fld(this, f_touchButtonLocationHelper), new('JcTouchButtonLocationHelper', [])),
        set(fld(this, f_foregroundColor), send(l_basicColor, jm_intValue, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcTouchButtonsMappingPaintable', i, jm_init, [],
    [nop,
        try([
            set(fld(this, f_paintableTable), send(this, jm_createPaintableTable, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "updateRectangle", l_e]))])], none)]).

    
jmethod('JcTouchButtonsMappingPaintable', i, jm_createPaintableTable, [],
    [nop,
        local(l_totalColumns, send(fld(this, f_touchButtonLocationHelper), jm_getTotalColumns, [])),
        local(l_totalRows, send(fld(this, f_touchButtonLocationHelper), jm_getTotalRows, [])),
        local(l_paintableTable, newarr([l_totalColumns, l_totalRows], null)),
        local(l_cellPositionFactory, scall('JcCellPositionFactory', jm_getInstance, [])),
        local(l_commonButtons, scall('JcCommonButtons', jm_getInstance, [])),
        for([local(l_index, bin(i, sub, l_totalColumns, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            for([local(l_rowIndex, bin(i, sub, l_totalRows, 1))], cmp(ge, l_rowIndex, 0), [do(pre(l_rowIndex, i, -1))], [
                set(idx(idx(fld(this, f_paintableTable), l_index), l_rowIndex), scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_NONE), scall('JcTouchButtonBlankResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), send(l_cellPositionFactory, jm_getInstanceColRow, [l_index, l_rowIndex]), send(fld(this, f_touchButtonLocationHelper), jm_getColumnsRemainderHalf, []), send(fld(this, f_touchButtonLocationHelper), jm_getRowsRemainderHalf, [])]))])]),
        ret(l_paintableTable)]).

    
jmethod('JcTouchButtonsMappingPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        local(l_totalColumns, send(fld(this, f_touchButtonLocationHelper), jm_getTotalColumns, [])),
        local(l_totalRows, send(fld(this, f_touchButtonLocationHelper), jm_getTotalRows, [])),
        for([local(l_index, bin(i, sub, l_totalColumns, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            for([local(l_rowIndex, bin(i, sub, l_totalRows, 1))], cmp(ge, l_rowIndex, 0), [do(pre(l_rowIndex, i, -1))], [
                do(send(idx(idx(fld(this, f_paintableTable), l_index), l_rowIndex), jm_paint, [l_graphics]))])])]).

