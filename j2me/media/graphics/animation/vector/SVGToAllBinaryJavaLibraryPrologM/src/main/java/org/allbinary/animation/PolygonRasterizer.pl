% Generated Code Do Not Modify

jclass('JcPolygonRasterizer', 'JObject', [], [], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcPolygonRasterizer', s, jclinit, [],
    [nop,
        set(sf('JcPolygonRasterizer', 'instance'), new('JcPolygonRasterizer', []))]).

jmethod('JcPolygonRasterizer', s, jnew, [],
    [ret(alloc('JcPolygonRasterizer', jinit_JcPolygonRasterizer, [], false))]).

jmethod('JcPolygonRasterizer', i, jinit_JcPolygonRasterizer, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPolygonRasterizer', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPolygonRasterizer', 'instance'))]).

    
jmethod('JcPolygonRasterizer', i, jm_getPixelBuffer, [l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height],
    [nop,
        local(l_pointCount, scall('JcPathParser', jm_parsePath, [l_svgPath, l_pathX, l_pathY, alen(l_pathX)])),
        for([local(l_i, 0)], cmp(lt, l_i, alen(l_pixelBuffer)), [do(pre(l_i, i, 1))], [
            set(idx(l_pixelBuffer, l_i), conv(i, 0xFFFFFFFF))]),
        do(send(scall('JcPolygonRasterizer', jm_getInstance, []), jm_fillPolygon, [l_pathX, l_pathY, l_pointCount, l_pixelBuffer, l_width, l_height, conv(i, 0xFFFF00FF)])),
        ret(l_pixelBuffer)]).

    
jmethod('JcPolygonRasterizer', i, jm_fillPolygon, [l_polyX, l_polyY, l_numPoints, l_buffer, l_width, l_height, l_colorRGB],
    [nop,
        if(cmp(lt, l_numPoints, 3), [
            ret], []),
        local(l_fixedPoint, scall('JcFixedPoint', jm_getInstance, [])),
        local(l_x, newarr([l_numPoints], 0)),
        local(l_y, newarr([l_numPoints], 0)),
        local(l_minY, l_height),
        local(l_maxY, 0),
        for([local(l_i, 0)], cmp(lt, l_i, l_numPoints), [do(pre(l_i, i, 1))], [
            set(idx(l_x, l_i), send(l_fixedPoint, jm_toInt, [idx(l_polyX, l_i)])),
            set(idx(l_y, l_i), send(l_fixedPoint, jm_toInt, [idx(l_polyY, l_i)])),
            if(cmp(lt, idx(l_y, l_i), l_minY), [
                set(l_minY, idx(l_y, l_i))], []),
            if(cmp(gt, idx(l_y, l_i), l_maxY), [
                set(l_maxY, idx(l_y, l_i))], [])]),
        if(cmp(lt, l_minY, 0), [
            set(l_minY, 0)], []),
        if(cmp(ge, l_maxY, l_height), [
            set(l_maxY, bin(i, sub, l_height, 1))], []),
        local(l_scanlineX, newarr([l_numPoints], 0)),
        for([local(l_scanY, l_minY)], cmp(le, l_scanY, l_maxY), [do(pre(l_scanY, i, 1))], [
            local(l_intersectCount, 0),
            for([local(l_i, 0)], cmp(lt, l_i, l_numPoints), [do(pre(l_i, i, 1))], [
                local(l_next, bin(i, rem, bin(i, add, l_i, 1), l_numPoints)),
                local(l_x1, idx(l_x, l_i)),
                local(l_y1, idx(l_y, l_i)),
                local(l_x2, idx(l_x, l_next)),
                local(l_y2, idx(l_y, l_next)),
                if(or(and(cmp(lt, l_y1, l_scanY), cmp(ge, l_y2, l_scanY)), and(cmp(lt, l_y2, l_scanY), cmp(ge, l_y1, l_scanY))), [
                    if(ne(l_y2, l_y1), [
                        local(l_interX, bin(i, add, l_x1, bin(i, div, bin(i, mul, bin(i, sub, l_scanY, l_y1), bin(i, sub, l_x2, l_x1)), bin(i, sub, l_y2, l_y1)))),
                        set(idx(l_scanlineX, post(l_intersectCount, i, 1)), l_interX)], [])], [])]),
            for([local(l_i, 0)], cmp(lt, l_i, bin(i, sub, l_intersectCount, 1)), [do(pre(l_i, i, 1))], [
                for([local(l_j, bin(i, add, l_i, 1))], cmp(lt, l_j, l_intersectCount), [do(pre(l_j, i, 1))], [
                    if(cmp(gt, idx(l_scanlineX, l_i), idx(l_scanlineX, l_j)), [
                        local(l_temp, idx(l_scanlineX, l_i)),
                        set(idx(l_scanlineX, l_i), idx(l_scanlineX, l_j)),
                        set(idx(l_scanlineX, l_j), l_temp)], [])])]),
            for([local(l_i, 0)], cmp(lt, l_i, l_intersectCount), [set(l_i, bin(i, add, l_i, 2))], [
                if(cmp(ge, bin(i, add, l_i, 1), l_intersectCount), [
                    break], []),
                local(l_startX, idx(l_scanlineX, l_i)),
                local(l_endX, idx(l_scanlineX, bin(i, add, l_i, 1))),
                if(cmp(lt, l_startX, 0), [
                    set(l_startX, 0)], []),
                if(cmp(ge, l_endX, l_width), [
                    set(l_endX, bin(i, sub, l_width, 1))], []),
                local(l_rowOffset, bin(i, mul, l_scanY, l_width)),
                for([local(l_pixelX, l_startX)], cmp(le, l_pixelX, l_endX), [do(pre(l_pixelX, i, 1))], [
                    set(idx(l_buffer, bin(i, add, l_rowOffset, l_pixelX)), l_colorRGB)])])])]).

    
jmethod('JcPolygonRasterizer', i, jm_main, [l_args],
    [nop,
        local(l_width, 100),
        local(l_height, 100),
        local(l_pathX, newarr([200], 0)),
        local(l_pathY, newarr([200], 0)),
        local(l_pixelBuffer, newarr([bin(i, mul, l_width, l_height)], 0)),
        local(l_svgPath, "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"),
        do(send(scall('JcPolygonRasterizer', jm_getInstance, []), jm_getPixelBuffer, [l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height]))]).

