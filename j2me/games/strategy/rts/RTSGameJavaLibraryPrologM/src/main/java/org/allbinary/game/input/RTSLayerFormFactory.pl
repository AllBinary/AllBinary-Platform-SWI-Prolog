% Generated Code Do Not Modify

jclass('JcRTSLayerFormFactory', 'JObject', ['JcRTSLayerFormFactoryInterface'], [], [], 'org.allbinary.game.input', class).

jmethod('JcRTSLayerFormFactory', s, jclinit, [],
    [nop]).

jmethod('JcRTSLayerFormFactory', s, jnew, [],
    [ret(alloc('JcRTSLayerFormFactory', jinit_JcRTSLayerFormFactory, [], false))]).

jmethod('JcRTSLayerFormFactory', i, jinit_JcRTSLayerFormFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRTSLayerFormFactory', i, jm_getInstance, [l_rtsLayer],
    [nop,
        throw(new('JcRuntimeException', []))]).

