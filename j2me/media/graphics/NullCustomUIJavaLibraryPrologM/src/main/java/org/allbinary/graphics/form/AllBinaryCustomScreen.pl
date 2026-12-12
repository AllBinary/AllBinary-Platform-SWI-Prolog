% Generated Code Do Not Modify

jclass('JcAllBinaryCustomScreen', 'JcAllBinaryCustomDisplayable', [], [], [], 'org.allbinary.graphics.form', class).

jmethod('JcAllBinaryCustomScreen', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryCustomDisplayable', jclinit, []))]).

jmethod('JcAllBinaryCustomScreen', s, jnew, [],
    [ret(alloc('JcAllBinaryCustomScreen', jinit_JcAllBinaryCustomScreen, [], false))]).

jmethod('JcAllBinaryCustomScreen', i, jinit_JcAllBinaryCustomScreen, [],
    [do(nv(this, 'JcAllBinaryCustomDisplayable', jinit_JcAllBinaryCustomDisplayable, []))]).

