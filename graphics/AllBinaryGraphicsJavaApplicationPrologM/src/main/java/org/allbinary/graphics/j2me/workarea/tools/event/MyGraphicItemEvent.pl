% Generated Code Do Not Modify

jclass('JcMyGraphicItemEvent', 'JcEventObject', [], [], [], 'org.allbinary.graphics.j2me.workarea.tools.event', class).

jmethod('JcMyGraphicItemEvent', s, jclinit, [],
    [nop,
        do(scall('JcEventObject', jclinit, []))]).

    
jmethod('JcMyGraphicItemEvent', s, jnew, [l_source],
    [ret(alloc('JcMyGraphicItemEvent', jinit_JcMyGraphicItemEvent, [l_source], false))]).

jmethod('JcMyGraphicItemEvent', i, jinit_JcMyGraphicItemEvent, [l_source],
    [nop,
        do(nv(this, 'JcEventObject', jinit_JcEventObject, [l_source]))]).

    
jmethod('JcMyGraphicItemEvent', i, jm_getSource, [],
    [nop,
        ret(sup(this, 'JcEventObject', jm_getSource, []))]).

    
jmethod('JcMyGraphicItemEvent', i, jm_toString, [],
    [nop,
        ret(sup(this, 'JcEventObject', jm_toString, []))]).

    
jmethod('JcMyGraphicItemEvent', i, jm_getCommand, [],
    [nop,
        local(l_myEventSource, send(this, jm_getSource, [])),
        ret(send(l_myEventSource, jm_getCommand, []))]).

    
jmethod('JcMyGraphicItemEvent', i, jm_getTreeNode, [],
    [nop,
        local(l_myEventSource, send(this, jm_getSource, [])),
        ret(send(l_myEventSource, jm_getTreeNode, []))]).

    
jmethod('JcMyGraphicItemEvent', i, jm_getAngle, [],
    [nop,
        local(l_myEventSource, send(this, jm_getSource, [])),
        ret(send(l_myEventSource, jm_getAngle, []))]).

