% Generated Code Do Not Modify

jclass('JcInterfaceCastProxy', 'JObject', ['JcInvocationHandler'], [f_anyType = null], [], 'org.allbinary.logic.java.proxy', class).

jmethod('JcInterfaceCastProxy', s, jclinit, [],
    [nop]).

    
jmethod('JcInterfaceCastProxy', s, jnew, [l_anyType],
    [ret(alloc('JcInterfaceCastProxy', jinit_JcInterfaceCastProxy, [l_anyType], false))]).

jmethod('JcInterfaceCastProxy', i, jinit_JcInterfaceCastProxy, [l_anyType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_anyType), l_anyType)]).

    
jmethod('JcInterfaceCastProxy', s, jm_newInstance, [l_anyType],
    [nop,
        ret(scall('JcProxy', jm_newProxyInstance, [send(send(l_anyType, jm_getClass, []), jm_getClassLoader, []), send(send(l_anyType, jm_getClass, []), jm_getInterfaces, []), new('JcInterfaceCastProxy', [l_anyType])]))]).

    
jmethod('JcInterfaceCastProxy', i, jm_invoke, [l_proxyObject, l_proxyMethod, l_proxyArgs],
    [nop,
        local(l_methodName, send(l_proxyMethod, jm_getName, [])),
        local(l_realMethod, send(send(fld(this, f_anyType), jm_getClass, []), jm_getMethod, [l_methodName, send(l_proxyMethod, jm_getParameterTypes, [])])),
        if(not(send(l_realMethod, jm_isAccessible, [])), [
            do(send(l_realMethod, jm_setAccessible, [true]))], []),
        ret(send(l_proxyMethod, jm_invoke, [fld(this, f_anyType), l_proxyArgs]))]).

