% Generated Code Do Not Modify

jclass('JcCanvasExpandUtil', 'JObject', [], [f_logUtil = null, f_stringUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcCanvasExpandUtil', s, jclinit, [],
    [nop,
        set(sf('JcCanvasExpandUtil', 'instance'), new('JcCanvasExpandUtil', []))]).

jmethod('JcCanvasExpandUtil', s, jnew, [],
    [ret(alloc('JcCanvasExpandUtil', jinit_JcCanvasExpandUtil, [], false))]).

jmethod('JcCanvasExpandUtil', i, jinit_JcCanvasExpandUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, []))]).

    
jmethod('JcCanvasExpandUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCanvasExpandUtil', 'instance'))]).

    
jmethod('JcCanvasExpandUtil', i, jm_process, [l_imageProcessorInput, l_increaseX, l_increaseY, l_visitor],
    [nop,
        local(l_imageUtil, scall('JcImageUtil', jm_getInstance, [])),
        local(l_bufferedImageArray, send(l_imageProcessorInput, jm_getBufferedImageArray, [])),
        local(l_subBufferedImageArray, newarr([alen(l_bufferedImageArray)], null)),
        local(l_size, alen(l_bufferedImageArray)),
        local(l_bufferedImage, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_bufferedImage, idx(l_bufferedImageArray, l_index)),
            set(idx(l_subBufferedImageArray, l_index), send(l_imageUtil, jm_createBufferedImage, [l_bufferedImage, bin(i, add, send(l_bufferedImage, jm_getWidth, []), l_increaseX), bin(i, add, send(l_bufferedImage, jm_getHeight, []), l_increaseY), false])),
            do(send(l_visitor, jm_visit, [idx(l_subBufferedImageArray, l_index), fld(fld(this, f_stringUtil), f_EMPTY_STRING), l_index]))])]).

