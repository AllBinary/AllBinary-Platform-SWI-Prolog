% Generated Code Do Not Modify

jclass('JcImageAnalysisResults', 'JObject', [], [f_imageColorRangeResults = null, f_imageColorResults = null, f_averageAmbientLevel = 0.0], [], 'org.allbinary.media.image.analysis', class).

jmethod('JcImageAnalysisResults', s, jclinit, [],
    [nop]).

    
jmethod('JcImageAnalysisResults', s, jnew, [],
    [ret(alloc('JcImageAnalysisResults', jinit_JcImageAnalysisResults, [], false))]).

jmethod('JcImageAnalysisResults', i, jinit_JcImageAnalysisResults, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageColorRangeResults), new('JcImageColorRangeResults', [])),
        set(fld(this, f_imageColorResults), new('JcImageColorResults', []))]).

    
jmethod('JcImageAnalysisResults', i, jm_getImageColorRangeResults, [],
    [nop,
        ret(fld(this, f_imageColorRangeResults))]).

    
jmethod('JcImageAnalysisResults', i, jm_setImageColorRangeResults, [l_imageColorRangeResults],
    [nop,
        set(fld(this, f_imageColorRangeResults), l_imageColorRangeResults)]).

    
jmethod('JcImageAnalysisResults', i, jm_getAverageAmbientLevel, [],
    [nop,
        ret(fld(this, f_averageAmbientLevel))]).

    
jmethod('JcImageAnalysisResults', i, jm_setAverageAmbientLevel, [l_averageAmbientLevel],
    [nop,
        set(fld(this, f_averageAmbientLevel), l_averageAmbientLevel)]).

    
jmethod('JcImageAnalysisResults', i, jm_getImageColorResults, [],
    [nop,
        ret(fld(this, f_imageColorResults))]).

    
jmethod('JcImageAnalysisResults', i, jm_setImageColorResults, [l_imageColorResults],
    [nop,
        set(fld(this, f_imageColorResults), l_imageColorResults)]).

