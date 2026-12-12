% Generated Code Do Not Modify

jclass('JcClassLoaderUtil', 'JObject', [], [], [], 'org.allbinary.logic.java.anyType.clazz.loader', class).

jmethod('JcClassLoaderUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcClassLoaderUtil', s, jnew, [],
    [ret(alloc('JcClassLoaderUtil', jinit_JcClassLoaderUtil, [], false))]).

jmethod('JcClassLoaderUtil', i, jinit_JcClassLoaderUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcClassLoaderUtil', s, jm_getName, [l_anyType],
    [nop,
        local(l_classLoader, send(send(l_anyType, jm_getClass, []), jm_getClassLoader, [])),
        if(ne(l_classLoader, null), [
            ret(cat(str("ClassLoader: "), str(send(send(l_classLoader, jm_getClass, []), jm_getName, []))))], []),
        throw(new('JcException', ["Unable to get ClassLoader"]))]).

