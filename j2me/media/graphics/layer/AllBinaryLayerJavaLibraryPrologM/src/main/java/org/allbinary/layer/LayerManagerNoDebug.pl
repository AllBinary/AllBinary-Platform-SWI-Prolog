% Generated Code Do Not Modify

jclass('JcLayerManagerNoDebug', 'JcLayerManagerLoggingBase', [], [], ['instance' = null], 'org.allbinary.layer', class).

jmethod('JcLayerManagerNoDebug', s, jclinit, [],
    [nop,
        do(scall('JcLayerManagerLoggingBase', jclinit, [])),
        set(sf('JcLayerManagerNoDebug', 'instance'), new('JcLayerManagerNoDebug', []))]).

jmethod('JcLayerManagerNoDebug', s, jnew, [],
    [ret(alloc('JcLayerManagerNoDebug', jinit_JcLayerManagerNoDebug, [], false))]).

jmethod('JcLayerManagerNoDebug', i, jinit_JcLayerManagerNoDebug, [],
    [do(nv(this, 'JcLayerManagerLoggingBase', jinit_JcLayerManagerLoggingBase, []))]).

    
jmethod('JcLayerManagerNoDebug', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerManagerNoDebug', 'instance'))]).

