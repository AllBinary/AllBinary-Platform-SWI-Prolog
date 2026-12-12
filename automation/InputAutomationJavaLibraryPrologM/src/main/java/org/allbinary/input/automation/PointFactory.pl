% Generated Code Do Not Modify

jclass('JcPointFactory', 'JObject', [], [], ['pointArray' = null], 'org.allbinary.input.automation', class).

jmethod('JcPointFactory', s, jclinit, [],
    [nop,
        set(sf('JcPointFactory', 'pointArray'), newarr([3000, 3000], null))]).

    
jmethod('JcPointFactory', s, jnew, [],
    [ret(alloc('JcPointFactory', jinit_JcPointFactory, [], false))]).

jmethod('JcPointFactory', i, jinit_JcPointFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPointFactory', s, jm_getInstance, [l_x, l_y],
    [nop,
        local(l_point, idx(idx(sf('JcPointFactory', 'pointArray'), l_x), l_y)),
        if(eq(l_point, null), [
            set(idx(idx(sf('JcPointFactory', 'pointArray'), l_x), l_y), new('JcPoint', [l_x, l_y])),
            set(l_point, idx(idx(sf('JcPointFactory', 'pointArray'), l_x), l_y))], []),
        ret(l_point)]).

