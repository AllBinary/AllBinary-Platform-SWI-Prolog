% Generated Code Do Not Modify

jclass('JcImageJ2SEUtil', 'JObject', [], [f_TRANSPARENT_COLOR = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageJ2SEUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageJ2SEUtil', 'instance'), new('JcImageJ2SEUtil', []))]).

jmethod('JcImageJ2SEUtil', s, jnew, [],
    [ret(alloc('JcImageJ2SEUtil', jinit_JcImageJ2SEUtil, [], false))]).

jmethod('JcImageJ2SEUtil', i, jinit_JcImageJ2SEUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TRANSPARENT_COLOR), new('JcColor', [0, 0, 0, 0]))]).

    
jmethod('JcImageJ2SEUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageJ2SEUtil', 'instance'))]).

