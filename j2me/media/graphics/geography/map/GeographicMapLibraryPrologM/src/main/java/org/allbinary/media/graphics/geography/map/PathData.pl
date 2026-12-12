% Generated Code Do Not Modify

jclass('JcPathData', 'JObject', [], [f_OFFSET = 0], ['instance' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcPathData', s, jclinit, [],
    [nop,
        set(sf('JcPathData', 'instance'), new('JcPathData', []))]).

jmethod('JcPathData', s, jnew, [],
    [ret(alloc('JcPathData', jinit_JcPathData, [], false))]).

jmethod('JcPathData', i, jinit_JcPathData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_OFFSET), 400)]).

    
jmethod('JcPathData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathData', 'instance'))]).

