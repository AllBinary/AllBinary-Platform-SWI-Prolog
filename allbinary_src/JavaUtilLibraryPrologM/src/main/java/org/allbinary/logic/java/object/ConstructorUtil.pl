% Generated Code Do Not Modify

jclass('JcConstructorUtil', 'JObject', [], [], [], 'org.allbinary.logic.java.anyType', class).

jmethod('JcConstructorUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcConstructorUtil', s, jnew, [],
    [ret(alloc('JcConstructorUtil', jinit_JcConstructorUtil, [], false))]).

jmethod('JcConstructorUtil', i, jinit_JcConstructorUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcConstructorUtil', s, jm_viewAll, [l_myClass, l_lineBreak],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_constructor, send(l_myClass, jm_getConstructors, [])),
        do(send(l_stringBuffer, jm_append, ["Constructors: "])),
        do(send(l_stringBuffer, jm_append, [l_lineBreak])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_constructor)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, [scall('JcConstructorUtil', jm_view, [idx(l_constructor, l_index), l_lineBreak])]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcConstructorUtil', s, jm_view, [l_constructor, l_lineBreak],
    [nop,
        if(ne(l_constructor, null), [
            local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(l_constructor, jm_getName, [])])),
            local(l_classes, send(l_constructor, jm_getParameterTypes, [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_classes)), [do(pre(l_index, i, 1))], [
                do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
                do(send(l_stringBuffer, jm_append, [send(idx(l_classes, l_index), jm_getName, [])])),
                do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COLON)])),
                do(send(l_stringBuffer, jm_appendint, [l_index]))]),
            do(send(l_stringBuffer, jm_append, [l_lineBreak])),
            ret(send(l_stringBuffer, jm_toString, []))], [
            ret("Constructor Null")])]).

