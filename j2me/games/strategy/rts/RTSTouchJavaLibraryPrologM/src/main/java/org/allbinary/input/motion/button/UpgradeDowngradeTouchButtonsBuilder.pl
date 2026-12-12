% Generated Code Do Not Modify

jclass('JcUpgradeDowngradeTouchButtonsBuilder', 'JcBaseTouchInput', [], [f_logUtil = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcUpgradeDowngradeTouchButtonsBuilder', s, jclinit, [],
    [nop,
        do(scall('JcBaseTouchInput', jclinit, []))]).

jmethod('JcUpgradeDowngradeTouchButtonsBuilder', s, jnew, [],
    [ret(alloc('JcUpgradeDowngradeTouchButtonsBuilder', jinit_JcUpgradeDowngradeTouchButtonsBuilder, [], false))]).

jmethod('JcUpgradeDowngradeTouchButtonsBuilder', i, jinit_JcUpgradeDowngradeTouchButtonsBuilder, [],
    [do(nv(this, 'JcBaseTouchInput', jinit_JcBaseTouchInput, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcUpgradeDowngradeTouchButtonsBuilder', i, jm_getList, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            local(l_list, new('JcBasicArrayListD', [])),
            local(l_touchButtonLocationHelper, new('JcTouchButtonLocationHelper', [])),
            local(l_cellPositionFactory, scall('JcCellPositionFactory', jm_getInstance, [])),
            local(l_basicTouchButtonCellPositionFactory, new('JcBasicTouchButtonCellPositionFactory', [])),
            if(and(ne(fld(l_basicTouchButtonCellPositionFactory, f_SECOND_FROM_TOP_LEFT), fld(l_cellPositionFactory, f_NONE)), ne(fld(l_basicTouchButtonCellPositionFactory, f_SECOND_FROM_TOP_RIGHT), fld(l_cellPositionFactory, f_NONE))), [
                local(l_commonButtons, scall('JcCommonButtons', jm_getInstance, [])),
                local(l_UP, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_SPECIAL_BUTTON_TWO), scall('JcTouchButtonUpgradeResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_SECOND_FROM_TOP_LEFT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
                local(l_DOWN, scall('JcTouchButton', jm_createButton, [fld(scall('JcBasicTouchInputFactory', jm_getInstance, []), f_SPECIAL_BUTTON_ONE), scall('JcTouchButtonDowngradeResource', jm_getInstance, []), fld(l_commonButtons, f_NORMAL_BUTTON), fld(l_basicTouchButtonCellPositionFactory, f_SECOND_FROM_TOP_RIGHT), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []), send(l_touchButtonLocationHelper, jm_getRowsRemainderHalf, [])])),
                do(send(l_list, jm_add, [l_UP])),
                do(send(l_list, jm_add, [l_DOWN]))], []),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

