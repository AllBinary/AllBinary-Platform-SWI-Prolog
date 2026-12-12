% Generated Code Do Not Modify

jclass('JcLoadedShaderManager', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcLoadedShaderManager', s, jclinit, [],
    [nop,
        set(sf('JcLoadedShaderManager', 'instance'), new('JcShaderManager', [neg(i, 1), neg(i, 1)]))]).

jmethod('JcLoadedShaderManager', s, jnew, [],
    [ret(alloc('JcLoadedShaderManager', jinit_JcLoadedShaderManager, [], false))]).

jmethod('JcLoadedShaderManager', i, jinit_JcLoadedShaderManager, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLoadedShaderManager', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLoadedShaderManager', 'instance'))]).

