% Generated Code Do Not Modify

jclass('JcNullCommandListener', 'JObject', ['JcCommandListener'], [], ['NULL_COMMAND_LISTENER' = null], 'javax.microedition.lcdui', class).

jmethod('JcNullCommandListener', s, jclinit, [],
    [nop,
        set(sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER'), new('JcNullCommandListener', []))]).

jmethod('JcNullCommandListener', s, jnew, [],
    [ret(alloc('JcNullCommandListener', jinit_JcNullCommandListener, [], false))]).

jmethod('JcNullCommandListener', i, jinit_JcNullCommandListener, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullCommandListener', i, jm_commandAction, [l_c, l_d],
    [nop]).

