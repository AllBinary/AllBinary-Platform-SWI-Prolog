% Generated Code Do Not Modify

jclass('JcTestClientInformation', 'JcAbeClientInformation', [], [], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcTestClientInformation', s, jclinit, [],
    [nop,
        do(scall('JcAbeClientInformation', jclinit, []))]).

    
jmethod('JcTestClientInformation', s, jnew, [],
    [ret(alloc('JcTestClientInformation', jinit_JcTestClientInformation, [], false))]).

jmethod('JcTestClientInformation', i, jinit_JcTestClientInformation, [],
    [nop,
        do(nv(this, 'JcAbeClientInformation', jinit_JcAbeClientInformation, ["Test App Name", "0.0.1", "Test App Name 0.0.1", "TA"]))]).

