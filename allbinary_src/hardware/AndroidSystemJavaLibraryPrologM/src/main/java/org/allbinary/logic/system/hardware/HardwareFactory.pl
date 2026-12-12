% Generated Code Do Not Modify

jclass('JcHardwareFactory', 'JObject', [], [f_logUtil = null, f_tsUtil = null], ['instance' = null], 'org.allbinary.logic.system.hardware', class).

jmethod('JcHardwareFactory', s, jclinit, [],
    [nop,
        set(sf('JcHardwareFactory', 'instance'), new('JcHardwareFactory', []))]).

    
jmethod('JcHardwareFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHardwareFactory', 'instance'))]).

    
jmethod('JcHardwareFactory', s, jnew, [],
    [ret(alloc('JcHardwareFactory', jinit_JcHardwareFactory, [], false))]).

jmethod('JcHardwareFactory', i, jinit_JcHardwareFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, []))]).

    
jmethod('JcHardwareFactory', i, jm_getInstance, [l_os],
    [nop,
        try([
            local(l_operatingSystems, scall('JcOperatingSystems', jm_getInstance, [])),
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [send(l_os, jm_getName, []), fld(l_operatingSystems, f_ANDROID)]), 0), [
                ret(new('JcAndroidHardware', []))], [
                if(eq(send(fld(this, f_tsUtil), jm_compareTo, [send(l_os, jm_getName, []), fld(l_operatingSystems, f_HARMONY)]), 0), [
                ret(new('JcAndroidHardware', []))], [])]),
            throw(new('JcException', [cat(str("No Hardware Imp for: "), str(send(l_os, jm_getName, [])))]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, ["Ignoring Exception Returning NoHardware", this, fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            ret(new('JcNoHardware', []))])], none)]).

