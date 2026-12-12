% Generated Code Do Not Modify

jclass('JcMultiPlayerGameFeatureFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcMultiPlayerGameFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcMultiPlayerGameFeatureFactory', 'instance'), new('JcMultiPlayerGameFeatureFactory', []))]).

    
jmethod('JcMultiPlayerGameFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMultiPlayerGameFeatureFactory', 'instance'))]).

    
jmethod('JcMultiPlayerGameFeatureFactory', s, jnew, [],
    [ret(alloc('JcMultiPlayerGameFeatureFactory', jinit_JcMultiPlayerGameFeatureFactory, [], false))]).

jmethod('JcMultiPlayerGameFeatureFactory', i, jinit_JcMultiPlayerGameFeatureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMultiPlayerGameFeatureFactory', i, jm_addCommands, [l_anyType],
    [nop,
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        local(l_canvas, l_anyType),
        do(send(l_canvas, jm_addCommand, [fld(l_gameCommandsFactory, f_QUIT_COMMAND)]))]).

