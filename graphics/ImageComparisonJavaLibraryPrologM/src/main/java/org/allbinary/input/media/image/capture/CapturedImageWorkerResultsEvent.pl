% Generated Code Do Not Modify

jclass('JcCapturedImageWorkerResultsEvent', 'JcAllBinaryEventObject', [], [f_frame = null, f_bufferedImage = null], [], 'org.allbinary.input.media.image.capture', class).

jmethod('JcCapturedImageWorkerResultsEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcCapturedImageWorkerResultsEvent', s, jnew, [l_anyType, l_frame, l_bufferedImage],
    [ret(alloc('JcCapturedImageWorkerResultsEvent', jinit_JcCapturedImageWorkerResultsEvent, [l_anyType, l_frame, l_bufferedImage], false))]).

jmethod('JcCapturedImageWorkerResultsEvent', i, jinit_JcCapturedImageWorkerResultsEvent, [l_anyType, l_frame, l_bufferedImage],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_frame), l_frame),
        do(send(this, jm_setBufferedImage, [l_bufferedImage]))]).

    
jmethod('JcCapturedImageWorkerResultsEvent', i, jm_getBufferedImage, [],
    [nop,
        ret(fld(this, f_bufferedImage))]).

    
jmethod('JcCapturedImageWorkerResultsEvent', i, jm_setBufferedImage, [l_bufferedImage],
    [nop,
        set(fld(this, f_bufferedImage), l_bufferedImage)]).

    
jmethod('JcCapturedImageWorkerResultsEvent', i, jm_getFrame, [],
    [nop,
        ret(fld(this, f_frame))]).

