% Generated Code Do Not Modify

jclass('JcInterfaceUtil', 'JObject', [], [], [], 'org.allbinary.logic.java.anyType', class).

jmethod('JcInterfaceUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcInterfaceUtil', s, jnew, [],
    [ret(alloc('JcInterfaceUtil', jinit_JcInterfaceUtil, [], false))]).

jmethod('JcInterfaceUtil', i, jinit_JcInterfaceUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInterfaceUtil', s, jm_viewAll, [l_myClass, l_lineBreak],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_interfaces, send(l_myClass, jm_getInterfaces, [])),
        do(send(l_stringBuffer, jm_append, [l_lineBreak])),
        do(send(l_stringBuffer, jm_append, ["Interfaces: "])),
        do(send(l_stringBuffer, jm_append, [l_lineBreak])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_interfaces)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, ["Interface: "])),
            do(send(l_stringBuffer, jm_append, [send(idx(l_interfaces, l_index), jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [l_lineBreak]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcInterfaceUtil', s, jm_getClass, [l_interfaceName, l_interfaces],
    [nop,
        if(and(and(ne(l_interfaceName, null), ne(l_interfaces, null)), cmp(gt, alen(l_interfaces), 0)), [
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_interfaces)), [do(pre(l_index, i, 1))], [
                if(cmp(ge, send(send(idx(l_interfaces, l_index), jm_getName, []), jm_indexOf, [l_interfaceName]), 0), [
                    ret(idx(l_interfaces, l_index))], [])])], []),
        ret(null)]).

    
jmethod('JcInterfaceUtil', s, jm_isImplemented, [l_clazz, l_anyType],
    [ret(overload(static('JcInterfaceUtil'), [jm_isImplemented__1, jm_isImplemented__2], [['L:JcClass', '?'], ['T', '?']], [l_clazz, l_anyType]))]).

jmethod('JcInterfaceUtil', s, jm_isImplemented__1, [l_clazz, l_anyType],
    [nop,
        local(l_classes, send(send(l_anyType, jm_getClass, []), jm_getInterfaces, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_classes)), [do(pre(l_index, i, 1))], [
            if(eq(send(send(l_clazz, jm_getName, []), jm_compareTo, [send(idx(l_classes, l_index), jm_getName, [])]), 0), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcInterfaceUtil', s, jm_isImplemented__2, [l_className, l_anyType],
    [nop,
        local(l_classes, send(send(l_anyType, jm_getClass, []), jm_getInterfaces, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_classes)), [do(pre(l_index, i, 1))], [
            if(eq(send(send(idx(l_classes, l_index), jm_getName, []), jm_indexOf, [l_className]), 0), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcInterfaceUtil', s, jm_isImplementedView, [l_clazz, l_anyType],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_classes, send(send(l_anyType, jm_getClass, []), jm_getInterfaces, [])),
        do(send(l_stringBuffer, jm_append, [jesc("isImplementedView: \\n")])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_classes)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, [send(l_clazz, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [" should be = "])),
            do(send(l_stringBuffer, jm_append, [send(idx(l_classes, l_index), jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [send(idx(l_classes, l_index), jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

