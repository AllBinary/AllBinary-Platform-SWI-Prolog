% Generated Code Do Not Modify

jclass('JcNoMotionRectangleConstraints', 'JcMotionRectangleConstraints', [], [], [], 'org.allbinary.input.automation.module.generic.constraints', class).

jmethod('JcNoMotionRectangleConstraints', s, jclinit, [],
    [nop,
        do(scall('JcMotionRectangleConstraints', jclinit, []))]).

    
jmethod('JcNoMotionRectangleConstraints', s, jnew, [],
    [ret(alloc('JcNoMotionRectangleConstraints', jinit_JcNoMotionRectangleConstraints, [], false))]).

jmethod('JcNoMotionRectangleConstraints', i, jinit_JcNoMotionRectangleConstraints, [],
    [nop,
        do(nv(this, 'JcMotionRectangleConstraints', jinit_JcMotionRectangleConstraints, [])),
        do(send(this, jm_setMinDimension, [new('JcDimension', [0, 0])])),
        do(send(this, jm_setMinArea, [0])),
        do(send(this, jm_setMaxDimension, [new('JcDimension', [sf('JcInteger', 'MAX_VALUE'), sf('JcInteger', 'MAX_VALUE')])])),
        do(send(this, jm_setMaxMotionRectangles, [sf('JcInteger', 'MAX_VALUE')]))]).

    
jmethod('JcNoMotionRectangleConstraints', i, jm_isValid, [l_frame, l_bufferedImage, l_rectangle],
    [nop,
        if(any([and(ne(l_frame, null), not(inst(l_frame, 'JcLong'))), and(ne(l_rectangle, null), not(inst(l_rectangle, 'JcRectangle')))]), [ret(sup(this, 'JcMotionRectangleConstraints', jm_isValid, [l_frame, l_bufferedImage, l_rectangle]))], []),
        ret(true)]).

