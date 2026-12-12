% Generated Code Do Not Modify

jclass('JcLaptopGameInputMapping', 'JcPCGameInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcLaptopGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcPCGameInputMapping', jclinit, []))]).

jmethod('JcLaptopGameInputMapping', s, jnew, [],
    [ret(alloc('JcLaptopGameInputMapping', jinit_JcLaptopGameInputMapping, [], false))]).

jmethod('JcLaptopGameInputMapping', i, jinit_JcLaptopGameInputMapping, [],
    [do(nv(this, 'JcPCGameInputMapping', jinit_JcPCGameInputMapping, []))]).

    
jmethod('JcLaptopGameInputMapping', i, jm_getDefault, [],
    [nop,
        ret(send(new('JcLaptopDefaultGameInputMapping', []), jm_getInputMapping, []))]).

