% Generated Code Do Not Modify

jclass('JcMyCanvasEventSource', 'JObject', [], [f_command = null, f_treeNode = null, f_angle = 0.0], [], 'org.allbinary.graphics.j2me.workarea.canvas.event', class).

jmethod('JcMyCanvasEventSource', s, jclinit, [],
    [nop]).

    
jmethod('JcMyCanvasEventSource', s, jnew, [l_command, l_treeNode],
    [ret(alloc('JcMyCanvasEventSource', jinit_JcMyCanvasEventSource, [l_command, l_treeNode], false))]).

jmethod('JcMyCanvasEventSource', i, jinit_JcMyCanvasEventSource, [l_command, l_treeNode],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_angle), 0.0),
        set(fld(this, f_command), l_command),
        set(fld(this, f_treeNode), l_treeNode)]).

    
jmethod('JcMyCanvasEventSource', s, jnew, [l_command, l_angle, l_treeNode],
    [ret(alloc('JcMyCanvasEventSource', jinit_JcMyCanvasEventSource, [l_command, l_angle, l_treeNode], false))]).

jmethod('JcMyCanvasEventSource', i, jinit_JcMyCanvasEventSource, [l_command, l_angle, l_treeNode],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_angle), 0.0),
        set(fld(this, f_command), l_command),
        set(fld(this, f_treeNode), l_treeNode),
        do(send(this, jm_setAngle, [l_angle]))]).

    
jmethod('JcMyCanvasEventSource', i, jm_getCommand, [],
    [nop,
        ret(fld(this, f_command))]).

    
jmethod('JcMyCanvasEventSource', i, jm_getTreeNode, [],
    [nop,
        ret(fld(this, f_treeNode))]).

    
jmethod('JcMyCanvasEventSource', i, jm_getAngle, [],
    [nop,
        ret(fld(this, f_angle))]).

    
jmethod('JcMyCanvasEventSource', i, jm_setAngle, [l_angle],
    [nop,
        set(fld(this, f_angle), l_angle)]).

