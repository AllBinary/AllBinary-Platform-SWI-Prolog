% Generated Code Do Not Modify

jclass('JcScreenRepaintUtil', 'JObject', [], [], [], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcScreenRepaintUtil', s, jclinit, [],
    [nop]).

jmethod('JcScreenRepaintUtil', s, jnew, [],
    [ret(alloc('JcScreenRepaintUtil', jinit_JcScreenRepaintUtil, [], false))]).

jmethod('JcScreenRepaintUtil', i, jinit_JcScreenRepaintUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcScreenRepaintUtil', s, jm_repaint, [l_displayable],
    [nop,
        local(l_canvas, l_displayable),
        do(send(l_canvas, jm_repaint, []))]).

