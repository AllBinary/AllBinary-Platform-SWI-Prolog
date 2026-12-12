% Generated Code Do Not Modify

jclass('JcBasicColorCacheFactory', 'JObject', [], [f_hashtable = null], ['instance' = null], 'org.allbinary.graphics.color', class).

jmethod('JcBasicColorCacheFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicColorCacheFactory', 'instance'), new('JcBasicColorCacheFactory', []))]).

    
jmethod('JcBasicColorCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicColorCacheFactory', 'instance'))]).

    
jmethod('JcBasicColorCacheFactory', s, jnew, [],
    [ret(alloc('JcBasicColorCacheFactory', jinit_JcBasicColorCacheFactory, [], false))]).

jmethod('JcBasicColorCacheFactory', i, jinit_JcBasicColorCacheFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcBasicColorCacheFactory', i, jm_add, [l_basicDefaultColor],
    [nop,
        do(send(fld(this, f_hashtable), jm_put, [send(l_basicDefaultColor, jm_intValue, []), l_basicDefaultColor]))]).

    
jmethod('JcBasicColorCacheFactory', i, jm_getAndOrCreate, [l_integer],
    [nop,
        local(l_basicColor, send(fld(this, f_hashtable), jm_get, [l_integer])),
        if(eq(l_basicColor, null), [
            set(l_basicColor, send(scall('JcBasicColorFactory', jm_getInstance, []), jm_createInstance, [send(l_integer, jm_intValue, [])])),
            do(send(fld(this, f_hashtable), jm_put, [l_integer, l_basicColor]))], []),
        ret(l_basicColor)]).

