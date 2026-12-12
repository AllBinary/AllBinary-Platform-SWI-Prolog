% Generated Code Do Not Modify

jclass('JcGraphicsAnalysisUtil', 'JObject', [], [], ['MAX' = 0], 'org.allbinary.input.automation.module.game', class).

jmethod('JcGraphicsAnalysisUtil', s, jclinit, [],
    [nop,
        set(sf('JcGraphicsAnalysisUtil', 'MAX'), 122)]).

    
jmethod('JcGraphicsAnalysisUtil', s, jnew, [],
    [ret(alloc('JcGraphicsAnalysisUtil', jinit_JcGraphicsAnalysisUtil, [], false))]).

jmethod('JcGraphicsAnalysisUtil', i, jinit_JcGraphicsAnalysisUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGraphicsAnalysisUtil', s, jm_getNominator, [l_bufferedImage, l_min_x, l_max_x, l_y],
    [nop,
        for([local(l_index, send(l_max_x, jm_intValue, []))], cmp(gt, l_index, send(l_min_x, jm_intValue, [])), [set(l_index, bin(i, sub, l_index, 1))], [
            local(l_colorInteger, send(l_bufferedImage, jm_getRGB, [l_index, send(l_y, jm_intValue, [])])),
            local(l_automaticCacheInterface, scall('JcColorCacheFactory', jm_getInstance, [])),
            local(l_colorCacheable, send(l_automaticCacheInterface, jm_get, [l_colorInteger])),
            local(l_color, send(l_colorCacheable, jm_getColor, [])),
            if(and(and(cmp(lt, send(l_color, jm_getRed, []), sf('JcGraphicsAnalysisUtil', 'MAX')), cmp(lt, send(l_color, jm_getGreen, []), sf('JcGraphicsAnalysisUtil', 'MAX'))), cmp(lt, send(l_color, jm_getBlue, []), sf('JcGraphicsAnalysisUtil', 'MAX'))), [], [
                ret(conv(d, bin(i, sub, l_index, send(l_min_x, jm_intValue, []))))])]),
        ret(0.0)]).

