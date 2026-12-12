% Generated Code Do Not Modify

jclass('JcPostGameCommandFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary', class).

jmethod('JcPostGameCommandFactory', s, jclinit, [],
    [nop,
        set(sf('JcPostGameCommandFactory', 'instance'), new('JcPostGameCommandFactory', []))]).

jmethod('JcPostGameCommandFactory', s, jnew, [],
    [ret(alloc('JcPostGameCommandFactory', jinit_JcPostGameCommandFactory, [], false))]).

jmethod('JcPostGameCommandFactory', i, jinit_JcPostGameCommandFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPostGameCommandFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPostGameCommandFactory', 'instance'))]).

    
jmethod('JcPostGameCommandFactory', i, jm_addCommands, [l_canvas],
    [nop,
        do(send(scall('JcMultiPlayerGameFeatureFactory', jm_getInstance, []), jm_addCommands, [l_canvas]))]).

