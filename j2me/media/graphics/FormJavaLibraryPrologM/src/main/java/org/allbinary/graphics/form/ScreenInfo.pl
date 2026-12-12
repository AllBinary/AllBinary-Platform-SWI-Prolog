% Generated Code Do Not Modify

jclass('JcScreenInfo', 'JObject', [], [f_SMALL_WIDTH = 0, f_SMALL_HEIGHT = 0, f_MEDIUM_WIDTH = 0, f_MEDIUM_HEIGHT = 0], ['instance' = null], 'org.allbinary.graphics.form', class).

jmethod('JcScreenInfo', s, jclinit, [],
    [nop,
        set(sf('JcScreenInfo', 'instance'), new('JcScreenInfo', []))]).

jmethod('JcScreenInfo', s, jnew, [],
    [ret(alloc('JcScreenInfo', jinit_JcScreenInfo, [], false))]).

jmethod('JcScreenInfo', i, jinit_JcScreenInfo, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SMALL_WIDTH), 320),
        set(fld(this, f_SMALL_HEIGHT), 240),
        set(fld(this, f_MEDIUM_WIDTH), 800),
        set(fld(this, f_MEDIUM_HEIGHT), 600)]).

    
jmethod('JcScreenInfo', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScreenInfo', 'instance'))]).

