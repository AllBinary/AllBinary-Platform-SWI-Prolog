% Generated Code Do Not Modify

jclass('JcInputImageIOInterfaceFactory', 'JObject', [], [], [], 'org.allbinary.input.media.image', class).

jmethod('JcInputImageIOInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcInputImageIOInterfaceFactory', s, jnew, [],
    [ret(alloc('JcInputImageIOInterfaceFactory', jinit_JcInputImageIOInterfaceFactory, [], false))]).

jmethod('JcInputImageIOInterfaceFactory', i, jinit_JcInputImageIOInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInputImageIOInterfaceFactory', s, jm_getInstance, [l_imageType],
    [nop,
        if(eq(l_imageType, sf('JcInputImageType', 'CAPTURE')), [
            ret(new('JcCapturedImageInputOutput', []))], [
            if(eq(l_imageType, sf('JcInputImageType', 'COMPARISON')), [
            ret(new('JcComparisonImageInputOutput', []))], [
            if(eq(l_imageType, sf('JcInputImageType', 'MOTION')), [
            ret(new('JcMotionRectanglesImageInputOutput', []))], [
            throw(new('JcException', [cat(str("No ImageIOInterface for: "), str(send(l_imageType, jm_toString, [])))]))])])])]).

