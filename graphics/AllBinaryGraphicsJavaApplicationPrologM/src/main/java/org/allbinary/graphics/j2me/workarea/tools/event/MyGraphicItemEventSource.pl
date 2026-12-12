% Generated Code Do Not Modify

jclass('JcMyGraphicItemEventSource', 'JObject', [], [f_command = null, f_treeNode = null, f_angle = 0.0], [], 'org.allbinary.graphics.j2me.workarea.tools.event', class).

jmethod('JcMyGraphicItemEventSource', s, jclinit, [],
    [nop]).

    
jmethod('JcMyGraphicItemEventSource', s, jnew, [l_command, l_treeNode],
    [ret(alloc('JcMyGraphicItemEventSource', jinit_JcMyGraphicItemEventSource, [l_command, l_treeNode], false))]).

jmethod('JcMyGraphicItemEventSource', i, jinit_JcMyGraphicItemEventSource, [l_command, l_treeNode],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_angle), 0.0),
        set(fld(this, f_command), l_command),
        set(fld(this, f_treeNode), l_treeNode)]).

    
jmethod('JcMyGraphicItemEventSource', s, jnew, [l_command, l_angle, l_treeNode],
    [ret(alloc('JcMyGraphicItemEventSource', jinit_JcMyGraphicItemEventSource, [l_command, l_angle, l_treeNode], false))]).

jmethod('JcMyGraphicItemEventSource', i, jinit_JcMyGraphicItemEventSource, [l_command, l_angle, l_treeNode],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_angle), 0.0),
        set(fld(this, f_command), l_command),
        set(fld(this, f_treeNode), l_treeNode),
        do(send(this, jm_setAngle, [l_angle]))]).

    
jmethod('JcMyGraphicItemEventSource', i, jm_getCommand, [],
    [nop,
        ret(fld(this, f_command))]).

    
jmethod('JcMyGraphicItemEventSource', i, jm_getTreeNode, [],
    [nop,
        ret(fld(this, f_treeNode))]).

    
jmethod('JcMyGraphicItemEventSource', i, jm_getAngle, [],
    [nop,
        ret(fld(this, f_angle))]).

    
jmethod('JcMyGraphicItemEventSource', i, jm_setAngle, [l_angle],
    [nop,
        set(fld(this, f_angle), l_angle)]).

