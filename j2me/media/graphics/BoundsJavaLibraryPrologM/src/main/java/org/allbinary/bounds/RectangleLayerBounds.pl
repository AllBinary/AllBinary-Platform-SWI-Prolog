% Generated Code Do Not Modify

jclass('JcRectangleLayerBounds', 'JcLayerBounds', [], [], [], 'org.allbinary.bounds', class).

jmethod('JcRectangleLayerBounds', s, jclinit, [],
    [nop,
        do(scall('JcLayerBounds', jclinit, []))]).

    
jmethod('JcRectangleLayerBounds', s, jnew, [l_rectangle],
    [ret(alloc('JcRectangleLayerBounds', jinit_JcRectangleLayerBounds, [l_rectangle], false))]).

jmethod('JcRectangleLayerBounds', i, jinit_JcRectangleLayerBounds, [l_rectangle],
    [nop,
        do(nv(this, 'JcLayerBounds', jinit_JcLayerBounds, [l_rectangle]))]).

    
jmethod('JcRectangleLayerBounds', i, jm_visit, [l_boundsVisitorInterface],
    [nop,
        if(cmp(gt, send(l_boundsVisitorInterface, jm_getX, []), send(fld(this, f_rectangle), jm_getMaxX, [])), [
            do(send(l_boundsVisitorInterface, jm_maxX, []))], []),
        if(cmp(gt, send(l_boundsVisitorInterface, jm_getY, []), send(fld(this, f_rectangle), jm_getMaxY, [])), [
            do(send(l_boundsVisitorInterface, jm_maxY, []))], []),
        if(cmp(lt, send(l_boundsVisitorInterface, jm_getX, []), send(send(fld(this, f_rectangle), jm_getPoint, []), jm_getX, [])), [
            do(send(l_boundsVisitorInterface, jm_minX, []))], []),
        if(cmp(lt, send(l_boundsVisitorInterface, jm_getY, []), send(send(fld(this, f_rectangle), jm_getPoint, []), jm_getY, [])), [
            do(send(l_boundsVisitorInterface, jm_minY, []))], [])]).

