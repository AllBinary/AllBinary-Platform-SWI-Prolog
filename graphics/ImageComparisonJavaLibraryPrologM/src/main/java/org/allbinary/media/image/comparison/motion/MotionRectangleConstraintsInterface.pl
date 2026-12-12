% Generated Code Do Not Modify

jclass('JcMotionRectangleConstraintsInterface', 'JObject', [], [], [], 'org.allbinary.media.image.comparison.motion', interface).

jmethod('JcMotionRectangleConstraintsInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionRectangleConstraintsInterface', i, jm_getMaxMotionRectangles, [],
    [abstract('JcMotionRectangleConstraintsInterface.getMaxMotionRectangles')]).

    
jmethod('JcMotionRectangleConstraintsInterface', i, jm_getMinDimension, [],
    [abstract('JcMotionRectangleConstraintsInterface.getMinDimension')]).

    
jmethod('JcMotionRectangleConstraintsInterface', i, jm_getMinArea, [],
    [abstract('JcMotionRectangleConstraintsInterface.getMinArea')]).

    
jmethod('JcMotionRectangleConstraintsInterface', i, jm_getMaxDimension, [],
    [abstract('JcMotionRectangleConstraintsInterface.getMaxDimension')]).

    
jmethod('JcMotionRectangleConstraintsInterface', i, jm_isTooSmall, [l_rectangle],
    [abstract('JcMotionRectangleConstraintsInterface.isTooSmall')]).

    
jmethod('JcMotionRectangleConstraintsInterface', i, jm_isAreaTooSmall, [l_rectangle],
    [abstract('JcMotionRectangleConstraintsInterface.isAreaTooSmall')]).

    
jmethod('JcMotionRectangleConstraintsInterface', i, jm_isTooBig, [l_rectangle],
    [abstract('JcMotionRectangleConstraintsInterface.isTooBig')]).

    
jmethod('JcMotionRectangleConstraintsInterface', i, jm_isValid, [l_frame, l_bufferedImage, l_rectangle],
    [abstract('JcMotionRectangleConstraintsInterface.isValid')]).

