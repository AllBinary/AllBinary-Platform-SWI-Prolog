% Generated Code Do Not Modify

jclass('JcRelativeLayerRelationship', 'JcRelativeRelationship', [], [f_layer = null], [], 'org.allbinary.layer.relationship', class).

jmethod('JcRelativeLayerRelationship', s, jclinit, [],
    [nop,
        do(scall('JcRelativeRelationship', jclinit, []))]).

    
jmethod('JcRelativeLayerRelationship', s, jnew, [l_layer, l_point, l_typesAllowedList],
    [ret(alloc('JcRelativeLayerRelationship', jinit_JcRelativeLayerRelationship, [l_layer, l_point, l_typesAllowedList], false))]).

jmethod('JcRelativeLayerRelationship', i, jinit_JcRelativeLayerRelationship, [l_layer, l_point, l_typesAllowedList],
    [nop,
        do(nv(this, 'JcRelativeRelationship', jinit_JcRelativeRelationship, [l_point, l_typesAllowedList])),
        set(fld(this, f_layer), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')),
        set(fld(this, f_layer), l_layer)]).

    
jmethod('JcRelativeLayerRelationship', i, jm_getX, [],
    [nop,
        ret(bin(i, add, send(fld(this, f_layer), jm_getXP, []), sup(this, 'JcRelativeRelationship', jm_getX, [])))]).

    
jmethod('JcRelativeLayerRelationship', i, jm_getY, [],
    [nop,
        ret(bin(i, add, send(fld(this, f_layer), jm_getYP, []), sup(this, 'JcRelativeRelationship', jm_getY, [])))]).

    
jmethod('JcRelativeLayerRelationship', i, jm_getZ, [],
    [nop,
        ret(bin(i, add, send(fld(this, f_layer), jm_getZP, []), sup(this, 'JcRelativeRelationship', jm_getZ, [])))]).

