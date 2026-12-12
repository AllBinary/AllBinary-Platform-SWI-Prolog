% Generated Code Do Not Modify

jclass('JcHtmlMetaAttributeData', 'JObject', [], [f_id = 0, f_name = null], [], 'org.allbinary.logic.visual.dhtml.html.head.meta', class).

jmethod('JcHtmlMetaAttributeData', s, jclinit, [],
    [nop]).

    
jmethod('JcHtmlMetaAttributeData', s, jnew, [l_id, l_value],
    [ret(alloc('JcHtmlMetaAttributeData', jinit_JcHtmlMetaAttributeData, [l_id, l_value], false))]).

jmethod('JcHtmlMetaAttributeData', i, jinit_JcHtmlMetaAttributeData, [l_id, l_value],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_value),
        set(fld(this, f_id), l_id)]).

    
jmethod('JcHtmlMetaAttributeData', i, jm_equals, [l_htmlMetaAttributeData],
    [nop,
        if(eq(fld(l_htmlMetaAttributeData, f_id), fld(this, f_id)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcHtmlMetaAttributeData', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

