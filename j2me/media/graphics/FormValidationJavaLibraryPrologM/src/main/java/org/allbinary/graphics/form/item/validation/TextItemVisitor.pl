% Generated Code Do Not Modify

jclass('JcTextItemVisitor', 'JcVisitor', [], [], [], 'org.allbinary.graphics.form.item.validation', class).

jmethod('JcTextItemVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcTextItemVisitor', s, jnew, [],
    [ret(alloc('JcTextItemVisitor', jinit_JcTextItemVisitor, [], false))]).

jmethod('JcTextItemVisitor', i, jinit_JcTextItemVisitor, [],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, []))]).

    
jmethod('JcTextItemVisitor', i, jm_visit, [l_anyType],
    [nop,
        local(l_value, l_anyType),
        if(cmp(lt, send(l_value, jm_length, []), 2), [
            ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))], [
            ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))])]).

