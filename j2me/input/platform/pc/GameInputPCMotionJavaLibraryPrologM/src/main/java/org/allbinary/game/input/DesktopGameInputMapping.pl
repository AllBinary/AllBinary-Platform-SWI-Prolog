% Generated Code Do Not Modify

jclass('JcDesktopGameInputMapping', 'JcPCGameInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcDesktopGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcPCGameInputMapping', jclinit, []))]).

jmethod('JcDesktopGameInputMapping', s, jnew, [],
    [ret(alloc('JcDesktopGameInputMapping', jinit_JcDesktopGameInputMapping, [], false))]).

jmethod('JcDesktopGameInputMapping', i, jinit_JcDesktopGameInputMapping, [],
    [do(nv(this, 'JcPCGameInputMapping', jinit_JcPCGameInputMapping, []))]).

    
jmethod('JcDesktopGameInputMapping', i, jm_getDefault, [],
    [nop,
        ret(send(new('JcDesktopDefaultGameInputMapping', []), jm_getInputMapping, []))]).

