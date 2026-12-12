% Generated Code Do Not Modify

jclass('JcMotionLaptopGameInputMapping', 'JcPCGameInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcMotionLaptopGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcPCGameInputMapping', jclinit, []))]).

jmethod('JcMotionLaptopGameInputMapping', s, jnew, [],
    [ret(alloc('JcMotionLaptopGameInputMapping', jinit_JcMotionLaptopGameInputMapping, [], false))]).

jmethod('JcMotionLaptopGameInputMapping', i, jinit_JcMotionLaptopGameInputMapping, [],
    [do(nv(this, 'JcPCGameInputMapping', jinit_JcPCGameInputMapping, []))]).

    
jmethod('JcMotionLaptopGameInputMapping', i, jm_getDefault, [],
    [nop,
        ret(send(new('JcMotionLaptopDefaultGameInputMapping', []), jm_getInputMapping, []))]).

