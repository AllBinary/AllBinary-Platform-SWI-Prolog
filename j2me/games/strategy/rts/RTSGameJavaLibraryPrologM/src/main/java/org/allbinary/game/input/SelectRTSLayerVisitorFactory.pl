% Generated Code Do Not Modify

jclass('JcSelectRTSLayerVisitorFactory', 'JObject', ['JcSelectRTSLayerVisitorFactoryInterface'], [], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcSelectRTSLayerVisitorFactory', s, jclinit, [],
    [nop,
        set(sf('JcSelectRTSLayerVisitorFactory', 'instance'), new('JcSelectRTSLayerVisitorFactory', []))]).

    
jmethod('JcSelectRTSLayerVisitorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSelectRTSLayerVisitorFactory', 'instance'))]).

    
jmethod('JcSelectRTSLayerVisitorFactory', s, jnew, [],
    [ret(alloc('JcSelectRTSLayerVisitorFactory', jinit_JcSelectRTSLayerVisitorFactory, [], false))]).

jmethod('JcSelectRTSLayerVisitorFactory', i, jinit_JcSelectRTSLayerVisitorFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSelectRTSLayerVisitorFactory', i, jm_create, [l_selectedRTSLayersPlayerGameInput],
    [nop,
        ret(new('JcSelectRTSLayerVisitor', []))]).

