% Generated Code Do Not Modify

jclass('JcEndLevelNoBuildingSelectedTouchButtonsBuilder', 'JcTouchButtonsListBuilder', [], [f_logUtil = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcEndLevelNoBuildingSelectedTouchButtonsBuilder', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonsListBuilder', jclinit, []))]).

jmethod('JcEndLevelNoBuildingSelectedTouchButtonsBuilder', s, jnew, [],
    [ret(alloc('JcEndLevelNoBuildingSelectedTouchButtonsBuilder', jinit_JcEndLevelNoBuildingSelectedTouchButtonsBuilder, [], false))]).

jmethod('JcEndLevelNoBuildingSelectedTouchButtonsBuilder', i, jinit_JcEndLevelNoBuildingSelectedTouchButtonsBuilder, [],
    [do(nv(this, 'JcTouchButtonsListBuilder', jinit_JcTouchButtonsListBuilder, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEndLevelNoBuildingSelectedTouchButtonsBuilder', i, jm_getList, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            local(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_addAllList, [send(new('JcBasicTouchButtonsBuilder', []), jm_getList, [])])),
            do(send(l_list, jm_addAllList, [send(new('JcBuildingScrollTouchButtonsBuilder', []), jm_getList, [])])),
            do(send(this, jm_addList, [l_list])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

