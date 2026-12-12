% Generated Code Do Not Modify

jclass('JcCanvasTreeLabel', 'JObject', [], [f_label = null], [], 'org.allbinary.graphics.j2me.workarea.canvas', class).

jmethod('JcCanvasTreeLabel', s, jclinit, [],
    [nop]).

    
jmethod('JcCanvasTreeLabel', s, jnew, [l_str],
    [ret(alloc('JcCanvasTreeLabel', jinit_JcCanvasTreeLabel, [l_str], false))]).

jmethod('JcCanvasTreeLabel', i, jinit_JcCanvasTreeLabel, [l_str],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_label), l_str)]).

    
jmethod('JcCanvasTreeLabel', i, jm_toString, [],
    [nop,
        ret(fld(this, f_label))]).

