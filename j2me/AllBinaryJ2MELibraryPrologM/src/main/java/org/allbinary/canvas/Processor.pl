% Generated Code Do Not Modify

jclass('JcProcessor', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.canvas', class).

jmethod('JcProcessor', s, jclinit, [],
    [nop,
        set(sf('JcProcessor', 'SINGLETON'), new('JcProcessor', []))]).

jmethod('JcProcessor', s, jnew, [],
    [ret(alloc('JcProcessor', jinit_JcProcessor, [], false))]).

jmethod('JcProcessor', i, jinit_JcProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcProcessor', 'SINGLETON'))]).

    
jmethod('JcProcessor', i, jm_process, [],
    [nop]).

    
jmethod('JcProcessor', i, jm_processt, [l_timeDelta],
    [nop]).

