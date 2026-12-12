% Generated Code Do Not Modify

jclass('JcForcedLogUtil', 'JObject', [], [], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcForcedLogUtil', s, jclinit, [],
    [nop]).

jmethod('JcForcedLogUtil', s, jnew, [],
    [ret(alloc('JcForcedLogUtil', jinit_JcForcedLogUtil, [], false))]).

jmethod('JcForcedLogUtil', i, jinit_JcForcedLogUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcForcedLogUtil', s, jm_log, [l_message, l_anyType],
    [nop,
        try([
            throw(new('JcException', [l_message]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, [fld(scall('JcCommonStrings', jm_getInstance, []), f_EXCEPTION), l_anyType, "log", l_e]))])], none)]).

