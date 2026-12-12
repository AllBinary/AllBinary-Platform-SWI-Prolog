% Generated Code Do Not Modify

jclass('JcCanvasTrimUtil', 'JObject', [], [f_logUtil = null, f_stringUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcCanvasTrimUtil', s, jclinit, [],
    [nop,
        set(sf('JcCanvasTrimUtil', 'instance'), new('JcCanvasTrimUtil', []))]).

jmethod('JcCanvasTrimUtil', s, jnew, [],
    [ret(alloc('JcCanvasTrimUtil', jinit_JcCanvasTrimUtil, [], false))]).

jmethod('JcCanvasTrimUtil', i, jinit_JcCanvasTrimUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, []))]).

    
jmethod('JcCanvasTrimUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCanvasTrimUtil', 'instance'))]).

    
jmethod('JcCanvasTrimUtil', i, jm_process, [l_imageProcessorInput, l_cutCanvasFromLeftReduction, l_cutCanvasFromTopReduction, l_cutCanvasFromRightReduction, l_cutCanvasFromBottomReduction, l_visitor],
    [nop,
        local(l_bufferedImageArray, send(l_imageProcessorInput, jm_getBufferedImageArray, [])),
        local(l_subBufferedImageArray, newarr([alen(l_bufferedImageArray)], null)),
        local(l_size, alen(l_bufferedImageArray)),
        local(l_bufferedImage, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_bufferedImage, idx(l_bufferedImageArray, l_index)),
            set(idx(l_subBufferedImageArray, l_index), send(l_bufferedImage, jm_getSubimage, [l_cutCanvasFromLeftReduction, l_cutCanvasFromTopReduction, bin(i, sub, bin(i, sub, send(l_bufferedImage, jm_getWidth, []), l_cutCanvasFromLeftReduction), l_cutCanvasFromRightReduction), bin(i, sub, bin(i, sub, send(l_bufferedImage, jm_getHeight, []), l_cutCanvasFromTopReduction), l_cutCanvasFromBottomReduction)])),
            do(send(l_visitor, jm_visit, [idx(l_subBufferedImageArray, l_index), fld(fld(this, f_stringUtil), f_EMPTY_STRING), l_index]))])]).

