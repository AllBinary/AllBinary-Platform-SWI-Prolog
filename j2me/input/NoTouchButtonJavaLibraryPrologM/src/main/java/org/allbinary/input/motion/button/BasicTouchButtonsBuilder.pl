% Generated Code Do Not Modify

jclass('JcBasicTouchButtonsBuilder', 'JcBaseTouchInput', [], [f_logUtil = null], ['SINGLETON' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcBasicTouchButtonsBuilder', s, jclinit, [],
    [nop,
        do(scall('JcBaseTouchInput', jclinit, [])),
        set(sf('JcBasicTouchButtonsBuilder', 'SINGLETON'), new('JcBasicTouchButtonsBuilder', []))]).

jmethod('JcBasicTouchButtonsBuilder', s, jnew, [],
    [ret(alloc('JcBasicTouchButtonsBuilder', jinit_JcBasicTouchButtonsBuilder, [], false))]).

jmethod('JcBasicTouchButtonsBuilder', i, jinit_JcBasicTouchButtonsBuilder, [],
    [do(nv(this, 'JcBaseTouchInput', jinit_JcBaseTouchInput, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicTouchButtonsBuilder', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicTouchButtonsBuilder', 'SINGLETON'))]).

    
jmethod('JcBasicTouchButtonsBuilder', i, jm_getList, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_GET_LIST)])),
            local(l_list, new('JcBasicArrayListD', [])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_LIST), l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

