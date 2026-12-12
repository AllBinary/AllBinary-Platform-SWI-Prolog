% Generated Code Do Not Modify

jclass('JcNullHealthListener', 'JObject', ['JcHealthListenerInterface'], [], ['NULL_HEALTH_LISTENER' = null], 'org.allbinary.game.health', class).

jmethod('JcNullHealthListener', s, jclinit, [],
    [nop,
        set(sf('JcNullHealthListener', 'NULL_HEALTH_LISTENER'), new('JcNullHealthListener', []))]).

jmethod('JcNullHealthListener', s, jnew, [],
    [ret(alloc('JcNullHealthListener', jinit_JcNullHealthListener, [], false))]).

jmethod('JcNullHealthListener', i, jinit_JcNullHealthListener, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullHealthListener', i, jm_onHealthChange, [],
    [nop]).

