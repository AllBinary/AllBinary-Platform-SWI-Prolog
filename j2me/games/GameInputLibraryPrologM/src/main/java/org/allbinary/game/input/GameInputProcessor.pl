% Generated Code Do Not Modify

jclass('JcGameInputProcessor', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcGameInputProcessor', s, jclinit, [],
    [nop,
        set(sf('JcGameInputProcessor', 'instance'), new('JcGameInputProcessor', []))]).

    
jmethod('JcGameInputProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameInputProcessor', 'instance'))]).

    
jmethod('JcGameInputProcessor', s, jnew, [],
    [ret(alloc('JcGameInputProcessor', jinit_JcGameInputProcessor, [], false))]).

jmethod('JcGameInputProcessor', i, jinit_JcGameInputProcessor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop]).

    
jmethod('JcGameInputProcessor', i, jm_processReleasedEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop]).

    
jmethod('JcGameInputProcessor', i, jm_processAnalog, [l_allbinaryLayerManager, l_gameKeyEvent, l_analogValue],
    [nop]).

    
jmethod('JcGameInputProcessor', i, jm_process, [l_allbinaryLayerManager, l_keyAsInteger],
    [nop]).

    
jmethod('JcGameInputProcessor', i, jm_processReleased, [l_allbinaryLayerManager, l_keyAsInteger],
    [nop]).

