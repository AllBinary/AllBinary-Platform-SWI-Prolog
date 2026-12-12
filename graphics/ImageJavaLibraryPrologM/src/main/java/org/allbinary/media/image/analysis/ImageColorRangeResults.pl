% Generated Code Do Not Modify

jclass('JcImageColorRangeResults', 'JObject', [], [f_colorRangeInterface = null, f_matchingPixelsChecked = 0, f_totalPixelsChecked = 0], [], 'org.allbinary.media.image.analysis', class).

jmethod('JcImageColorRangeResults', s, jclinit, [],
    [nop]).

    
jmethod('JcImageColorRangeResults', s, jnew, [],
    [ret(alloc('JcImageColorRangeResults', jinit_JcImageColorRangeResults, [], false))]).

jmethod('JcImageColorRangeResults', i, jinit_JcImageColorRangeResults, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setColorRangeInterface, [new('JcColorRange', [])]))]).

    
jmethod('JcImageColorRangeResults', i, jm_getColorRangeInterface, [],
    [nop,
        ret(fld(this, f_colorRangeInterface))]).

    
jmethod('JcImageColorRangeResults', i, jm_setColorRangeInterface, [l_colorRangeInterface],
    [nop,
        set(fld(this, f_colorRangeInterface), l_colorRangeInterface)]).

    
jmethod('JcImageColorRangeResults', i, jm_getMatchingPixelsChecked, [],
    [nop,
        ret(fld(this, f_matchingPixelsChecked))]).

    
jmethod('JcImageColorRangeResults', i, jm_setMatchingPixelsChecked, [l_matchingPixelsChecked],
    [nop,
        set(fld(this, f_matchingPixelsChecked), l_matchingPixelsChecked)]).

    
jmethod('JcImageColorRangeResults', i, jm_addMatchingPixelsChecked, [],
    [nop,
        do(pre(fld(this, f_matchingPixelsChecked), l, 1))]).

    
jmethod('JcImageColorRangeResults', i, jm_getTotalPixelsChecked, [],
    [nop,
        ret(fld(this, f_totalPixelsChecked))]).

    
jmethod('JcImageColorRangeResults', i, jm_addTotalPixelsChecked, [],
    [nop,
        do(pre(fld(this, f_totalPixelsChecked), l, 1))]).

    
jmethod('JcImageColorRangeResults', i, jm_setTotalPixelsChecked, [l_totalPixelsChecked],
    [nop,
        set(fld(this, f_totalPixelsChecked), l_totalPixelsChecked)]).

    
jmethod('JcImageColorRangeResults', i, jm_getPercent, [],
    [nop,
        ret(bin(d, div, conv(d, send(this, jm_getMatchingPixelsChecked, [])), conv(d, send(this, jm_getTotalPixelsChecked, []))))]).

