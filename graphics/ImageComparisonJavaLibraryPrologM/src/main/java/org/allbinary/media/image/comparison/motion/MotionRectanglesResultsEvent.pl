% Generated Code Do Not Modify

jclass('JcMotionRectanglesResultsEvent', 'JcAllBinaryEventObject', [], [f_frame = null, f_motionRectangles = null], [], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcMotionRectanglesResultsEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcMotionRectanglesResultsEvent', s, jnew, [l_anyType, l_frame, l_motionRectangles],
    [ret(alloc('JcMotionRectanglesResultsEvent', jinit_JcMotionRectanglesResultsEvent, [l_anyType, l_frame, l_motionRectangles], false))]).

jmethod('JcMotionRectanglesResultsEvent', i, jinit_JcMotionRectanglesResultsEvent, [l_anyType, l_frame, l_motionRectangles],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_frame), l_frame),
        do(send(this, jm_setMotionRectangles, [l_motionRectangles]))]).

    
jmethod('JcMotionRectanglesResultsEvent', i, jm_getMotionRectangles, [],
    [nop,
        ret(fld(this, f_motionRectangles))]).

    
jmethod('JcMotionRectanglesResultsEvent', i, jm_setMotionRectangles, [l_motionRectangles],
    [nop,
        set(fld(this, f_motionRectangles), l_motionRectangles)]).

    
jmethod('JcMotionRectanglesResultsEvent', i, jm_getFrame, [],
    [nop,
        ret(fld(this, f_frame))]).

