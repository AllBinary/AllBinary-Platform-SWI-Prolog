% Generated Code Do Not Modify

jclass('JcImageStrings', 'JObject', [], [f_PNG = null, f_PNG_EXTENSION = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageStrings', s, jclinit, [],
    [nop,
        set(sf('JcImageStrings', 'instance'), new('JcImageStrings', []))]).

jmethod('JcImageStrings', s, jnew, [],
    [ret(alloc('JcImageStrings', jinit_JcImageStrings, [], false))]).

jmethod('JcImageStrings', i, jinit_JcImageStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PNG), "PNG"),
        set(fld(this, f_PNG_EXTENSION), ".png")]).

    
jmethod('JcImageStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageStrings', 'instance'))]).

