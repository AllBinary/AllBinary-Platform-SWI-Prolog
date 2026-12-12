% Generated Code Do Not Modify

jclass('JcLayerCaptionResources', 'JObject', [], [f_RESOURCE = null], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcLayerCaptionResources', s, jclinit, [],
    [nop,
        set(sf('JcLayerCaptionResources', 'instance'), new('JcLayerCaptionResources', []))]).

    
jmethod('JcLayerCaptionResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerCaptionResources', 'instance'))]).

    
jmethod('JcLayerCaptionResources', s, jnew, [],
    [ret(alloc('JcLayerCaptionResources', jinit_JcLayerCaptionResources, [], false))]).

jmethod('JcLayerCaptionResources', i, jinit_JcLayerCaptionResources, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RESOURCE), "/unit_message_bubbled_box.png")]).

