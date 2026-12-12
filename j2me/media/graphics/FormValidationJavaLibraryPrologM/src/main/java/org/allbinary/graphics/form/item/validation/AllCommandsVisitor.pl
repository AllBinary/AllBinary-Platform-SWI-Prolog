% Generated Code Do Not Modify

jclass('JcAllCommandsVisitor', 'JcVisitor', [], [], [], 'org.allbinary.graphics.form.item.validation', class).

jmethod('JcAllCommandsVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcAllCommandsVisitor', s, jnew, [],
    [ret(alloc('JcAllCommandsVisitor', jinit_JcAllCommandsVisitor, [], false))]).

jmethod('JcAllCommandsVisitor', i, jinit_JcAllCommandsVisitor, [],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, []))]).

    
jmethod('JcAllCommandsVisitor', i, jm_visit, [l_anyType],
    [nop,
        ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))]).

