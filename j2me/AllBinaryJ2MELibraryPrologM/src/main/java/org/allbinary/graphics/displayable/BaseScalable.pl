% Generated Code Do Not Modify

jclass('JcBaseScalable', 'JObject', ['JcScalableListener'], [], [], 'org.allbinary.graphics.displayable', class).

jmethod('JcBaseScalable', s, jclinit, [],
    [nop]).

jmethod('JcBaseScalable', s, jnew, [],
    [ret(alloc('JcBaseScalable', jinit_JcBaseScalable, [], false))]).

jmethod('JcBaseScalable', i, jinit_JcBaseScalable, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBaseScalable', i, jm_getRatio, [l_ratio],
    [nop,
        ret(1.0)]).

    
jmethod('JcBaseScalable', i, jm_getLeft, [l_xOffset],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcBaseScalable', i, jm_getTop, [l_yOffset],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcBaseScalable', i, jm_scale, [l_ratio],
    [nop]).

