% Generated Code Do Not Modify

jclass('JcBasicErrorNodeUtil', 'JObject', [], [], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcBasicErrorNodeUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicErrorNodeUtil', s, jnew, [],
    [ret(alloc('JcBasicErrorNodeUtil', jinit_JcBasicErrorNodeUtil, [], false))]).

jmethod('JcBasicErrorNodeUtil', i, jinit_JcBasicErrorNodeUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicErrorNodeUtil', s, jm_get, [l_document, l_errorText],
    [nop,
        try([
            local(l_node, send(l_document, jm_createElement, [fld(scall('JcErrorData', jm_getInstance, []), f_NAME)])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcErrorData', jm_getInstance, []), f_TEXT), l_errorText])])),
            ret(l_node)], [c(['JcException'], l_e, [
            throw(new('JcException', ["Error Node Creation Failure"]))])], none)]).

