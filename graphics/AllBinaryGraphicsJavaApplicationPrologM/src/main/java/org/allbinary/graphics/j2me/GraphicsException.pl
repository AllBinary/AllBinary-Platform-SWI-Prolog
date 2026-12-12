% Generated Code Do Not Modify

jclass('JcGraphicsException', 'JcException', [], [f_logUtil = null, f_guiLog = null], [], 'org.allbinary.graphics.j2me', class).

jmethod('JcGraphicsException', s, jclinit, [],
    [nop,
        do(scall('JcException', jclinit, []))]).

    
jmethod('JcGraphicsException', s, jnew, [l_msg, l_obj, l_method],
    [ret(alloc('JcGraphicsException', jinit_JcGraphicsException, [l_msg, l_obj, l_method], false))]).

jmethod('JcGraphicsException', i, jinit_JcGraphicsException, [l_msg, l_obj, l_method],
    [ret(overload(this, [jinit_JcGraphicsException__1, jinit_JcGraphicsException__2], [['T', '?', 'T'], ['T', 'T', 'T']], [l_msg, l_obj, l_method]))]).

jmethod('JcGraphicsException', i, jinit_JcGraphicsException__1, [l_msg, l_obj, l_method],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, [l_msg])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_guiLog), scall('JcGuiLog', jm_getInstance, [])),
        try([
            do(send(fld(this, f_guiLog), jm_showDialog, [l_msg])),
            do(send(fld(this, f_logUtil), jm_put, [l_msg, l_obj, l_method, this]))], [c(['JcException'], l_e, [])], none)]).

    
jmethod('JcGraphicsException', i, jinit_JcGraphicsException__2, [l_msg, l_className, l_method],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, [l_msg])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_guiLog), scall('JcGuiLog', jm_getInstance, [])),
        try([
            do(send(fld(this, f_guiLog), jm_showDialog, [l_msg])),
            do(send(fld(this, f_logUtil), jm_put, [l_msg, l_className, l_method, this]))], [c(['JcException'], l_e, [])], none)]).

