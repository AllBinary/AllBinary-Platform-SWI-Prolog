% Generated Code Do Not Modify

jclass('JcImageComparisonResultsEvent', 'JcAllBinaryEventObject', [], [f_imageComparisonResult = null], [], 'org.allbinary.media.image.comparison', class).

jmethod('JcImageComparisonResultsEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcImageComparisonResultsEvent', s, jnew, [l_anyType, l_imageComparisonInfo],
    [ret(alloc('JcImageComparisonResultsEvent', jinit_JcImageComparisonResultsEvent, [l_anyType, l_imageComparisonInfo], false))]).

jmethod('JcImageComparisonResultsEvent', i, jinit_JcImageComparisonResultsEvent, [l_anyType, l_imageComparisonInfo],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        do(send(this, jm_setImageComparisonResult, [l_imageComparisonInfo]))]).

    
jmethod('JcImageComparisonResultsEvent', i, jm_getImageComparisonResult, [],
    [nop,
        ret(fld(this, f_imageComparisonResult))]).

    
jmethod('JcImageComparisonResultsEvent', i, jm_setImageComparisonResult, [l_imageComparisonResult],
    [nop,
        set(fld(this, f_imageComparisonResult), l_imageComparisonResult)]).

