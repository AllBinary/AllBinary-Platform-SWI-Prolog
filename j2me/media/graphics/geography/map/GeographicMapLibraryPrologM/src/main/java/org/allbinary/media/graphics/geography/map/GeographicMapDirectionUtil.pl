% Generated Code Do Not Modify

jclass('JcGeographicMapDirectionUtil', 'JObject', [], [f_MESSAGE = null, f_ERROR = null, f_EQUAL = null], ['instance' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapDirectionUtil', s, jclinit, [],
    [nop,
        set(sf('JcGeographicMapDirectionUtil', 'instance'), new('JcGeographicMapDirectionUtil', []))]).

    
jmethod('JcGeographicMapDirectionUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGeographicMapDirectionUtil', 'instance'))]).

    
jmethod('JcGeographicMapDirectionUtil', s, jnew, [],
    [ret(alloc('JcGeographicMapDirectionUtil', jinit_JcGeographicMapDirectionUtil, [], false))]).

jmethod('JcGeographicMapDirectionUtil', i, jinit_JcGeographicMapDirectionUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MESSAGE), "Cell Position should have been cached!!!"),
        set(fld(this, f_ERROR), "Error: "),
        set(fld(this, f_EQUAL), " == ")]).

    
jmethod('JcGeographicMapDirectionUtil', i, jm_getDirectionFromCellPositionToAdjacentCellPosition, [l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition],
    [nop,
        local(l_fromColumn, send(l_fromGeographicMapCellPosition, jm_getColumn, [])),
        local(l_fromRow, send(l_fromGeographicMapCellPosition, jm_getRow, [])),
        local(l_goColumn, send(l_toGeographicMapCellPosition, jm_getColumn, [])),
        local(l_goRow, send(l_toGeographicMapCellPosition, jm_getRow, [])),
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        if(eq(bin(i, sub, l_fromColumn, 1), l_goColumn), [
            ret(fld(l_directionFactory, f_LEFT))], [
            if(eq(bin(i, add, l_fromColumn, 1), l_goColumn), [
            ret(fld(l_directionFactory, f_RIGHT))], [
            if(eq(bin(i, sub, l_fromRow, 1), l_goRow), [
            ret(fld(l_directionFactory, f_UP))], [
            if(eq(bin(i, add, l_fromRow, 1), l_goRow), [
            ret(fld(l_directionFactory, f_DOWN))], [
            if(eq(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition), [
            ret(fld(l_directionFactory, f_NO_DIRECTION))], [
            if(and(eq(l_fromRow, l_goRow), eq(l_fromColumn, l_goColumn)), [
            throw(new('JcException', [fld(this, f_MESSAGE)]))], [])])])])])]),
        ret(fld(l_directionFactory, f_NOT_BORDERED_WITH))]).

    
jmethod('JcGeographicMapDirectionUtil', i, jm_getEightDirectionFromCellPositionToAdjacentCellPosition, [l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition],
    [nop,
        local(l_fromColumn, send(l_fromGeographicMapCellPosition, jm_getColumn, [])),
        local(l_fromRow, send(l_fromGeographicMapCellPosition, jm_getRow, [])),
        local(l_goColumn, send(l_toGeographicMapCellPosition, jm_getColumn, [])),
        local(l_goRow, send(l_toGeographicMapCellPosition, jm_getRow, [])),
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        if(eq(l_fromRow, l_goRow), [
            if(eq(bin(i, sub, l_fromColumn, 1), l_goColumn), [
                ret(fld(l_directionFactory, f_LEFT))], [
                if(eq(bin(i, add, l_fromColumn, 1), l_goColumn), [
                ret(fld(l_directionFactory, f_RIGHT))], [])])], [
            if(eq(bin(i, sub, l_fromRow, 1), l_goRow), [
            if(eq(l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_UP))], []),
            if(eq(bin(i, sub, l_fromColumn, 1), l_goColumn), [
                ret(fld(l_directionFactory, f_UP_LEFT))], [
                if(eq(bin(i, add, l_fromColumn, 1), l_goColumn), [
                ret(fld(l_directionFactory, f_UP_RIGHT))], [])])], [
            if(eq(bin(i, add, l_fromRow, 1), l_goRow), [
            if(eq(l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_DOWN))], []),
            if(eq(bin(i, sub, l_fromColumn, 1), l_goColumn), [
                ret(fld(l_directionFactory, f_DOWN_LEFT))], [
                if(eq(bin(i, add, l_fromColumn, 1), l_goColumn), [
                ret(fld(l_directionFactory, f_DOWN_RIGHT))], [])])], [
            if(eq(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition), [
            ret(fld(l_directionFactory, f_NO_DIRECTION))], [
            if(and(eq(l_fromRow, l_goRow), eq(l_fromColumn, l_goColumn)), [
            throw(new('JcException', [fld(this, f_MESSAGE)]))], [])])])])]),
        ret(fld(l_directionFactory, f_NOT_BORDERED_WITH))]).

    
jmethod('JcGeographicMapDirectionUtil', i, jm_getDirectionFromCellPositionToCellPosition, [l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition],
    [nop,
        local(l_fromColumn, send(l_fromGeographicMapCellPosition, jm_getColumn, [])),
        local(l_fromRow, send(l_fromGeographicMapCellPosition, jm_getRow, [])),
        local(l_goColumn, send(l_toGeographicMapCellPosition, jm_getColumn, [])),
        local(l_goRow, send(l_toGeographicMapCellPosition, jm_getRow, [])),
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        if(cmp(gt, l_fromColumn, l_goColumn), [
            ret(fld(l_directionFactory, f_LEFT))], [
            if(cmp(lt, l_fromColumn, l_goColumn), [
            ret(fld(l_directionFactory, f_RIGHT))], [
            if(cmp(gt, l_fromRow, l_goRow), [
            ret(fld(l_directionFactory, f_UP))], [
            if(cmp(lt, l_fromRow, l_goRow), [
            ret(fld(l_directionFactory, f_DOWN))], [])])])]),
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_string, send(send(send(send(l_stringMaker, jm_append, [scall('JcCellPosition', jm_toStringCellPosition, [l_fromGeographicMapCellPosition])]), jm_append, [" == "]), jm_append, [scall('JcCellPosition', jm_toStringCellPosition, [l_toGeographicMapCellPosition])]), jm_toString, [])),
        do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
        throw(new('JcException', [send(send(send(l_stringMaker, jm_append, ["Error: "]), jm_append, [l_string]), jm_toString, [])]))]).

    
jmethod('JcGeographicMapDirectionUtil', i, jm_getEightDirectionFromCellPositionToCellPosition, [l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition],
    [nop,
        local(l_fromColumn, send(l_fromGeographicMapCellPosition, jm_getColumn, [])),
        local(l_fromRow, send(l_fromGeographicMapCellPosition, jm_getRow, [])),
        local(l_goColumn, send(l_toGeographicMapCellPosition, jm_getColumn, [])),
        local(l_goRow, send(l_toGeographicMapCellPosition, jm_getRow, [])),
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        if(eq(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition), [
            ret(fld(l_directionFactory, f_NO_DIRECTION))], [
            if(eq(l_fromRow, l_goRow), [
            if(cmp(gt, l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_LEFT))], [
                if(cmp(lt, l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_RIGHT))], [])])], [
            if(cmp(gt, l_fromRow, l_goRow), [
            if(cmp(gt, l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_UP_LEFT))], [
                if(cmp(lt, l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_UP_RIGHT))], [
                if(eq(l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_UP))], [])])])], [
            if(cmp(lt, l_fromRow, l_goRow), [
            if(cmp(gt, l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_DOWN_LEFT))], [
                if(cmp(lt, l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_DOWN_RIGHT))], [
                if(eq(l_fromColumn, l_goColumn), [
                ret(fld(l_directionFactory, f_DOWN))], [])])])], [])])])]),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_ERROR)])),
        do(send(l_stringBuffer, jm_append, [scall('JcCellPosition', jm_toStringCellPosition, [l_fromGeographicMapCellPosition])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_EQUAL)])),
        do(send(l_stringBuffer, jm_append, [scall('JcCellPosition', jm_toStringCellPosition, [l_toGeographicMapCellPosition])])),
        throw(new('JcException', [send(l_stringBuffer, jm_toString, [])]))]).

