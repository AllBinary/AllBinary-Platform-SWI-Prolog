% Generated Code Do Not Modify

jclass('JcNoImageComparatorConstraints', 'JcImageComparatorConstraints', [], [], [], 'org.allbinary.input.automation.module.generic.constraints', class).

jmethod('JcNoImageComparatorConstraints', s, jclinit, [],
    [nop,
        do(scall('JcImageComparatorConstraints', jclinit, []))]).

    
jmethod('JcNoImageComparatorConstraints', s, jnew, [],
    [ret(alloc('JcNoImageComparatorConstraints', jinit_JcNoImageComparatorConstraints, [], false))]).

jmethod('JcNoImageComparatorConstraints', i, jinit_JcNoImageComparatorConstraints, [],
    [nop,
        do(nv(this, 'JcImageComparatorConstraints', jinit_JcImageComparatorConstraints, [1])),
        do(send(this, jm_setMaxNonMatchingPixelDeltas, [sf('JcInteger', 'MAX_VALUE')]))]).

    
jmethod('JcNoImageComparatorConstraints', i, jm_isColorAllowed, [l_frame, l_point, l_color],
    [nop,
        if(any([and(ne(l_point, null), not(inst(l_point, 'JcGPoint'))), and(ne(l_color, null), not(inst(l_color, 'JcColor')))]), [ret(sup(this, 'JcImageComparatorConstraints', jm_isColorAllowed, [l_frame, l_point, l_color]))], []),
        ret(true)]).

    
jmethod('JcNoImageComparatorConstraints', i, jm_isImageValid, [l_bufferedImage],
    [nop,
        ret(true)]).

