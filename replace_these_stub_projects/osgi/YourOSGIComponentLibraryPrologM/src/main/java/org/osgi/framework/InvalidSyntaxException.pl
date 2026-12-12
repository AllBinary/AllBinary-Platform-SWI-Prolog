% Generated Code Do Not Modify

jclass('JcInvalidSyntaxException', 'JcException', [], [], [], 'org.osgi.framework', class).

jmethod('JcInvalidSyntaxException', s, jclinit, [],
    [nop,
        do(scall('JcException', jclinit, []))]).

jmethod('JcInvalidSyntaxException', s, jnew, [],
    [ret(alloc('JcInvalidSyntaxException', jinit_JcInvalidSyntaxException, [], false))]).

jmethod('JcInvalidSyntaxException', i, jinit_JcInvalidSyntaxException, [],
    [do(nv(this, 'JcException', jinit_JcException, []))]).

