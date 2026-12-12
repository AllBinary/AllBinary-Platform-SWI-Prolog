% Generated Code Do Not Modify

jclass('JcShaderManagerFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcShaderManagerFactory', s, jclinit, [],
    [nop,
        set(sf('JcShaderManagerFactory', 'instance'), new('JcShaderManagerFactory', []))]).

jmethod('JcShaderManagerFactory', s, jnew, [],
    [ret(alloc('JcShaderManagerFactory', jinit_JcShaderManagerFactory, [], false))]).

jmethod('JcShaderManagerFactory', i, jinit_JcShaderManagerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcShaderManagerFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcShaderManagerFactory', 'instance'))]).

    
jmethod('JcShaderManagerFactory', i, jm_create, [],
    [nop,
        ret(scall('JcShaderManager', jm_getInstance, []))]).

