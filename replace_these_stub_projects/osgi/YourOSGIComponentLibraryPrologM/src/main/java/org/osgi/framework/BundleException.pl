% Generated Code Do Not Modify

jclass('JcBundleException', 'JcException', [], [], [], 'org.osgi.framework', class).

jmethod('JcBundleException', s, jclinit, [],
    [nop,
        do(scall('JcException', jclinit, []))]).

jmethod('JcBundleException', s, jnew, [],
    [ret(alloc('JcBundleException', jinit_JcBundleException, [], false))]).

jmethod('JcBundleException', i, jinit_JcBundleException, [],
    [do(nv(this, 'JcException', jinit_JcException, []))]).

