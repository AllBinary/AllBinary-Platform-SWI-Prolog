% Generated Code Do Not Modify

jclass('JcBasicTouchButtonCellPositionFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_TOP_RIGHT = null, f_TOP_LEFT = null, f_SECOND_FROM_TOP_LEFT = null, f_SECOND_FROM_TOP_RIGHT = null, f_TOP_SECOND_FROM_LEFT = null, f_TOP_SECOND_FROM_RIGHT = null, f_BOTTOM_RIGHT = null, f_BOTTOM_SECOND_FROM_RIGHT = null, f_SECOND_FROM_BOTTOM_RIGHT = null, f_THIRD_FROM_BOTTOM_RIGHT = null, f_FOURTH_FROM_BOTTOM_RIGHT = null, f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = null, f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = null, f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = null, f_BOTTOM_THIRD_FROM_RIGHT = null, f_BOTTOM_FOURTH_FROM_RIGHT = null, f_BOTTOM_SECOND_FROM_LEFT = null, f_SECOND_FROM_BOTTOM_LEFT = null, f_THIRD_FROM_BOTTOM_LEFT = null, f_BOTTOM_LEFT = null, f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcBasicTouchButtonCellPositionFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicTouchButtonCellPositionFactory', s, jnew, [],
    [ret(alloc('JcBasicTouchButtonCellPositionFactory', jinit_JcBasicTouchButtonCellPositionFactory, [], false))]).

jmethod('JcBasicTouchButtonCellPositionFactory', i, jinit_JcBasicTouchButtonCellPositionFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_touchButtonLocationHelper, new('JcTouchButtonLocationHelper', [])),
        local(l_cellPositionFactory, scall('JcCellPositionFactory', jm_getInstance, [])),
        do(send(l_cellPositionFactory, jm_init, [send(l_touchButtonLocationHelper, jm_getTotalColumns, []), send(l_touchButtonLocationHelper, jm_getTotalRows, [])])),
        set(fld(this, f_TOP_LEFT), send(l_cellPositionFactory, jm_getInstanceColRow, [0, 0])),
        set(fld(this, f_TOP_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 1), 0])),
        set(fld(this, f_BOTTOM_LEFT), send(l_cellPositionFactory, jm_getInstanceColRow, [0, bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 1)])),
        set(fld(this, f_BOTTOM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 1), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 1)])),
        set(fld(this, f_BOTTOM_SECOND_FROM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 2), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 1)])),
        set(fld(this, f_SECOND_FROM_BOTTOM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 1), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 2)])),
        set(fld(this, f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 2), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 2)])),
        set(fld(this, f_BOTTOM_SECOND_FROM_LEFT), send(l_cellPositionFactory, jm_getInstanceColRow, [1, bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 1)])),
        set(fld(this, f_SECOND_FROM_BOTTOM_LEFT), send(l_cellPositionFactory, jm_getInstanceColRow, [0, bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 2)])),
        set(fld(this, f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT), send(l_cellPositionFactory, jm_getInstanceColRow, [1, bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 2)])),
        if(cmp(gt, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 2), [
            set(fld(this, f_SECOND_FROM_TOP_LEFT), send(l_cellPositionFactory, jm_getInstanceColRow, [0, 1])),
            set(fld(this, f_SECOND_FROM_TOP_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 1), 1]))], [
            set(fld(this, f_SECOND_FROM_TOP_LEFT), fld(l_cellPositionFactory, f_NONE)),
            set(fld(this, f_SECOND_FROM_TOP_RIGHT), fld(l_cellPositionFactory, f_NONE))]),
        if(cmp(ge, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 4), [
            set(fld(this, f_THIRD_FROM_BOTTOM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 1), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 3)])),
            set(fld(this, f_FOURTH_FROM_BOTTOM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 1), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 4)])),
            set(fld(this, f_THIRD_FROM_BOTTOM_LEFT), send(l_cellPositionFactory, jm_getInstanceColRow, [0, bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 3)]))], [
            set(fld(this, f_THIRD_FROM_BOTTOM_RIGHT), fld(l_cellPositionFactory, f_NONE)),
            set(fld(this, f_FOURTH_FROM_BOTTOM_RIGHT), fld(l_cellPositionFactory, f_NONE)),
            set(fld(this, f_THIRD_FROM_BOTTOM_LEFT), fld(l_cellPositionFactory, f_NONE))]),
        if(cmp(ge, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 4), [
            set(fld(this, f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 3), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 2)])),
            set(fld(this, f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 4), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 2)])),
            set(fld(this, f_BOTTOM_THIRD_FROM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 3), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 1)])),
            set(fld(this, f_BOTTOM_FOURTH_FROM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 4), bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalRows, []), 1)])),
            set(fld(this, f_TOP_SECOND_FROM_LEFT), send(l_cellPositionFactory, jm_getInstanceColRow, [1, 0])),
            set(fld(this, f_TOP_SECOND_FROM_RIGHT), send(l_cellPositionFactory, jm_getInstanceColRow, [bin(i, sub, send(l_touchButtonLocationHelper, jm_getTotalColumns, []), 2), 0]))], [
            set(fld(this, f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT), fld(l_cellPositionFactory, f_NONE)),
            set(fld(this, f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT), fld(l_cellPositionFactory, f_NONE)),
            set(fld(this, f_BOTTOM_THIRD_FROM_RIGHT), fld(l_cellPositionFactory, f_NONE)),
            set(fld(this, f_BOTTOM_FOURTH_FROM_RIGHT), fld(l_cellPositionFactory, f_NONE)),
            set(fld(this, f_TOP_SECOND_FROM_LEFT), fld(l_cellPositionFactory, f_NONE)),
            set(fld(this, f_TOP_SECOND_FROM_RIGHT), fld(l_cellPositionFactory, f_NONE))])]).

