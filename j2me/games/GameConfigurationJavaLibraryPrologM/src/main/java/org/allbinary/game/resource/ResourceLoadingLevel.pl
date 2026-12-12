% Generated Code Do Not Modify

jclass('JcResourceLoadingLevel', 'JObject', [], [f_name = null, f_level = 0], [], 'org.allbinary.game.resource', class).

jmethod('JcResourceLoadingLevel', s, jclinit, [],
    [nop]).

    
jmethod('JcResourceLoadingLevel', s, jnew, [l_name, l_level],
    [ret(alloc('JcResourceLoadingLevel', jinit_JcResourceLoadingLevel, [l_name, l_level], false))]).

jmethod('JcResourceLoadingLevel', i, jinit_JcResourceLoadingLevel, [l_name, l_level],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_level), l_level)]).

    
jmethod('JcResourceLoadingLevel', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

    
jmethod('JcResourceLoadingLevel', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

