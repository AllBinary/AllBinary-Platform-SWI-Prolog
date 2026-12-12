% Generated Code Do Not Modify

jclass('JcSimpleShaderInitializer', 'JcShaderInitializer', [], [], ['instanceC' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcSimpleShaderInitializer', s, jclinit, [],
    [nop,
        do(scall('JcShaderInitializer', jclinit, [])),
        set(sf('JcSimpleShaderInitializer', 'instanceC'), new('JcSimpleShaderInitializer', []))]).

jmethod('JcSimpleShaderInitializer', s, jnew, [],
    [ret(alloc('JcSimpleShaderInitializer', jinit_JcSimpleShaderInitializer, [], false))]).

jmethod('JcSimpleShaderInitializer', i, jinit_JcSimpleShaderInitializer, [],
    [do(nv(this, 'JcShaderInitializer', jinit_JcShaderInitializer, []))]).

    
jmethod('JcSimpleShaderInitializer', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSimpleShaderInitializer', 'instanceC'))]).

