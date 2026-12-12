% Generated Code Do Not Modify

jclass('JcAbFileItemFactory', 'JcDefaultFileItemFactory', [], [], [], 'org.allbinary.logic.communication.http', class).

jmethod('JcAbFileItemFactory', s, jclinit, [],
    [nop,
        do(scall('JcDefaultFileItemFactory', jclinit, []))]).

    
jmethod('JcAbFileItemFactory', s, jnew, [],
    [ret(alloc('JcAbFileItemFactory', jinit_JcAbFileItemFactory, [], false))]).

jmethod('JcAbFileItemFactory', i, jinit_JcAbFileItemFactory, [],
    [nop,
        do(nv(this, 'JcDefaultFileItemFactory', jinit_JcDefaultFileItemFactory, []))]).

