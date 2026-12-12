% Generated Code Do Not Modify

jclass('JcGameLimitedCommandTextItemArrayFactory', 'JObject', [], [f_commandTextItemArrayFactory = null], ['instance' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameLimitedCommandTextItemArrayFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameLimitedCommandTextItemArrayFactory', 'instance'), new('JcGameLimitedCommandTextItemArrayFactory', []))]).

jmethod('JcGameLimitedCommandTextItemArrayFactory', s, jnew, [],
    [ret(alloc('JcGameLimitedCommandTextItemArrayFactory', jinit_JcGameLimitedCommandTextItemArrayFactory, [], false))]).

jmethod('JcGameLimitedCommandTextItemArrayFactory', i, jinit_JcGameLimitedCommandTextItemArrayFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commandTextItemArrayFactory), new('JcCommandTextItemArrayFactory', [new('JcLimitCommandsVisitor', [])]))]).

    
jmethod('JcGameLimitedCommandTextItemArrayFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameLimitedCommandTextItemArrayFactory', 'instance'))]).

    
jmethod('JcGameLimitedCommandTextItemArrayFactory', i, jm_getCommandTextItemArrayFactory, [],
    [nop,
        ret(fld(this, f_commandTextItemArrayFactory))]).

