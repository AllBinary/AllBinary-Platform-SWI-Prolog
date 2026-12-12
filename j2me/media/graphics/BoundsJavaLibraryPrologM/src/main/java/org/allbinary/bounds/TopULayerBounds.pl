% Generated Code Do Not Modify

jclass('JcTopULayerBounds', 'JcLayerBounds', [], [], [], 'org.allbinary.bounds', class).

jmethod('JcTopULayerBounds', s, jclinit, [],
    [nop,
        do(scall('JcLayerBounds', jclinit, []))]).

    
jmethod('JcTopULayerBounds', s, jnew, [l_rectangle],
    [ret(alloc('JcTopULayerBounds', jinit_JcTopULayerBounds, [l_rectangle], false))]).

jmethod('JcTopULayerBounds', i, jinit_JcTopULayerBounds, [l_rectangle],
    [nop,
        do(nv(this, 'JcLayerBounds', jinit_JcLayerBounds, [l_rectangle]))]).

    
jmethod('JcTopULayerBounds', i, jm_visit, [l_boundsVisitorInterface],
    [nop,
        if(cmp(gt, send(l_boundsVisitorInterface, jm_getX, []), send(fld(this, f_rectangle), jm_getMaxX, [])), [
            do(send(l_boundsVisitorInterface, jm_maxX, []))], []),
        if(cmp(lt, send(l_boundsVisitorInterface, jm_getX, []), send(send(fld(this, f_rectangle), jm_getPoint, []), jm_getX, [])), [
            do(send(l_boundsVisitorInterface, jm_minX, []))], []),
        if(cmp(lt, send(l_boundsVisitorInterface, jm_getY, []), send(send(fld(this, f_rectangle), jm_getPoint, []), jm_getY, [])), [
            do(send(l_boundsVisitorInterface, jm_minY, []))], [])]).

