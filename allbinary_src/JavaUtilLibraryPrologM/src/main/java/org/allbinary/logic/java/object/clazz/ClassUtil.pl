% Generated Code Do Not Modify

jclass('JcClassUtil', 'JObject', [], [], [], 'org.allbinary.logic.java.anyType.clazz', class).

jmethod('JcClassUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcClassUtil', s, jnew, [],
    [ret(alloc('JcClassUtil', jinit_JcClassUtil, [], false))]).

jmethod('JcClassUtil', i, jinit_JcClassUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcClassUtil', s, jm_viewAll, [l_anyType, l_lineBreak],
    [ret(overload(static('JcClassUtil'), [jm_viewAll__1, jm_viewAll__2], [['?', 'T'], ['L:JcClass', 'T']], [l_anyType, l_lineBreak]))]).

jmethod('JcClassUtil', s, jm_viewAll__1, [l_anyType, l_lineBreak],
    [nop,
        if(ne(l_anyType, null), [
            ret(scall('JcClassUtil', jm_viewAll, [send(l_anyType, jm_getClass, []), l_lineBreak]))], [
            ret("Object Null")])]).

    
jmethod('JcClassUtil', s, jm_viewAll__2, [l_myClass, l_lineBreak],
    [nop,
        if(ne(l_myClass, null), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_classes, send(l_myClass, jm_getClasses, [])),
            do(send(l_stringBuffer, jm_append, [l_lineBreak])),
            do(send(l_stringBuffer, jm_append, ["Class: "])),
            do(send(l_stringBuffer, jm_append, [send(l_myClass, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [" uses "])),
            do(send(l_stringBuffer, jm_appendint, [alen(l_classes)])),
            do(send(l_stringBuffer, jm_append, [" other classes"])),
            do(send(l_stringBuffer, jm_append, [l_lineBreak])),
            do(send(l_stringBuffer, jm_append, [l_lineBreak])),
            do(send(l_stringBuffer, jm_append, ["Classes: "])),
            do(send(l_stringBuffer, jm_append, [l_lineBreak])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_classes)), [do(pre(l_index, i, 1))], [
                do(send(l_stringBuffer, jm_append, ["Class: "])),
                do(send(l_stringBuffer, jm_append, [send(idx(l_classes, l_index), jm_getName, [])])),
                do(send(l_stringBuffer, jm_append, [l_lineBreak]))]),
            do(send(l_stringBuffer, jm_append, [scall('JcInterfaceUtil', jm_viewAll, [l_myClass, l_lineBreak])])),
            do(send(l_stringBuffer, jm_append, [l_lineBreak])),
            do(send(l_stringBuffer, jm_append, [scall('JcConstructorUtil', jm_viewAll, [l_myClass, l_lineBreak])])),
            do(send(l_stringBuffer, jm_append, [l_lineBreak])),
            do(send(l_stringBuffer, jm_append, [scall('JcMethodUtil', jm_viewAll, [l_myClass, l_lineBreak])])),
            ret(send(l_stringBuffer, jm_toString, []))], [
            ret("Class Null")])]).

