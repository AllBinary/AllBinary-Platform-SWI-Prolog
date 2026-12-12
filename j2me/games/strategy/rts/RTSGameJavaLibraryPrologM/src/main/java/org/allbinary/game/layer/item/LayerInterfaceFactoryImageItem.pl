% Generated Code Do Not Modify

jclass('JcLayerInterfaceFactoryImageItem', 'JcABCustomImageItem', [], [f_animationArray = null, f_layerInterfaceFactoryInterface = null], [], 'org.allbinary.game.layer.item', class).

jmethod('JcLayerInterfaceFactoryImageItem', s, jclinit, [],
    [nop,
        do(scall('JcABCustomImageItem', jclinit, []))]).

    
jmethod('JcLayerInterfaceFactoryImageItem', s, jnew, [l_label, l_img, l_layout, l_altText, l_basicColor, l_animationArray, l_layerInterfaceFactoryInterface],
    [ret(alloc('JcLayerInterfaceFactoryImageItem', jinit_JcLayerInterfaceFactoryImageItem, [l_label, l_img, l_layout, l_altText, l_basicColor, l_animationArray, l_layerInterfaceFactoryInterface], false))]).

jmethod('JcLayerInterfaceFactoryImageItem', i, jinit_JcLayerInterfaceFactoryImageItem, [l_label, l_img, l_layout, l_altText, l_basicColor, l_animationArray, l_layerInterfaceFactoryInterface],
    [nop,
        do(nv(this, 'JcABCustomImageItem', jinit_JcABCustomImageItem, [l_label, l_img, l_layout, l_altText, l_basicColor, 0])),
        set(fld(this, f_animationArray), l_animationArray),
        set(fld(this, f_layerInterfaceFactoryInterface), l_layerInterfaceFactoryInterface)]).

    
jmethod('JcLayerInterfaceFactoryImageItem', i, jm_getLayerInterfaceFactoryInterface, [],
    [nop,
        ret(fld(this, f_layerInterfaceFactoryInterface))]).

    
jmethod('JcLayerInterfaceFactoryImageItem', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(sup(this, 'JcABCustomImageItem', jm_paintXY, [l_graphics, l_x, l_y])),
        for([local(l_index, alen(fld(this, f_animationArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationArray), l_index), jm_paintXY, [l_graphics, l_x, l_y]))])]).

