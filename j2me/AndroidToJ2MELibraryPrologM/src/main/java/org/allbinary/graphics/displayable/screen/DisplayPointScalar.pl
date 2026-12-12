% Generated Code Do Not Modify

jclass('JcDisplayPointScalar', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcDisplayPointScalar', s, jclinit, [],
    [nop,
        set(sf('JcDisplayPointScalar', 'instance'), new('JcDisplayPointScalar', []))]).

jmethod('JcDisplayPointScalar', s, jnew, [],
    [ret(alloc('JcDisplayPointScalar', jinit_JcDisplayPointScalar, [], false))]).

jmethod('JcDisplayPointScalar', i, jinit_JcDisplayPointScalar, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDisplayPointScalar', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDisplayPointScalar', 'instance'))]).

    
jmethod('JcDisplayPointScalar', i, jm_process, [l_point],
    [nop,
        ret(l_point)]).

