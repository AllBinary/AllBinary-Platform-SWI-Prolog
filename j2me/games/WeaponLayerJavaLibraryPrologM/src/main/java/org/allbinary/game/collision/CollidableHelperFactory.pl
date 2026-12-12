% Generated Code Do Not Modify

jclass('JcCollidableHelperFactory', 'JObject', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcCollidableHelperFactory', s, jclinit, [],
    [nop]).

jmethod('JcCollidableHelperFactory', s, jnew, [],
    [ret(alloc('JcCollidableHelperFactory', jinit_JcCollidableHelperFactory, [], false))]).

jmethod('JcCollidableHelperFactory', i, jinit_JcCollidableHelperFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCollidableHelperFactory', s, jm_getInstance, [],
    [nop,
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_COLLISIONS_WITH_SOURCE)]), [
            ret(new('JcCollisionHelper', [sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')]))], [
            ret(new('JcSourceCollisionHelper', [sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')]))])]).

