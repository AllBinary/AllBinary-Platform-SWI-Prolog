% Generated Code Do Not Modify

jclass('JcLayerCollisionUtil', 'JObject', [], [f_collisionProcessor = null], ['instance' = null], 'org.allbinary.game.collision', class).

jmethod('JcLayerCollisionUtil', s, jclinit, [],
    [nop,
        set(sf('JcLayerCollisionUtil', 'instance'), new('JcLayerCollisionUtil', []))]).

    
jmethod('JcLayerCollisionUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerCollisionUtil', 'instance'))]).

    
jmethod('JcLayerCollisionUtil', s, jnew, [],
    [ret(alloc('JcLayerCollisionUtil', jinit_JcLayerCollisionUtil, [], false))]).

jmethod('JcLayerCollisionUtil', i, jinit_JcLayerCollisionUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_gameFeatureFactory, scall('JcGameFeatureFactory', jm_getInstance, [])),
        if(and(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []), not(send(l_features, jm_isFeature, [fld(l_gameFeatureFactory, f_COLLISIONS_FORCED_TWO_DIMENSIONAL)]))), [
            set(fld(this, f_collisionProcessor), new('JcCollisionThreedProcessor', []))], [
            set(fld(this, f_collisionProcessor), new('JcCollision2DProcessor', []))])]).

    
jmethod('JcLayerCollisionUtil', i, jm_isCollision, [l_myLayer, l_myLayer2],
    [nop,
        ret(send(fld(this, f_collisionProcessor), jm_isCollision, [l_myLayer, l_myLayer2]))]).

