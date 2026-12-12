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
        local(l_operatingSystemInterface, send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        if(not(send(l_operatingSystemInterface, jm_isOverScan, [])), [
            do(send(l_canvas, jm_addCommand, [fld(l_gameCommandsFactory, f_TOGGLE_KEYBOARD)]))], []),
        do(send(scall('JcMultiPlayerGameFeatureFactory', jm_getInstance, []), jm_addCommands, [l_canvas]))]).

