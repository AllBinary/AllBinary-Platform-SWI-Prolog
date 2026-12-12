% Generated Code Do Not Modify

jclass('JcShaderInitializer', 'JObject', [], [f_commonStrings = null], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcShaderInitializer', s, jclinit, [],
    [nop,
        set(sf('JcShaderInitializer', 'instance'), new('JcShaderInitializer', []))]).

jmethod('JcShaderInitializer', s, jnew, [],
    [ret(alloc('JcShaderInitializer', jinit_JcShaderInitializer, [], false))]).

jmethod('JcShaderInitializer', i, jinit_JcShaderInitializer, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcShaderInitializer', s, jm_getInstance, [],
    [nop,
        ret(sf('JcShaderInitializer', 'instance'))]).

    
jmethod('JcShaderInitializer', i, jm_init, [l_gl, l_shader, l_attributeArray],
    [nop,
        ret(neg(i, 1))]).

