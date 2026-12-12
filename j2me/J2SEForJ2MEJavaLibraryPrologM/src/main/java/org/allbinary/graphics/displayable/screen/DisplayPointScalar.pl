% Generated Code Do Not Modify

jclass('JcDisplayPointScalar', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcDisplayPointScalar', s, jclinit, [],
    [nop,
        set(sf('JcDisplayPointScalar', 'instance'), new('JcDisplayPointScalar', []))]).

    
jmethod('JcDisplayPointScalar', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDisplayPointScalar', 'instance'))]).

    
jmethod('JcDisplayPointScalar', s, jnew, [],
    [ret(alloc('JcDisplayPointScalar', jinit_JcDisplayPointScalar, [], false))]).

jmethod('JcDisplayPointScalar', i, jinit_JcDisplayPointScalar, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDisplayPointScalar', i, jm_processX, [l_value],
    [nop,
        ret(l_value)]).

    
jmethod('JcDisplayPointScalar', i, jm_processY, [l_value],
    [nop,
        ret(l_value)]).

    
jmethod('JcDisplayPointScalar', i, jm_process, [l_point],
    [nop,
        ret(l_point)]).

