% Generated Code Do Not Modify

jclass('JcShaderManager', 'JObject', [], [f_commonStrings = null, f_LOAD_SHADER = null, f___VERSION__ = null, f_GL_VERTEX_SHADER = 0, f_GL_FRAGMENT_SHADER = 0], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcShaderManager', s, jclinit, [],
    [nop,
        set(sf('JcShaderManager', 'instance'), new('JcShaderManager', [neg(i, 1), neg(i, 1)]))]).

    
jmethod('JcShaderManager', s, jm_getInstance, [],
    [nop,
        ret(sf('JcShaderManager', 'instance'))]).

    
jmethod('JcShaderManager', s, jnew, [l_GL_VERTEX_SHADER, l_GL_FRAGMENT_SHADER],
    [ret(alloc('JcShaderManager', jinit_JcShaderManager, [l_GL_VERTEX_SHADER, l_GL_FRAGMENT_SHADER], false))]).

jmethod('JcShaderManager', i, jinit_JcShaderManager, [l_GL_VERTEX_SHADER, l_GL_FRAGMENT_SHADER],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_LOAD_SHADER), "loadShader"),
        set(fld(this, f___VERSION__), "__VERSION__"),
        set(fld(this, f_GL_VERTEX_SHADER), l_GL_VERTEX_SHADER),
        set(fld(this, f_GL_FRAGMENT_SHADER), l_GL_FRAGMENT_SHADER)]).

    
jmethod('JcShaderManager', i, jm_load, [l_gl, l_resource, l_shaderAsStringArray, l_shaderType],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcShaderManager', i, jm_loadShader, [l_gl, l_resource, l_stringList, l_shaderType],
    [nop,
        ret(neg(i, 1))]).

