% Generated Code Do Not Modify

jclass('JcLicensingException', 'JcException', [], [], ['serialVersionUID' = 0], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLicensingException', s, jclinit, [],
    [nop,
        do(scall('JcException', jclinit, [])),
        set(sf('JcLicensingException', 'serialVersionUID'), 1)]).

    
jmethod('JcLicensingException', s, jnew, [],
    [ret(alloc('JcLicensingException', jinit_JcLicensingException, [], false))]).

jmethod('JcLicensingException', i, jinit_JcLicensingException, [],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, []))]).

    
jmethod('JcLicensingException', s, jnew, [l_msg],
    [ret(alloc('JcLicensingException', jinit_JcLicensingException, [l_msg], false))]).

jmethod('JcLicensingException', i, jinit_JcLicensingException, [l_msg],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, [l_msg]))]).

