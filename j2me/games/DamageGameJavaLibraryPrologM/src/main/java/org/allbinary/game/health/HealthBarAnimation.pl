% Generated Code Do Not Modify

jclass('JcHealthBarAnimation', 'JcAnimation', [], [f_basicColorFactory = null, f_x2 = 0, f_thickness = 0, f_location = 0, f_allbinaryLayer = null], [], 'org.allbinary.game.health', class).

jmethod('JcHealthBarAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcHealthBarAnimation', s, jnew, [l_layerInterface, l_location],
    [ret(alloc('JcHealthBarAnimation', jinit_JcHealthBarAnimation, [l_layerInterface, l_location], false))]).

jmethod('JcHealthBarAnimation', i, jinit_JcHealthBarAnimation, [l_layerInterface, l_location],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_allbinaryLayer), l_layerInterface),
        set(fld(this, f_location), l_location),
        local(l_basicHudFactory, scall('JcBasicHudFactory', jm_getInstance, [])),
        if(and(ne(fld(this, f_location), fld(l_basicHudFactory, f_TOPLEFT)), ne(fld(this, f_location), fld(l_basicHudFactory, f_BOTTOMLEFT))), [
            throw(new('JcException', ["Location Not Valid"]))], []),
        if(cmp(gt, send(l_layerInterface, jm_getWidth, []), 40), [
            set(fld(this, f_thickness), 3)], [
            if(cmp(gt, send(l_layerInterface, jm_getWidth, []), 20), [
            set(fld(this, f_thickness), 2)], [
            set(fld(this, f_thickness), 1)])])]).

    
jmethod('JcHealthBarAnimation', i, jm_onHealthChange, [l_newX2],
    [nop,
        set(fld(this, f_x2), l_newX2),
        local(l_quarter, bin(i, shr, send(fld(this, f_allbinaryLayer), jm_getWidth, []), 2)),
        if(cmp(gt, fld(this, f_x2), bin(i, mul, l_quarter, 3)), [
            set(fld(this, f_basicColor), fld(fld(this, f_basicColorFactory), f_GREEN)),
            set(fld(this, f_colorP), send(fld(this, f_basicColor), jm_intValue, []))], [
            if(cmp(gt, fld(this, f_x2), bin(i, mul, l_quarter, 2)), [
            set(fld(this, f_basicColor), fld(fld(this, f_basicColorFactory), f_YELLOW)),
            set(fld(this, f_colorP), send(fld(this, f_basicColor), jm_intValue, []))], [
            if(cmp(gt, fld(this, f_x2), l_quarter), [
            set(fld(this, f_basicColor), fld(fld(this, f_basicColorFactory), f_ORANGE)),
            set(fld(this, f_colorP), send(fld(this, f_basicColor), jm_intValue, []))], [
            set(fld(this, f_basicColor), fld(fld(this, f_basicColorFactory), f_RED)),
            set(fld(this, f_colorP), send(fld(this, f_basicColor), jm_intValue, []))])])])]).

    
jmethod('JcHealthBarAnimation', i, jm_getY, [],
    [nop,
        local(l_basicHudFactory, scall('JcBasicHudFactory', jm_getInstance, [])),
        if(eq(fld(this, f_location), fld(l_basicHudFactory, f_TOPLEFT)), [
            ret(bin(i, sub, send(send(fld(this, f_allbinaryLayer), jm_getViewPosition, []), jm_getY, []), 4))], [
            if(eq(fld(this, f_location), fld(l_basicHudFactory, f_BOTTOMLEFT)), [
            ret(bin(i, add, send(send(fld(this, f_allbinaryLayer), jm_getViewPosition, []), jm_getY2, []), 4))], [])]),
        ret(neg(i, 1))]).

