% Generated Code Do Not Modify

jclass('JcPathFinderGraphVisitorFactoryBase', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFinderGraphVisitorFactoryBase', s, jclinit, [],
    [nop]).

jmethod('JcPathFinderGraphVisitorFactoryBase', s, jnew, [],
    [ret(alloc('JcPathFinderGraphVisitorFactoryBase', jinit_JcPathFinderGraphVisitorFactoryBase, [], false))]).

jmethod('JcPathFinderGraphVisitorFactoryBase', i, jinit_JcPathFinderGraphVisitorFactoryBase, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPathFinderGraphVisitorFactoryBase', i, jm_getInstance, [l_geographicMapInterface],
    [nop,
        throw(new('JcRuntimeException', []))]).

