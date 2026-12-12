% Generated Code Do Not Modify

jclass('JcHardwareFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.system.hardware', class).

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
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHardwareFactory', s, jm_getInstance, [l_os],
    [nop,
        try([
            local(l_operatingSystems, scall('JcOperatingSystems', jm_getInstance, [])),
            if(eq(send(send(l_os, jm_getName, []), jm_compareTo, [fld(l_operatingSystems, f_LINUX)]), 0), [
                ret(new('JcLinuxHardware', []))], [
                if(cmp(ge, send(send(l_os, jm_getName, []), jm_indexOf, [fld(l_operatingSystems, f_WINDOWS)]), 0), [
                ret(new('JcWindowsHardware', []))], [])]),
            throw(new('JcException', [cat(str("No Hardware Imp for: "), str(send(l_os, jm_getName, [])))]))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

