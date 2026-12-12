% Generated Code Do Not Modify

jclass('JcRaceTracksPathPrinter', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTracksPathPrinter', s, jclinit, [],
    [nop]).

jmethod('JcRaceTracksPathPrinter', s, jnew, [],
    [ret(alloc('JcRaceTracksPathPrinter', jinit_JcRaceTracksPathPrinter, [], false))]).

jmethod('JcRaceTracksPathPrinter', i, jinit_JcRaceTracksPathPrinter, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRaceTracksPathPrinter', i, jm_printPath, [l_list],
    [nop,
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_anyType, send(l_list, jm_get, [l_index])),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(new('JcStringMaker', []), jm_append, ["pathList.add(cellPositionFactory.getInstance"]), jm_append, [send(l_anyType, jm_toString, [])]), jm_append, [");"]), jm_toString, []), this, "printPath"]))])]).

    
jmethod('JcRaceTracksPathPrinter', i, jm_printPaths, [l_list],
    [nop,
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(rt(println, [str(send(send(send(send(new('JcStringMaker', []), jm_append, [" Path "]), jm_appendint, [l_index]), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)]), jm_toString, []))])),
            do(send(this, jm_printPath, [send(l_list, jm_get, [l_index])]))])]).

