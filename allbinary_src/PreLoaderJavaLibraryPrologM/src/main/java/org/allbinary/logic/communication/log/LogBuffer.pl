% Generated Code Do Not Modify

jclass('JcLogBuffer', 'JObject', [], [f_logUtil = null, f_logEntryVector = null], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogBuffer', s, jclinit, [],
    [nop]).

    
jmethod('JcLogBuffer', s, jnew, [],
    [ret(alloc('JcLogBuffer', jinit_JcLogBuffer, [], false))]).

jmethod('JcLogBuffer', i, jinit_JcLogBuffer, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_logEntryVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcLogBuffer', i, jm_add, [l_log],
    [nop,
        do(send(fld(this, f_logEntryVector), jm_add, [l_log]))]).

    
jmethod('JcLogBuffer', i, jm_logAll, [],
    [nop,
        local(l_size, send(fld(this, f_logEntryVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_log, send(fld(this, f_logEntryVector), jm_get, [l_index])),
            do(send(fld(this, f_logUtil), jm_putL, [l_log]))])]).

