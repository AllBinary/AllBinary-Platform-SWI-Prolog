% Generated Code Do Not Modify

jclass('JcBasicGeographicMapExtractedPathsCacheFactory', 'JcBaseBasicArrayListCache', [], [f_maxConcurrentPaths = 0, f_maxPaths = 0], ['instance' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcBasicGeographicMapExtractedPathsCacheFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseBasicArrayListCache', jclinit, [])),
        set(sf('JcBasicGeographicMapExtractedPathsCacheFactory', 'instance'), new('JcBasicGeographicMapExtractedPathsCacheFactory', []))]).

    
jmethod('JcBasicGeographicMapExtractedPathsCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicGeographicMapExtractedPathsCacheFactory', 'instance'))]).

    
jmethod('JcBasicGeographicMapExtractedPathsCacheFactory', s, jnew, [],
    [ret(alloc('JcBasicGeographicMapExtractedPathsCacheFactory', jinit_JcBasicGeographicMapExtractedPathsCacheFactory, [], false))]).

jmethod('JcBasicGeographicMapExtractedPathsCacheFactory', i, jinit_JcBasicGeographicMapExtractedPathsCacheFactory, [],
    [nop,
        do(nv(this, 'JcBaseBasicArrayListCache', jinit_JcBaseBasicArrayListCache, []))]).

    
jmethod('JcBasicGeographicMapExtractedPathsCacheFactory', i, jm_init, [l_maxConcurrentPaths, l_maxPaths],
    [nop,
        if(ne(l_maxConcurrentPaths, fld(this, f_maxConcurrentPaths)), [
            for([local(l_index, l_maxConcurrentPaths)], cmp(ge, l_index, fld(this, f_maxConcurrentPaths)), [do(pre(l_index, i, -1))], [
                do(send(fld(this, f_list), jm_add, [new('JcBasicArrayListS', [l_maxPaths])]))]),
            set(fld(this, f_maxConcurrentPaths), l_maxConcurrentPaths)], []),
        set(fld(this, f_maxPaths), l_maxPaths)]).

    
jmethod('JcBasicGeographicMapExtractedPathsCacheFactory', i, jm_getPaths, [],
    [nop,
        if(cmp(gt, send(fld(this, f_list), jm_size, []), 0), [
            ret(send(fld(this, f_list), jm_removeAt, [0]))], [
            ret(new('JcBasicArrayListS', [fld(this, f_maxPaths)]))])]).

    
jmethod('JcBasicGeographicMapExtractedPathsCacheFactory', i, jm_release, [l_list],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(scall('JcBasicGeographicMapExtractedPathCacheFactory', jm_getInstance, []), jm_release, [send(l_list, jm_get, [l_index])]))]),
        do(send(l_list, jm_clear, [])),
        do(send(fld(this, f_list), jm_add, [l_list]))]).

