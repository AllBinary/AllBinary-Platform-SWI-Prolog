% Generated Code Do Not Modify

jclass('JcGameLayerUtil', 'JObject', [], [], [], 'org.allbinary.game.layer', class).

jmethod('JcGameLayerUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcGameLayerUtil', s, jnew, [],
    [ret(alloc('JcGameLayerUtil', jinit_JcGameLayerUtil, [], false))]).

jmethod('JcGameLayerUtil', i, jinit_JcGameLayerUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameLayerUtil', s, jm_isOnScreen, [l_layer],
    [nop,
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_viewPosition, send(l_layer, jm_getViewPosition, [])),
        ret(scall('JcGameLayerUtil', jm_isInside, [send(l_viewPosition, jm_getX, []), send(l_viewPosition, jm_getY, []), send(l_viewPosition, jm_getX2, []), send(l_viewPosition, jm_getY2, []), 0, 0, send(l_displayInfo, jm_getLastWidth, []), send(l_displayInfo, jm_getLastHeight, [])]))]).

    
jmethod('JcGameLayerUtil', s, jm_isInside, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2],
    [nop,
        if(and(and(and(cmp(gt, l_rectX1, l_rect2X1), cmp(lt, l_rectX2, l_rect2X2)), cmp(gt, l_rectY1, l_rect2Y1)), cmp(lt, l_rectY2, l_rect2Y2)), [
            ret(true)], [
            ret(false)])]).

