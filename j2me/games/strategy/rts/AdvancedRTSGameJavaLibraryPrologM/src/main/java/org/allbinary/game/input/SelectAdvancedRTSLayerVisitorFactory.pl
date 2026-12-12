% Generated Code Do Not Modify

jclass('JcSelectAdvancedRTSLayerVisitorFactory', 'JObject', ['JcSelectRTSLayerVisitorFactoryInterface'], [], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcSelectAdvancedRTSLayerVisitorFactory', s, jclinit, [],
    [nop,
        set(sf('JcSelectAdvancedRTSLayerVisitorFactory', 'instance'), new('JcSelectAdvancedRTSLayerVisitorFactory', []))]).

    
jmethod('JcSelectAdvancedRTSLayerVisitorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSelectAdvancedRTSLayerVisitorFactory', 'instance'))]).

    
jmethod('JcSelectAdvancedRTSLayerVisitorFactory', s, jnew, [],
    [ret(alloc('JcSelectAdvancedRTSLayerVisitorFactory', jinit_JcSelectAdvancedRTSLayerVisitorFactory, [], false))]).

jmethod('JcSelectAdvancedRTSLayerVisitorFactory', i, jinit_JcSelectAdvancedRTSLayerVisitorFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSelectAdvancedRTSLayerVisitorFactory', i, jm_create, [l_selectedRTSLayersPlayerGameInput],
    [nop,
        ret(new('JcSelectAdvancedRTSLayerVisitor', [l_selectedRTSLayersPlayerGameInput]))]).

