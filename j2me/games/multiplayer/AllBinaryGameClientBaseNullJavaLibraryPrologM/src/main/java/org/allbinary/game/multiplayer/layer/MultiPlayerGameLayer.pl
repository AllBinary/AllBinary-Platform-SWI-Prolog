% Generated Code Do Not Modify

jclass('JcMultiPlayerGameLayer', 'JcCollidableDestroyableDamageableLayer', ['JcMultiPlayerGameLayerInterface'], [], [], 'org.allbinary.game.multiplayer.layer', class).

jmethod('JcMultiPlayerGameLayer', s, jclinit, [],
    [nop,
        do(scall('JcCollidableDestroyableDamageableLayer', jclinit, []))]).

    
jmethod('JcMultiPlayerGameLayer', s, jnew, [l_remoteInfo, l_groupInterface, l_name, l_layerInfo, l_viewPosition],
    [ret(alloc('JcMultiPlayerGameLayer', jinit_JcMultiPlayerGameLayer, [l_remoteInfo, l_groupInterface, l_name, l_layerInfo, l_viewPosition], false))]).

jmethod('JcMultiPlayerGameLayer', i, jinit_JcMultiPlayerGameLayer, [l_remoteInfo, l_groupInterface, l_name, l_layerInfo, l_viewPosition],
    [nop,
        do(nv(this, 'JcCollidableDestroyableDamageableLayer', jinit_JcCollidableDestroyableDamageableLayer, [l_groupInterface, l_name, l_layerInfo, l_viewPosition]))]).

    
jmethod('JcMultiPlayerGameLayer', i, jm_getMultiplayerBehavior, [],
    [nop,
        ret(sf('JcMultiplayerBehavior', 'NULL_MULTIPLAYER_BEHAVIOR'))]).

    
jmethod('JcMultiPlayerGameLayer', i, jm_setPingInfo, [l_show],
    [nop]).

    
jmethod('JcMultiPlayerGameLayer', i, jm_setFiring, [l_firing],
    [nop]).

    
jmethod('JcMultiPlayerGameLayer', i, jm_getFiring, [],
    [nop,
        ret(0)]).

