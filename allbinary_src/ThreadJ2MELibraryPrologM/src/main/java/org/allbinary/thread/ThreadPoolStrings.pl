% Generated Code Do Not Modify

jclass('JcThreadPoolStrings', 'JObject', [], [f_ADD_TASK = null, f_START_TASK = null, f_COMPLETE_TASK = null], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcThreadPoolStrings', s, jclinit, [],
    [nop,
        set(sf('JcThreadPoolStrings', 'instance'), new('JcThreadPoolStrings', []))]).

jmethod('JcThreadPoolStrings', s, jnew, [],
    [ret(alloc('JcThreadPoolStrings', jinit_JcThreadPoolStrings, [], false))]).

jmethod('JcThreadPoolStrings', i, jinit_JcThreadPoolStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ADD_TASK), "addTask"),
        set(fld(this, f_START_TASK), "Started Task: "),
        set(fld(this, f_COMPLETE_TASK), "Completed Task: ")]).

    
jmethod('JcThreadPoolStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThreadPoolStrings', 'instance'))]).

