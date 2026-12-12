% Generated Code Do Not Modify

jclass('JcGameKeyUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcGameKeyUtil', s, jclinit, [],
    [nop,
        set(sf('JcGameKeyUtil', 'instance'), new('JcGameKeyUtil', []))]).

jmethod('JcGameKeyUtil', s, jnew, [],
    [ret(alloc('JcGameKeyUtil', jinit_JcGameKeyUtil, [], false))]).

jmethod('JcGameKeyUtil', i, jinit_JcGameKeyUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameKeyUtil', i, jm_isDirectionKey, [l_key],
    [nop,
        if(or(or(or(eq(l_key, sf('JcCanvas', 'UP')), eq(l_key, sf('JcCanvas', 'DOWN'))), eq(l_key, sf('JcCanvas', 'LEFT'))), eq(l_key, sf('JcCanvas', 'RIGHT'))), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcGameKeyUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameKeyUtil', 'instance'))]).

