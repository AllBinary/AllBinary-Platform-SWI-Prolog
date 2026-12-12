% Generated Code Do Not Modify

jclass('JcVectorInfo', 'JObject', [], [f_width = 0, f_height = 0, f_points = null, f_totalFrames = 0], [], 'org.allbinary.vector', class).

jmethod('JcVectorInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcVectorInfo', s, jnew, [l_width, l_height, l_points, l_totalFrames],
    [ret(alloc('JcVectorInfo', jinit_JcVectorInfo, [l_width, l_height, l_points, l_totalFrames], false))]).

jmethod('JcVectorInfo', i, jinit_JcVectorInfo, [l_width, l_height, l_points, l_totalFrames],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_width), l_width),
        set(fld(this, f_height), l_height),
        set(fld(this, f_points), l_points),
        set(fld(this, f_totalFrames), l_totalFrames)]).

    
jmethod('JcVectorInfo', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcVectorInfo', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_width), l_width)]).

    
jmethod('JcVectorInfo', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcVectorInfo', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

    
jmethod('JcVectorInfo', i, jm_getPoints, [],
    [nop,
        ret(fld(this, f_points))]).

    
jmethod('JcVectorInfo', i, jm_setPoints, [l_points],
    [nop,
        set(fld(this, f_points), l_points)]).

    
jmethod('JcVectorInfo', i, jm_getTotalFrames, [],
    [nop,
        ret(fld(this, f_totalFrames))]).

    
jmethod('JcVectorInfo', i, jm_setTotalFrames, [l_totalFrames],
    [nop,
        set(fld(this, f_totalFrames), l_totalFrames)]).

