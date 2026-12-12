% Generated Code Do Not Modify

jclass('JcHealLayer', 'JcAllBinaryLayer', ['JcHealthVisitorInterface'], [], [], 'org.allbinary.game.ag.layer.pickup.health', class).

jmethod('JcHealLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayer', jclinit, []))]).

    
jmethod('JcHealLayer', s, jnew, [],
    [ret(alloc('JcHealLayer', jinit_JcHealLayer, [], false))]).

jmethod('JcHealLayer', i, jinit_JcHealLayer, [],
    [nop,
        do(nv(this, 'JcAllBinaryLayer', jinit_JcAllBinaryLayer, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 0, 0]), scall('JcViewPosition', jm_getInstanceD, [])]))]).

    
jmethod('JcHealLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryLayer', jm_paint, [l_graphics]))], [])]).

    
jmethod('JcHealLayer', i, jm_visit, [l_healthInterface],
    [nop,
        if(send(l_healthInterface, jm_isAlive, []), [
            do(send(l_healthInterface, jm_healMax, []))], [
            do(send(fld(this, f_logUtil), jm_putF, ["Heal attempt on dead: Does not currently occur", this, "visit"]))])]).

