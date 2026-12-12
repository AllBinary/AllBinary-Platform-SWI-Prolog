% Generated Code Do Not Modify

jclass('JcNoButtonsBuilder', 'JcBaseTouchInput', [], [f_logUtil = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcNoButtonsBuilder', s, jclinit, [],
    [nop,
        do(scall('JcBaseTouchInput', jclinit, []))]).

jmethod('JcNoButtonsBuilder', s, jnew, [],
    [ret(alloc('JcNoButtonsBuilder', jinit_JcNoButtonsBuilder, [], false))]).

jmethod('JcNoButtonsBuilder', i, jinit_JcNoButtonsBuilder, [],
    [do(nv(this, 'JcBaseTouchInput', jinit_JcBaseTouchInput, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNoButtonsBuilder', i, jm_getList, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            local(l_list, send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_LIST), l_e])),
            ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))])], none)]).

