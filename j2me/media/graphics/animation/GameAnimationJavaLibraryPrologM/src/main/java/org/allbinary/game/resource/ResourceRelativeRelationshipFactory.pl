% Generated Code Do Not Modify

jclass('JcResourceRelativeRelationshipFactory', 'JObject', ['JcResourceRelativeRelationshipFactoryInterface'], [f_basicArrayListUtil = null, f_hashtable = null, f_initialized = false], [], 'org.allbinary.game.resource', class).

jmethod('JcResourceRelativeRelationshipFactory', s, jclinit, [],
    [nop]).

jmethod('JcResourceRelativeRelationshipFactory', s, jnew, [],
    [ret(alloc('JcResourceRelativeRelationshipFactory', jinit_JcResourceRelativeRelationshipFactory, [], false))]).

jmethod('JcResourceRelativeRelationshipFactory', i, jinit_JcResourceRelativeRelationshipFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcResourceRelativeRelationshipFactory', i, jm_init, [l_level],
    [nop,
        do(send(this, jm_setInitialized, [true]))]).

    
jmethod('JcResourceRelativeRelationshipFactory', i, jm_getResourceRelativeRelationshipList, [l_resource],
    [nop,
        local(l_listCanBeNull, send(fld(this, f_hashtable), jm_get, [l_resource])),
        if(eq(l_listCanBeNull, null), [
            ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))], []),
        ret(l_listCanBeNull)]).

    
jmethod('JcResourceRelativeRelationshipFactory', i, jm_addResourceRelativeRelationship, [l_resource, l_hardPoint],
    [nop,
        local(l_list, send(this, jm_getResourceRelativeRelationshipList, [l_resource])),
        if(eq(l_list, send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])), [
            set(l_list, new('JcBasicArrayListD', []))], []),
        do(send(l_list, jm_add, [l_hardPoint])),
        do(send(fld(this, f_hashtable), jm_put, [l_resource, l_list]))]).

    
jmethod('JcResourceRelativeRelationshipFactory', i, jm_isLoadingLevel, [l_level],
    [nop,
        ret(false)]).

    
jmethod('JcResourceRelativeRelationshipFactory', i, jm_isFeature, [],
    [nop,
        ret(false)]).

    
jmethod('JcResourceRelativeRelationshipFactory', i, jm_setInitialized, [l_initialized],
    [nop,
        set(fld(this, f_initialized), l_initialized)]).

    
jmethod('JcResourceRelativeRelationshipFactory', i, jm_isInitialized, [],
    [nop,
        ret(fld(this, f_initialized))]).

