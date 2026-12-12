% Generated Code Do Not Modify

jclass('JcTwoDimensionalConstraint', 'JObject', ['JcTwoDimensionalConstraintInterface'], [f_widthSizeConstraintInterface = null, f_heightSizeConstraintInterface = null], [], 'org.allbinary.logic.control.contraints.size', class).

jmethod('JcTwoDimensionalConstraint', s, jclinit, [],
    [nop]).

    
jmethod('JcTwoDimensionalConstraint', s, jnew, [l_node],
    [ret(alloc('JcTwoDimensionalConstraint', jinit_JcTwoDimensionalConstraint, [l_node], false))]).

jmethod('JcTwoDimensionalConstraint', i, jinit_JcTwoDimensionalConstraint, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTwoDimensionalConstraint', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_heightSizeConstraintInterface))]).

    
jmethod('JcTwoDimensionalConstraint', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_widthSizeConstraintInterface))]).

    
jmethod('JcTwoDimensionalConstraint', i, jm_setHeight, [l_heightSizeConstraintInterface],
    [nop,
        set(fld(this, f_heightSizeConstraintInterface), l_heightSizeConstraintInterface)]).

    
jmethod('JcTwoDimensionalConstraint', i, jm_setWidth, [l_widthSizeConstraintInterface],
    [nop,
        set(fld(this, f_widthSizeConstraintInterface), l_widthSizeConstraintInterface)]).

