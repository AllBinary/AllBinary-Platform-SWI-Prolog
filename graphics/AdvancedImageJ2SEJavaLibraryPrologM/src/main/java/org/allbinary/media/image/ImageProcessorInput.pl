% Generated Code Do Not Modify

jclass('JcImageProcessorInput', 'JObject', [], [f_bufferedImageArray = null, f_files = null], [], 'org.allbinary.media.image', class).

jmethod('JcImageProcessorInput', s, jclinit, [],
    [nop]).

    
jmethod('JcImageProcessorInput', s, jnew, [l_files, l_bufferedImageArray],
    [ret(alloc('JcImageProcessorInput', jinit_JcImageProcessorInput, [l_files, l_bufferedImageArray], false))]).

jmethod('JcImageProcessorInput', i, jinit_JcImageProcessorInput, [l_files, l_bufferedImageArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_bufferedImageArray), l_bufferedImageArray),
        set(fld(this, f_files), l_files)]).

    
jmethod('JcImageProcessorInput', i, jm_getBufferedImageArray, [],
    [nop,
        ret(fld(this, f_bufferedImageArray))]).

    
jmethod('JcImageProcessorInput', i, jm_getFiles, [],
    [nop,
        ret(fld(this, f_files))]).

