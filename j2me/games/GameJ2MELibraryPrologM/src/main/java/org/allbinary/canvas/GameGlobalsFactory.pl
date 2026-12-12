% Generated Code Do Not Modify

jclass('JcGameGlobalsFactory', 'JObject', [], [f_newCanvas = false, f_newDisplaybleTime = 0, f_point = null], ['instance' = null], 'org.allbinary.canvas', class).

jmethod('JcGameGlobalsFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameGlobalsFactory', 'instance'), new('JcGameGlobalsFactory', []))]).

jmethod('JcGameGlobalsFactory', s, jnew, [],
    [ret(alloc('JcGameGlobalsFactory', jinit_JcGameGlobalsFactory, [], false))]).

jmethod('JcGameGlobalsFactory', i, jinit_JcGameGlobalsFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_newCanvas), true),
        set(fld(this, f_newDisplaybleTime), conv(l, sf('JcInteger', 'MIN_VALUE'))),
        set(fld(this, f_point), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO))]).

    
jmethod('JcGameGlobalsFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameGlobalsFactory', 'instance'))]).

