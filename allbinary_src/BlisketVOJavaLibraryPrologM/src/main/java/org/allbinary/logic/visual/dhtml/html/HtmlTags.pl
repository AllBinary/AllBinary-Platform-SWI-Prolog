% Generated Code Do Not Modify

jclass('JcHtmlTags', 'JObject', [], [f_htmlTagVector = null], [], 'org.allbinary.logic.visual.dhtml.html', class).

jmethod('JcHtmlTags', s, jclinit, [],
    [nop]).

    
jmethod('JcHtmlTags', s, jnew, [],
    [ret(alloc('JcHtmlTags', jinit_JcHtmlTags, [], false))]).

jmethod('JcHtmlTags', i, jinit_JcHtmlTags, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_htmlTagVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcHtmlTags', i, jm_get, [l_index],
    [nop,
        ret(send(fld(this, f_htmlTagVector), jm_get, [l_index]))]).

    
jmethod('JcHtmlTags', i, jm_add, [l_htmlTag],
    [nop,
        do(send(fld(this, f_htmlTagVector), jm_add, [l_htmlTag]))]).

    
jmethod('JcHtmlTags', i, jm_size, [],
    [nop,
        ret(send(fld(this, f_htmlTagVector), jm_size, []))]).

