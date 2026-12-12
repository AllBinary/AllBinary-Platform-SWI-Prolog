% Generated Code Do Not Modify

jclass('JcImageHealthGraphic', 'JcHealthGraphic', [], [f_image = null], [], 'org.allbinary.game.layer.hud.basic', class).

jmethod('JcImageHealthGraphic', s, jclinit, [],
    [nop,
        do(scall('JcHealthGraphic', jclinit, []))]).

    
jmethod('JcImageHealthGraphic', s, jnew, [l_animationInterface, l_healthInterface, l_location, l_direction],
    [ret(alloc('JcImageHealthGraphic', jinit_JcImageHealthGraphic, [l_animationInterface, l_healthInterface, l_location, l_direction], false))]).

jmethod('JcImageHealthGraphic', i, jinit_JcImageHealthGraphic, [l_animationInterface, l_healthInterface, l_location, l_direction],
    [nop,
        do(nv(this, 'JcHealthGraphic', jinit_JcHealthGraphic, [l_animationInterface, l_healthInterface, l_location, l_direction])),
        set(fld(this, f_image), newarr([send(fld(this, f_healthInterface), jm_getMaxHealth, [])], null)),
        local(l_imageCacheFactory, scall('JcImageCacheFactory', jm_getInstance, [])),
        for([local(l_numOfHealth, 0)], cmp(le, l_numOfHealth, fld(this, f_max)), [do(pre(l_numOfHealth, i, 1))], [
            set(idx(fld(this, f_image), l_numOfHealth), send(l_imageCacheFactory, jm_get, [this, bin(i, add, l_numOfHealth, bin(i, mul, 1, 10)), 10]))]),
        for([local(l_numOfHealth, 0)], cmp(le, l_numOfHealth, fld(this, f_max)), [do(pre(l_numOfHealth, i, 1))], [
            for([local(l_index, 0)], cmp(lt, l_index, l_numOfHealth), [do(pre(l_index, i, 1))], [
                do(send(fld(this, f_animationInterface), jm_paint, [send(idx(fld(this, f_image), l_numOfHealth), jm_getGraphics, []), bin(i, mul, l_numOfHealth, 10), 0]))])])]).

    
jmethod('JcImageHealthGraphic', i, jm_paint, [l_graphics],
    [nop,
        do(send(l_graphics, jm_drawImage, [idx(fld(this, f_image), fld(this, f_max)), fld(this, f_x), fld(this, f_y), sf('JcAnchor', 'TOP_LEFT')]))]).

