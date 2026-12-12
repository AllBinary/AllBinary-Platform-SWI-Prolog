% Generated Code Do Not Modify

jclass('JcRendererInitializedStupidTimerFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.time', class).

jmethod('JcRendererInitializedStupidTimerFactory', s, jclinit, [],
    [nop,
        set(sf('JcRendererInitializedStupidTimerFactory', 'instance'), new('JcStupidTimer', []))]).

jmethod('JcRendererInitializedStupidTimerFactory', s, jnew, [],
    [ret(alloc('JcRendererInitializedStupidTimerFactory', jinit_JcRendererInitializedStupidTimerFactory, [], false))]).

jmethod('JcRendererInitializedStupidTimerFactory', i, jinit_JcRendererInitializedStupidTimerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRendererInitializedStupidTimerFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRendererInitializedStupidTimerFactory', 'instance'))]).

