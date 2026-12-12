% Generated Code Do Not Modify

jclass('JcEarlySoundsFactory', 'JcBaseSoundsFactory', [], [], ['instance' = null], 'org.allbinary.media.audio', class).

jmethod('JcEarlySoundsFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseSoundsFactory', jclinit, [])),
        set(sf('JcEarlySoundsFactory', 'instance'), new('JcEarlySoundsFactory', []))]).

jmethod('JcEarlySoundsFactory', s, jnew, [],
    [ret(alloc('JcEarlySoundsFactory', jinit_JcEarlySoundsFactory, [], false))]).

jmethod('JcEarlySoundsFactory', i, jinit_JcEarlySoundsFactory, [],
    [do(nv(this, 'JcBaseSoundsFactory', jinit_JcBaseSoundsFactory, []))]).

    
jmethod('JcEarlySoundsFactory', i, jm_getSoundInterfaceArray, [],
    [nop,
        local(l_soundInterfaceArray, newarr([2], null)),
        local(l_index, 0),
        set(idx(l_soundInterfaceArray, post(l_index, i, 1)), scall('JcSelectSound', jm_getInstance, [])),
        set(idx(l_soundInterfaceArray, post(l_index, i, 1)), scall('JcErrorSound', jm_getInstance, [])),
        ret(l_soundInterfaceArray)]).

    
jmethod('JcEarlySoundsFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcEarlySoundsFactory', 'instance'))]).

