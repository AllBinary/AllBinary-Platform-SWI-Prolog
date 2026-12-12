% Generated Code Do Not Modify

jclass('JcBasicColorSetUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.color', class).

jmethod('JcBasicColorSetUtil', s, jclinit, [],
    [nop,
        set(sf('JcBasicColorSetUtil', 'instance'), new('JcBasicColorSetUtil', []))]).

    
jmethod('JcBasicColorSetUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicColorSetUtil', 'instance'))]).

    
jmethod('JcBasicColorSetUtil', s, jnew, [],
    [ret(alloc('JcBasicColorSetUtil', jinit_JcBasicColorSetUtil, [], false))]).

jmethod('JcBasicColorSetUtil', i, jinit_JcBasicColorSetUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicColorSetUtil', i, jm_setBasicColorP, [l_graphics, l_basicColor],
    [nop,
        do(send(l_graphics, jm_setColor, [send(l_basicColor, jm_intValue, [])]))]).

    
jmethod('JcBasicColorSetUtil', i, jm_setBasicColorP3, [l_graphics, l_basicColor, l_value],
    [nop,
        do(send(l_graphics, jm_setColor, [l_value]))]).

