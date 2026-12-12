% Generated Code Do Not Modify

jclass('JcDemoLimitedCommandTextItemArrayFactory', 'JObject', [], [f_commandTextItemArrayFactory = null], ['instance' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcDemoLimitedCommandTextItemArrayFactory', s, jclinit, [],
    [nop,
        set(sf('JcDemoLimitedCommandTextItemArrayFactory', 'instance'), new('JcDemoLimitedCommandTextItemArrayFactory', []))]).

jmethod('JcDemoLimitedCommandTextItemArrayFactory', s, jnew, [],
    [ret(alloc('JcDemoLimitedCommandTextItemArrayFactory', jinit_JcDemoLimitedCommandTextItemArrayFactory, [], false))]).

jmethod('JcDemoLimitedCommandTextItemArrayFactory', i, jinit_JcDemoLimitedCommandTextItemArrayFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commandTextItemArrayFactory), new('JcCommandTextItemArrayFactory', [new('JcLimitCommandsVisitor', [])]))]).

    
jmethod('JcDemoLimitedCommandTextItemArrayFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDemoLimitedCommandTextItemArrayFactory', 'instance'))]).

    
jmethod('JcDemoLimitedCommandTextItemArrayFactory', i, jm_getCommandTextItemArrayFactory, [],
    [nop,
        ret(fld(this, f_commandTextItemArrayFactory))]).

