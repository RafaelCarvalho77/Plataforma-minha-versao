draw_sprite_ext(spr_chave, image_index, 11, 9, image_xscale * 3, image_yscale * 3, image_angle,image_blend, image_alpha)

draw_set_font(fn_game)
draw_text(50, 5,string(global.chaves))
draw_set_font(-1) 

