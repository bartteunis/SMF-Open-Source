/// @description Insert description here

#macro dbg show_debug_message

var _x = 10;
var _y = 11;
var _z = 12;
var _xdir = 1;
var _ydir = 0;
var _zdir = 0;
var _xs = 2;
var _ys = 2;
var _zs = 2;


mat1 = matrix_build(_x, _y, _z, _xdir, _ydir, _zdir, _xs, _ys, _zs);
mat2 = smf_mat_create(_x, _y, _z, _xdir, _ydir, _zdir, 0, 0, -1, _xs, _ys, _zs);

dbg("--------");
dbg(mat1);
dbg("--------");
dbg(mat2);