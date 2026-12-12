% Generated Code Do Not Modify

jclass('JcThreadUtil', 'JObject', [], [f_logUtil = null, f_JOIN = null], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcThreadUtil', s, jclinit, [],
    [nop,
        set(sf('JcThreadUtil', 'instance'), new('JcThreadUtil', []))]).

jmethod('JcThreadUtil', s, jnew, [],
    [ret(alloc('JcThreadUtil', jinit_JcThreadUtil, [], false))]).

jmethod('JcThreadUtil', i, jinit_JcThreadUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_JOIN), "join")]).

    
jmethod('JcThreadUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThreadUtil', 'instance'))]).

    
jmethod('JcThreadUtil', i, jm_isRunning, [l_thread],
    [nop,
        if(and(ne(l_thread, null), send(l_thread, jm_isAlive, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcThreadUtil', i, jm_join, [l_thread],
    [nop,
        if(send(scall('JcThreadUtil', jm_getInstance, []), jm_isRunning, [l_thread]), [
            do(send(fld(this, f_logUtil), jm_putF, ["Waiting for Thread To Join/End", this, fld(this, f_JOIN)])),
            do(send(l_thread, jm_join, []))], [])]).

