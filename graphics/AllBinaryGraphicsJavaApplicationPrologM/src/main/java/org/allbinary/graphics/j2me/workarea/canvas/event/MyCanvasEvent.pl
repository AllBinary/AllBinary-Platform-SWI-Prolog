% Generated Code Do Not Modify

jclass('JcMyCanvasEvent', 'JcEventObject', [], [], [], 'org.allbinary.graphics.j2me.workarea.canvas.event', class).

jmethod('JcMyCanvasEvent', s, jclinit, [],
    [nop,
        do(scall('JcEventObject', jclinit, []))]).

    
jmethod('JcMyCanvasEvent', s, jnew, [l_source],
    [ret(alloc('JcMyCanvasEvent', jinit_JcMyCanvasEvent, [l_source], false))]).

jmethod('JcMyCanvasEvent', i, jinit_JcMyCanvasEvent, [l_source],
    [nop,
        do(nv(this, 'JcEventObject', jinit_JcEventObject, [l_source]))]).

    
jmethod('JcMyCanvasEvent', i, jm_getSource, [],
    [nop,
        ret(sup(this, 'JcEventObject', jm_getSource, []))]).

    
jmethod('JcMyCanvasEvent', i, jm_toString, [],
    [nop,
        ret(sup(this, 'JcEventObject', jm_toString, []))]).

    
jmethod('JcMyCanvasEvent', i, jm_getCommand, [],
    [nop,
        local(l_myEventSource, send(this, jm_getSource, [])),
        ret(send(l_myEventSource, jm_getCommand, []))]).

    
jmethod('JcMyCanvasEvent', i, jm_getTreeNode, [],
    [nop,
        local(l_myEventSource, send(this, jm_getSource, [])),
        ret(send(l_myEventSource, jm_getTreeNode, []))]).

    
jmethod('JcMyCanvasEvent', i, jm_getAngle, [],
    [nop,
        local(l_myEventSource, send(this, jm_getSource, [])),
        ret(send(l_myEventSource, jm_getAngle, []))]).

