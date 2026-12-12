% Generated Code Do Not Modify

jclass('JcShader', 'JObject', [], [f_shaderName = null, f_shaderStringList = null, f_shaderAsString = null, f_shaderHandle = 0], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcShader', s, jclinit, [],
    [nop]).

jmethod('JcShader', s, jnew, [],
    [ret(alloc('JcShader', jinit_JcShader, [], false))]).

jmethod('JcShader', i, jinit_JcShader, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_shaderName), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_shaderStringList), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        set(fld(this, f_shaderAsString), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

