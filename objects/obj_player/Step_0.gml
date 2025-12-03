
pega_input()
checa_chao()
//Resolve problema do teto
//checa_teto()
movimento()
acabou_animacao()
ajusta_escala()
retorna_squash()


//Retornar o alpha brilho a zero
retorna_efeito_brilho();

//Usando o coyote
coyote_jump()

//buffer pulo
buffer_pulo()

//sprint
sprint()

//alternando o modo debug
ativa_debug()


//Rodando o meu estado
estado()

removendo_colisao_one_way()


if(keyboard_check_pressed(vk_f11))
{
    //Recolher o dado se a tela esta cheia ou nao
    var _full = window_get_fullscreen()
    
    //Deixando a tela cheia se nao esta cheia e vice versa
    window_set_fullscreen(!_full)
}


if(room = Menu or room = rm_socials)
{
    
}
else{
    if(keyboard_check_pressed(ord("R")))
{
    cria_transicao_inicial(room);
    global.chaves = 0;
}
}



show_debug_message(estado)