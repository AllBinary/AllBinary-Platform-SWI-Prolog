% Generated Code Do Not Modify

jclass('JcPathCacheFactory', 'JObject', [], [f_basicArrayListUtil = null, f_hashtable = null], ['pathFactory' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathCacheFactory', s, jclinit, [],
    [nop,
        set(sf('JcPathCacheFactory', 'pathFactory'), new('JcPathCacheFactory', []))]).

    
jmethod('JcPathCacheFactory', s, jnew, [],
    [ret(alloc('JcPathCacheFactory', jinit_JcPathCacheFactory, [], false))]).

jmethod('JcPathCacheFactory', i, jinit_JcPathCacheFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcPathCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathCacheFactory', 'pathFactory'))]).

    
jmethod('JcPathCacheFactory', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_hashtable), jm_size, []))]).

    
jmethod('JcPathCacheFactory', i, jm_add, [l_pathId, l_list],
    [nop,
        do(send(fld(this, f_hashtable), jm_put, [l_pathId, l_list]))]).

    
jmethod('JcPathCacheFactory', i, jm_remove, [l_pathId],
    [nop,
        do(send(fld(this, f_hashtable), jm_remove, [l_pathId]))]).

    
jmethod('JcPathCacheFactory', i, jm_removeAll, [],
    [nop,
        do(send(fld(this, f_hashtable), jm_clear, [])),
        if(cmp(gt, send(fld(this, f_hashtable), jm_size, []), 0), [
            throw(new('JcException', ["Did not clear"]))], [])]).

    
jmethod('JcPathCacheFactory', i, jm_getOrCreate, [l_pathIdInteger],
    [nop,
        local(l_listCanBeNull, send(fld(this, f_hashtable), jm_get, [l_pathIdInteger])),
        if(eq(l_listCanBeNull, null), [
            set(l_listCanBeNull, send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))], []),
        ret(l_listCanBeNull)]).

