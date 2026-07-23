/// @description

matrix_set(matrix_world, matrix_build(0, 0, 0, 0, 0, 0, modelScale, modelScale, modelScale));

//Draw dragon
shader_set(sh_smf_animate);
mainInst.draw();
shader_reset();

matrix_set(matrix_world, matrix_build_identity());