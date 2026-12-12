% Generated Code Do Not Modify

jclass('JcGameTickTimeDelayHelperFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.time', class).

jmethod('JcGameTickTimeDelayHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameTickTimeDelayHelperFactory', 'instance'), new('JcGameTickTimeDelayHelper', [neg(i, 1)]))]).

    
jmethod('JcGameTickTimeDelayHelperFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameTickTimeDelayHelperFactory', 'instance'))]).

    
jmethod('JcGameTickTimeDelayHelperFactory', s, jnew, [],
    [ret(alloc('JcGameTickTimeDelayHelperFactory', jinit_JcGameTickTimeDelayHelperFactory, [], false))]).

jmethod('JcGameTickTimeDelayHelperFactory', i, jinit_JcGameTickTimeDelayHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

