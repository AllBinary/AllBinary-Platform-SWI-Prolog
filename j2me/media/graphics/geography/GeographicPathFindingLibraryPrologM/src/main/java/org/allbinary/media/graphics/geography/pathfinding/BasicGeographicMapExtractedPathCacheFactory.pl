% Generated Code Do Not Modify

jclass('JcBasicGeographicMapExtractedPathCacheFactory', 'JcBaseBasicArrayListCache', [], [f_maxConcurrentPaths = 0, f_maxPaths = 0], ['instance' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcBasicGeographicMapExtractedPathCacheFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseBasicArrayListCache', jclinit, [])),
        set(sf('JcBasicGeographicMapExtractedPathCacheFactory', 'instance'), new('JcBasicGeographicMapExtractedPathCacheFactory', []))]).

    
jmethod('JcBasicGeographicMapExtractedPathCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicGeographicMapExtractedPathCacheFactory', 'instance'))]).

    
jmethod('JcBasicGeographicMapExtractedPathCacheFactory', s, jnew, [],
    [ret(alloc('JcBasicGeographicMapExtractedPathCacheFactory', jinit_JcBasicGeographicMapExtractedPathCacheFactory, [], false))]).

jmethod('JcBasicGeographicMapExtractedPathCacheFactory', i, jinit_JcBasicGeographicMapExtractedPathCacheFactory, [],
    [nop,
        do(nv(this, 'JcBaseBasicArrayListCache', jinit_JcBaseBasicArrayListCache, []))]).

    
jmethod('JcBasicGeographicMapExtractedPathCacheFactory', i, jm_init, [l_maxConcurrentPaths, l_maxPaths],
    [nop,
        if(ne(l_maxConcurrentPaths, fld(this, f_maxConcurrentPaths)), [
            for([local(l_index, l_maxConcurrentPaths)], cmp(ge, l_index, fld(this, f_maxConcurrentPaths)), [do(pre(l_index, i, -1))], [
                do(send(fld(this, f_list), jm_add, [new('JcBasicArrayListS', [l_maxPaths])]))]),
            set(fld(this, f_maxConcurrentPaths), l_maxConcurrentPaths)], []),
        set(fld(this, f_maxPaths), l_maxPaths)]).

    
jmethod('JcBasicGeographicMapExtractedPathCacheFactory', i, jm_getPath, [],
    [nop,
        if(cmp(gt, send(fld(this, f_list), jm_size, []), 0), [
            ret(send(fld(this, f_list), jm_removeAt, [0]))], [
            ret(new('JcBasicArrayListS', [fld(this, f_maxPaths)]))])]).

    
jmethod('JcBasicGeographicMapExtractedPathCacheFactory', i, jm_release, [l_list],
    [nop,
        do(send(l_list, jm_clear, [])),
        do(send(fld(this, f_list), jm_add, [l_list]))]).

