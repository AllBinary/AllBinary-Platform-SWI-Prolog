% Generated Code Do Not Modify

jclass('JcMotionRectangles', 'JObject', [], [f_name = null, f_rectangleVector = null, f_imageComparisonResult = null, f_MAX_PIXEL_DISTANCE_THRESHOLD = 0], [], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcMotionRectangles', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionRectangles', s, jnew, [l_name, l_imageComparisonResult],
    [ret(alloc('JcMotionRectangles', jinit_JcMotionRectangles, [l_name, l_imageComparisonResult], false))]).

jmethod('JcMotionRectangles', i, jinit_JcMotionRectangles, [l_name, l_imageComparisonResult],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MAX_PIXEL_DISTANCE_THRESHOLD), 2),
        set(fld(this, f_name), l_name),
        do(send(this, jm_setImageComparisonResult, [l_imageComparisonResult])),
        do(send(this, jm_setVector, [new('JcBasicArrayListD', [])]))]).

    
jmethod('JcMotionRectangles', i, jm_getVector, [],
    [nop,
        ret(fld(this, f_rectangleVector))]).

    
jmethod('JcMotionRectangles', i, jm_setVector, [l_rectangleVector],
    [nop,
        set(fld(this, f_rectangleVector), l_rectangleVector)]).

    
jmethod('JcMotionRectangles', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcMotionRectangles', i, jm_getImageComparisonResult, [],
    [nop,
        ret(fld(this, f_imageComparisonResult))]).

    
jmethod('JcMotionRectangles', i, jm_setImageComparisonResult, [l_imageComparisonResult],
    [nop,
        set(fld(this, f_imageComparisonResult), l_imageComparisonResult)]).

