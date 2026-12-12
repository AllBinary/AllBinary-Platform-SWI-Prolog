% Generated Code Do Not Modify

jclass('JcHtmlTag', 'JObject', [], [f_otherAttributes = null], [], 'org.allbinary.logic.visual.dhtml.html', class).

jmethod('JcHtmlTag', s, jclinit, [],
    [nop]).

    
jmethod('JcHtmlTag', s, jnew, [],
    [ret(alloc('JcHtmlTag', jinit_JcHtmlTag, [], false))]).

jmethod('JcHtmlTag', i, jinit_JcHtmlTag, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_otherAttributes), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))]).

    
jmethod('JcHtmlTag', i, jm_addAttribute, [l_key, l_value],
    [nop,
        do(send(fld(this, f_otherAttributes), jm_put, [l_key, l_value]))]).

