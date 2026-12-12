% Generated Code Do Not Modify

jclass('JcCustomGameMenuUtil', 'JObject', [], [], [], 'org.allbinary.canvas', class).

jmethod('JcCustomGameMenuUtil', s, jclinit, [],
    [nop]).

jmethod('JcCustomGameMenuUtil', s, jnew, [],
    [ret(alloc('JcCustomGameMenuUtil', jinit_JcCustomGameMenuUtil, [], false))]).

jmethod('JcCustomGameMenuUtil', i, jinit_JcCustomGameMenuUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCustomGameMenuUtil', s, jm_add, [l_canvas],
    [nop,
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        if(scall('JcAppletUtil', jm_isAppletLoader, [l_canvas]), [], [
            if(scall('JcJ2MEUtil', jm_isHTML, []), [], [
            do(send(l_canvas, jm_addCommand, [fld(l_gameCommandsFactory, f_EXIT_COMMAND)]))])])]).

