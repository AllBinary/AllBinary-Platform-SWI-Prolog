% Generated Code Do Not Modify

jclass('JcGenericTrackingLayerCircularStaticPool', 'JcAllBinaryLayerCircularPool', [], [], ['SINGLETON' = null], 'org.allbinary.game.tracking', class).

jmethod('JcGenericTrackingLayerCircularStaticPool', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayerCircularPool', jclinit, [])),
        set(sf('JcGenericTrackingLayerCircularStaticPool', 'SINGLETON'), new('JcGenericTrackingLayerCircularStaticPool', []))]).

    
jmethod('JcGenericTrackingLayerCircularStaticPool', s, jnew, [],
    [ret(alloc('JcGenericTrackingLayerCircularStaticPool', jinit_JcGenericTrackingLayerCircularStaticPool, [], false))]).

jmethod('JcGenericTrackingLayerCircularStaticPool', i, jinit_JcGenericTrackingLayerCircularStaticPool, [],
    [nop,
        do(nv(this, 'JcAllBinaryLayerCircularPool', jinit_JcAllBinaryLayerCircularPool, []))]).

    
jmethod('JcGenericTrackingLayerCircularStaticPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGenericTrackingLayerCircularStaticPool', 'SINGLETON'))]).

