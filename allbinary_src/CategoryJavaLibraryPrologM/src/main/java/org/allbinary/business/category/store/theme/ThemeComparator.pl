% Generated Code Do Not Modify

jclass('JcThemeComparator', 'JObject', ['JcComparator'], [], [], 'org.allbinary.business.category.store.theme', class).

jmethod('JcThemeComparator', s, jclinit, [],
    [nop]).

    
jmethod('JcThemeComparator', s, jnew, [],
    [ret(alloc('JcThemeComparator', jinit_JcThemeComparator, [], false))]).

jmethod('JcThemeComparator', i, jinit_JcThemeComparator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcThemeComparator', i, jm_compare, [l_anyType, l_object2],
    [nop,
        local(l_string, l_anyType),
        local(l_string2, l_object2),
        ret(send(l_string, jm_compareTo, [l_string2]))]).

