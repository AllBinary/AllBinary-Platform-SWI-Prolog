% Generated Code Do Not Modify

jclass('JcInputProcessorFactory', 'JObject', [], [f_inputProcessor = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcInputProcessorFactory', s, jclinit, [],
    [nop,
        set(sf('JcInputProcessorFactory', 'instance'), new('JcInputProcessorFactory', []))]).

jmethod('JcInputProcessorFactory', s, jnew, [],
    [ret(alloc('JcInputProcessorFactory', jinit_JcInputProcessorFactory, [], false))]).

jmethod('JcInputProcessorFactory', i, jinit_JcInputProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_inputProcessor), new('JcInputProcessor', []))]).

    
jmethod('JcInputProcessorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputProcessorFactory', 'instance'))]).

    
jmethod('JcInputProcessorFactory', i, jm_getInputProcessor, [],
    [nop,
        ret(fld(this, f_inputProcessor))]).

