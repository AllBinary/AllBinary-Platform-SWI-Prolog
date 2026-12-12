% Generated Code Do Not Modify

jclass('JcNoBuildingSelectedTouchButtonsBuilder', 'JcBaseTouchInput', [], [f_logUtil = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcNoBuildingSelectedTouchButtonsBuilder', s, jclinit, [],
    [nop,
        do(scall('JcBaseTouchInput', jclinit, []))]).

jmethod('JcNoBuildingSelectedTouchButtonsBuilder', s, jnew, [],
    [ret(alloc('JcNoBuildingSelectedTouchButtonsBuilder', jinit_JcNoBuildingSelectedTouchButtonsBuilder, [], false))]).

jmethod('JcNoBuildingSelectedTouchButtonsBuilder', i, jinit_JcNoBuildingSelectedTouchButtonsBuilder, [],
    [do(nv(this, 'JcBaseTouchInput', jinit_JcBaseTouchInput, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNoBuildingSelectedTouchButtonsBuilder', i, jm_getList, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            local(l_list, new('JcBasicArrayListD', [])),
            do(send(l_list, jm_addAllList, [send(new('JcBasicTouchButtonsBuilder', []), jm_getList, [])])),
            do(send(l_list, jm_addAllList, [send(new('JcBuildingScrollTouchButtonsBuilder', []), jm_getList, [])])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

