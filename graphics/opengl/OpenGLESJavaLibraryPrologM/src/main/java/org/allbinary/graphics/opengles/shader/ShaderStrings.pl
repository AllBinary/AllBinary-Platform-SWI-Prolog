% Generated Code Do Not Modify

jclass('JcShaderStrings', 'JObject', [], [f_NO_PROGRAM_HANDLE = null, f_UNIFORM_BLOCK_HANDLE = null, f_UNIFORM_HANDLE = null, f_UNIFORM_ATTRIBUTE_HANDLE = null], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcShaderStrings', s, jclinit, [],
    [nop,
        set(sf('JcShaderStrings', 'instance'), new('JcShaderStrings', []))]).

jmethod('JcShaderStrings', s, jnew, [],
    [ret(alloc('JcShaderStrings', jinit_JcShaderStrings, [], false))]).

jmethod('JcShaderStrings', i, jinit_JcShaderStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NO_PROGRAM_HANDLE), "No program handle"),
        set(fld(this, f_UNIFORM_BLOCK_HANDLE), "Uniform Block Handle: "),
        set(fld(this, f_UNIFORM_HANDLE), "Uniform Handle: "),
        set(fld(this, f_UNIFORM_ATTRIBUTE_HANDLE), "Uniform Attribute Handle: ")]).

    
jmethod('JcShaderStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcShaderStrings', 'instance'))]).

