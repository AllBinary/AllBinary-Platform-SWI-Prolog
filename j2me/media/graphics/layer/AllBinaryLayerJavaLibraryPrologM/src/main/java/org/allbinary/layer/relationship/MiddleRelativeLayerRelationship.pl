% Generated Code Do Not Modify

jclass('JcMiddleRelativeLayerRelationship', 'JcRelativeLayerRelationship', [], [], [], 'org.allbinary.layer.relationship', class).

jmethod('JcMiddleRelativeLayerRelationship', s, jclinit, [],
    [nop,
        do(scall('JcRelativeLayerRelationship', jclinit, []))]).

    
jmethod('JcMiddleRelativeLayerRelationship', s, jnew, [l_layer],
    [ret(alloc('JcMiddleRelativeLayerRelationship', jinit_JcMiddleRelativeLayerRelationship, [l_layer], false))]).

jmethod('JcMiddleRelativeLayerRelationship', i, jinit_JcMiddleRelativeLayerRelationship, [l_layer],
    [nop,
        do(nv(this, 'JcRelativeLayerRelationship', jinit_JcRelativeLayerRelationship, [l_layer, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(l_layer, jm_getHalfWidth, []), send(l_layer, jm_getHalfHeight, [])]), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])]))]).

