% Generated Code Do Not Modify

jclass('JcPreGameScrollSelectionTouchButtonsBuilder', 'JcBaseTouchInput', [], [f_logUtil = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcPreGameScrollSelectionTouchButtonsBuilder', s, jclinit, [],
    [nop,
        do(scall('JcBaseTouchInput', jclinit, []))]).

jmethod('JcPreGameScrollSelectionTouchButtonsBuilder', s, jnew, [],
    [ret(alloc('JcPreGameScrollSelectionTouchButtonsBuilder', jinit_JcPreGameScrollSelectionTouchButtonsBuilder, [], false))]).

jmethod('JcPreGameScrollSelectionTouchButtonsBuilder', i, jinit_JcPreGameScrollSelectionTouchButtonsBuilder, [],
    [do(nv(this, 'JcBaseTouchInput', jinit_JcBaseTouchInput, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPreGameScrollSelectionTouchButtonsBuilder', i, jm_getList, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_GET_LIST)])),
            local(l_list, new('JcBasicArrayListD', [])),
            local(l_touchButtonLocationHelper, new('JcTouchButtonLocationHelper', [])),
            local(l_commonButtons, scall('JcCommonButtons', jm_getInstance, [])),
            local(l_basicTouchButtonCellPositionFactory, new('JcBasicTouchButtonCellPositionFactory', [])),
            local(l_LEFT, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_LEFT), scall('JcTouchButtonStrafeLeftResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_TOP_LEFT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            local(l_RIGHT, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_RIGHT), scall('JcTouchButtonStrafeRightResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_TOP_RIGHT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            local(l_START, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_SPECIAL_BUTTON_FIVE), scall('JcTouchButtonStartResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_BOTTOM_RIGHT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            do(send(l_list, jm_add, [l_LEFT])),
            do(send(l_list, jm_add, [l_RIGHT])),
            do(send(l_list, jm_add, [l_START])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_LIST), l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

