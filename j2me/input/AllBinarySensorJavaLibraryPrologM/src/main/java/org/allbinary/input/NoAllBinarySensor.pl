% Generated Code Do Not Modify

jclass('JcNoAllBinarySensor', 'JcAllBinarySensor', [], [], ['instance' = null], 'org.allbinary.input', class).

jmethod('JcNoAllBinarySensor', s, jclinit, [],
    [nop,
        do(scall('JcAllBinarySensor', jclinit, [])),
        set(sf('JcNoAllBinarySensor', 'instance'), new('JcNoAllBinarySensor', []))]).

    
jmethod('JcNoAllBinarySensor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoAllBinarySensor', 'instance'))]).

    
jmethod('JcNoAllBinarySensor', s, jnew, [],
    [ret(alloc('JcNoAllBinarySensor', jinit_JcNoAllBinarySensor, [], false))]).

jmethod('JcNoAllBinarySensor', i, jinit_JcNoAllBinarySensor, [],
    [nop,
        do(nv(this, 'JcAllBinarySensor', jinit_JcAllBinarySensor, []))]).

