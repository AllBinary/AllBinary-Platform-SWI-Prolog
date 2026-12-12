% Generated Code Do Not Modify

jclass('JcBasicTouchButtonsBuilder', 'JcBaseTouchInput', [], [f_logUtil = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcBasicTouchButtonsBuilder', s, jclinit, [],
    [nop,
        do(scall('JcBaseTouchInput', jclinit, []))]).

jmethod('JcBasicTouchButtonsBuilder', s, jnew, [],
    [ret(alloc('JcBasicTouchButtonsBuilder', jinit_JcBasicTouchButtonsBuilder, [], false))]).

jmethod('JcBasicTouchButtonsBuilder', i, jinit_JcBasicTouchButtonsBuilder, [],
    [do(nv(this, 'JcBaseTouchInput', jinit_JcBaseTouchInput, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicTouchButtonsBuilder', i, jm_getList, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            local(l_list, new('JcBasicArrayListD', [])),
            local(l_commonButtons, scall('JcCommonButtons', jm_getInstance, [])),
            local(l_touchButtonLocationHelper, new('JcTouchButtonLocationHelper', [])),
            local(l_basicTouchButtonCellPositionFactory, new('JcBasicTouchButtonCellPositionFactory', [])),
            local(l_UP, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_UP), scall('JcTouchButtonUpResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_SECOND_FROM_BOTTOM_LEFT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            local(l_DOWN, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_DOWN), scall('JcTouchButtonDownResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_BOTTOM_LEFT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            local(l_LEFT, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_SPECIAL_BUTTON_FOUR), scall('JcTouchButtonTurnLeftResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_BOTTOM_SECOND_FROM_RIGHT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            local(l_RIGHT, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_SPECIAL_BUTTON_THREE), scall('JcTouchButtonTurnRightResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_BOTTOM_RIGHT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            do(send(l_list, jm_add, [l_UP])),
            do(send(l_list, jm_add, [l_LEFT])),
            do(send(l_list, jm_add, [l_RIGHT])),
            do(send(l_list, jm_add, [l_DOWN])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_LIST), l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

