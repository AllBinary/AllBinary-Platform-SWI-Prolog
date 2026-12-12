% Generated Code Do Not Modify

jclass('JcRelativeRelationship', 'JObject', [], [f_typesAllowedList = null, f_x = 0, f_y = 0, f_z = 0], ['NULL_RELATIVE_RELATIONSHIP' = null], 'org.allbinary.graphics', class).

jmethod('JcRelativeRelationship', s, jclinit, [],
    [nop,
        set(sf('JcRelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP'), new('JcRelativeRelationship', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])]))]).

    
jmethod('JcRelativeRelationship', s, jnew, [l_point, l_typesAllowedList],
    [ret(alloc('JcRelativeRelationship', jinit_JcRelativeRelationship, [l_point, l_typesAllowedList], false))]).

jmethod('JcRelativeRelationship', i, jinit_JcRelativeRelationship, [l_point, l_typesAllowedList],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_x), send(l_point, jm_getX, [])),
        set(fld(this, f_y), send(l_point, jm_getY, [])),
        set(fld(this, f_z), send(l_point, jm_getZ, [])),
        set(fld(this, f_typesAllowedList), l_typesAllowedList)]).

    
jmethod('JcRelativeRelationship', i, jm_getX, [],
    [nop,
        ret(fld(this, f_x))]).

    
jmethod('JcRelativeRelationship', i, jm_getY, [],
    [nop,
        ret(fld(this, f_y))]).

    
jmethod('JcRelativeRelationship', i, jm_getZ, [],
    [nop,
        ret(fld(this, f_z))]).

    
jmethod('JcRelativeRelationship', i, jm_getTypesAllowedList, [],
    [nop,
        ret(fld(this, f_typesAllowedList))]).

    
jmethod('JcRelativeRelationship', i, jm_setTypesAllowedList, [l_typesAllowedList],
    [nop,
        set(fld(this, f_typesAllowedList), l_typesAllowedList)]).

