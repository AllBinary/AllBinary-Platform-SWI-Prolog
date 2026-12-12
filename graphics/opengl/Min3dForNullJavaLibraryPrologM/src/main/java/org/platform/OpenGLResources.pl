% Generated Code Do Not Modify

jclass('JcOpenGLResources', 'JObject', [], [], ['instance' = null], 'org.platform', class).

jmethod('JcOpenGLResources', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLResources', 'instance'), new('JcOpenGLResources', []))]).

jmethod('JcOpenGLResources', s, jnew, [],
    [ret(alloc('JcOpenGLResources', jinit_JcOpenGLResources, [], false))]).

jmethod('JcOpenGLResources', i, jinit_JcOpenGLResources, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLResources', 'instance'))]).

    
jmethod('JcOpenGLResources', i, jm_init, [],
    [nop]).

    
jmethod('JcOpenGLResources', i, jm_isExcluded, [l_name],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLResources', i, jm_getIdentifier, [l_name, l_defType, l_defPackage],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLResources', i, jm_openRawResource, [l_id],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLResources', i, jm_openRawResourceFromName, [l_resourceName],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLResources', i, jm_getResourceAsStream, [l_resourceName],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLResources', i, jm_getPackageName, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

