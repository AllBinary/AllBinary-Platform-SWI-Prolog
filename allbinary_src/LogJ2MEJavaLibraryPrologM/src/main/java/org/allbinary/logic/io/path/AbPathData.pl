% Generated Code Do Not Modify

jclass('JcAbPathData', 'JObject', [], [f_EXTENSION_SEP = null, f_SEPARATORCHAR = 0, f_SEPARATOR = null], ['instance' = null], 'org.allbinary.logic.io.path', class).

jmethod('JcAbPathData', s, jclinit, [],
    [nop,
        set(sf('JcAbPathData', 'instance'), new('JcAbPathData', []))]).

    
jmethod('JcAbPathData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbPathData', 'instance'))]).

    
jmethod('JcAbPathData', s, jnew, [],
    [ret(alloc('JcAbPathData', jinit_JcAbPathData, [], false))]).

jmethod('JcAbPathData', i, jinit_JcAbPathData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EXTENSION_SEP), fld(scall('JcCommonSeps', jm_getInstance, []), f_PERIOD)),
        set(fld(this, f_SEPARATORCHAR), 47),
        set(fld(this, f_SEPARATOR), fld(scall('JcCommonSeps', jm_getInstance, []), f_FORWARD_SLASH))]).

