% Generated Code Do Not Modify

jclass('JcBufferedImageUtil2', 'JObject', [], [f_imageUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcBufferedImageUtil2', s, jclinit, [],
    [nop,
        set(sf('JcBufferedImageUtil2', 'instance'), new('JcBufferedImageUtil2', []))]).

jmethod('JcBufferedImageUtil2', s, jnew, [],
    [ret(alloc('JcBufferedImageUtil2', jinit_JcBufferedImageUtil2, [], false))]).

jmethod('JcBufferedImageUtil2', i, jinit_JcBufferedImageUtil2, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageUtil), scall('JcImageUtil', jm_getInstance, []))]).

    
jmethod('JcBufferedImageUtil2', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBufferedImageUtil2', 'instance'))]).

    
jmethod('JcBufferedImageUtil2', i, jm_createSpriteImage, [l_bufferedImageArray],
    [nop,
        local(l_columns, alen(l_bufferedImageArray)),
        local(l_max, l_columns),
        local(l_rows, 0),
        if(cmp(lt, alen(l_bufferedImageArray), l_columns), [
            set(l_columns, alen(l_bufferedImageArray))], []),
        set(l_rows, bin(i, div, alen(l_bufferedImageArray), l_columns)),
        if(ne(bin(i, rem, alen(l_bufferedImageArray), l_columns), 0), [
            do(pre(l_rows, i, 1))], []),
        local(l_bufferedImage, send(fld(this, f_imageUtil), jm_create, [bin(i, mul, send(idx(l_bufferedImageArray, 0), jm_getWidth, [null]), l_columns), bin(i, mul, send(idx(l_bufferedImageArray, 0), jm_getHeight, [null]), l_rows)])),
        local(l_g, send(l_bufferedImage, jm_createGraphics, [])),
        local(l_columnIndex, 0),
        local(l_rowIndex, 0),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageArray)), [do(pre(l_index, i, 1))], [
            if(and(ne(bin(i, div, l_index, l_max), 0), eq(bin(i, rem, l_index, l_max), 0)), [
                do(pre(l_rowIndex, i, 1)),
                set(l_columnIndex, 0)], []),
            do(send(l_g, jm_drawImage, [idx(l_bufferedImageArray, l_index), bin(i, mul, send(idx(l_bufferedImageArray, l_index), jm_getWidth, [null]), l_columnIndex), bin(i, mul, send(idx(l_bufferedImageArray, l_index), jm_getHeight, [null]), l_rowIndex), send(idx(l_bufferedImageArray, l_index), jm_getWidth, [null]), send(idx(l_bufferedImageArray, l_index), jm_getHeight, [null]), null])),
            do(pre(l_columnIndex, i, 1))]),
        do(send(l_g, jm_dispose, [])),
        ret(l_bufferedImage)]).

