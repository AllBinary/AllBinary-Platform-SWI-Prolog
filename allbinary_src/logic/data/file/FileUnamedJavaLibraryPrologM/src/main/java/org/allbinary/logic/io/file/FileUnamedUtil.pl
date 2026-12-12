% Generated Code Do Not Modify

jclass('JcFileUnamedUtil', 'JObject', [], [f_commonSeps = null], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFileUnamedUtil', s, jclinit, [],
    [nop,
        set(sf('JcFileUnamedUtil', 'instance'), new('JcFileUnamedUtil', []))]).

jmethod('JcFileUnamedUtil', s, jnew, [],
    [ret(alloc('JcFileUnamedUtil', jinit_JcFileUnamedUtil, [], false))]).

jmethod('JcFileUnamedUtil', i, jinit_JcFileUnamedUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, []))]).

    
jmethod('JcFileUnamedUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileUnamedUtil', 'instance'))]).

    
jmethod('JcFileUnamedUtil', i, jm_process, [l_string],
    [nop,
        local(l_simplifiedString, send(l_string, jm_toLowerCase, [])),
        set(l_simplifiedString, send(l_simplifiedString, jm_replace, [fld(fld(this, f_commonSeps), f_SPACE), fld(fld(this, f_commonSeps), f_UNDERSCORE)])),
        set(l_simplifiedString, send(l_simplifiedString, jm_replace, [fld(fld(this, f_commonSeps), f_DASH), fld(fld(this, f_commonSeps), f_UNDERSCORE)])),
        ret(l_simplifiedString)]).

