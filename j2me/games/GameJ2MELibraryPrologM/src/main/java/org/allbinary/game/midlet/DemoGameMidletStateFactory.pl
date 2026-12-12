% Generated Code Do Not Modify

jclass('JcDemoGameMidletStateFactory', 'JObject', [], [f_NONE = null, f_START_DEMO = null, f_START_GAME = null, f_START_INPUT_MAPPING = null], ['STATE' = null], 'org.allbinary.game.midlet', class).

jmethod('JcDemoGameMidletStateFactory', s, jclinit, [],
    [nop,
        set(sf('JcDemoGameMidletStateFactory', 'STATE'), new('JcDemoGameMidletStateFactory', []))]).

    
jmethod('JcDemoGameMidletStateFactory', s, jnew, [],
    [ret(alloc('JcDemoGameMidletStateFactory', jinit_JcDemoGameMidletStateFactory, [], false))]).

jmethod('JcDemoGameMidletStateFactory', i, jinit_JcDemoGameMidletStateFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NONE), new('JcDemoGameMidletState', [])),
        set(fld(this, f_START_DEMO), new('JcDemoGameMidletState', [])),
        set(fld(this, f_START_GAME), new('JcDemoGameMidletState', [])),
        set(fld(this, f_START_INPUT_MAPPING), new('JcDemoGameMidletState', []))]).

    
jmethod('JcDemoGameMidletStateFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDemoGameMidletStateFactory', 'STATE'))]).

