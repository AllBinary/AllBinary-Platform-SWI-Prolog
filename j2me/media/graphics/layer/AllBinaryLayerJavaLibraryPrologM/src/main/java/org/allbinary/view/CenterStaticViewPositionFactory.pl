% Generated Code Do Not Modify

jclass('JcCenterStaticViewPositionFactory', 'JObject', [], [], [], 'org.allbinary.view', class).

jmethod('JcCenterStaticViewPositionFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCenterStaticViewPositionFactory', s, jnew, [],
    [ret(alloc('JcCenterStaticViewPositionFactory', jinit_JcCenterStaticViewPositionFactory, [], false))]).

jmethod('JcCenterStaticViewPositionFactory', i, jinit_JcCenterStaticViewPositionFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCenterStaticViewPositionFactory', i, jm_getInstance, [l_z],
    [nop,
        local(l_displayInfoSingleton, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        ret(new('JcStaticViewPosition', [bin(i, shr, send(l_displayInfoSingleton, jm_getLastWidth, []), 1), bin(i, shr, send(l_displayInfoSingleton, jm_getLastHeight, []), 1), l_z]))]).

