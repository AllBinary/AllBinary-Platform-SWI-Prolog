% Generated Code Do Not Modify

jclass('JcBasicNeededTouchButtonsBuilder', 'JcBaseTouchInput', [], [f_logUtil = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcBasicNeededTouchButtonsBuilder', s, jclinit, [],
    [nop,
        do(scall('JcBaseTouchInput', jclinit, []))]).

jmethod('JcBasicNeededTouchButtonsBuilder', s, jnew, [],
    [ret(alloc('JcBasicNeededTouchButtonsBuilder', jinit_JcBasicNeededTouchButtonsBuilder, [], false))]).

jmethod('JcBasicNeededTouchButtonsBuilder', i, jinit_JcBasicNeededTouchButtonsBuilder, [],
    [do(nv(this, 'JcBaseTouchInput', jinit_JcBaseTouchInput, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicNeededTouchButtonsBuilder', i, jm_getList, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            local(l_list, new('JcBasicArrayListD', [])),
            local(l_touchButtonLocationHelper, new('JcTouchButtonLocationHelper', [])),
            local(l_basicTouchButtonCellPositionFactory, new('JcBasicTouchButtonCellPositionFactory', [])),
            local(l_commonButtons, scall('JcCommonButtons', jm_getInstance, [])),
            local(l_animationInterface, send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
            local(l_UP, new('JcTouchButton', [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_UP), l_animationInterface, l_animationInterface, fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_SECOND_FROM_BOTTOM_LEFT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            local(l_DOWN, new('JcTouchButton', [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_DOWN), l_animationInterface, l_animationInterface, fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_BOTTOM_LEFT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            local(l_LEFT, new('JcTouchButton', [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_LEFT), l_animationInterface, l_animationInterface, fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_BOTTOM_SECOND_FROM_RIGHT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            local(l_RIGHT, new('JcTouchButton', [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_RIGHT), l_animationInterface, l_animationInterface, fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_BOTTOM_RIGHT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
            do(send(l_list, jm_add, [l_UP])),
            do(send(l_list, jm_add, [l_DOWN])),
            do(send(l_list, jm_add, [l_LEFT])),
            do(send(l_list, jm_add, [l_RIGHT])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_LIST), l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

