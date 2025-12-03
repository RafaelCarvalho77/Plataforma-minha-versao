
//Menu vai ter 3 opçoes
//Jogar

//Tutorial

//Sair

//Criando um array para as opçoes do menu

menu = ["Jogar", "Socials", "Sair"]

atual = 0

margem = 40

controla_menu = function()
{
	//Sempre que apertar S ou setinha para baixo, eu desço no menu
	if(keyboard_check_pressed(ord("S")) or keyboard_check_pressed(vk_down))
	{
		atual++
		
		//sons(sfx_zap, .1)
	
		margem = 0
	}

	//Sempre que apertar W ou setinha para cima, eu subo no menu

	if(keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_up))
	{
		atual--
		
		//sons(sfx_zap, .1)
	
		margem = 0

	}

	//Limitar o movimento no menu

	atual = clamp(atual,0,array_length(menu)-1)

	margem = lerp(margem, 40, .1)
	
	//Checando se a pessoa apertou enter
	if(keyboard_check_pressed(vk_enter))
	{
		ativa_menu()
        
	}
	
ativa_menu = function()
{
	//fazendo o menu funcionar
	switch(atual)
	{
		//Jogar
		case 0:
			//chamando a sequencia 1
			//layer_sequence_create("sq_transicao", 144, 256, sq_transicao_menu1)
            cria_transicao_inicial(rm_tutorial_1)
			//global.destino = rm_playground
            
			
			//Esta tendo transisacao
			global.transicao = true;
		break;
		
		//Tutorial
		case 1:
			//chamando a sequencia 1
			//layer_sequence_create("sq_transicao", 144, 256, sq_transicao1)
			cria_transicao_inicial(rm_socials)
			
			global.transicao = true;
			
		
		break;
		
		//Sair
		case 2:
			//Fechando o jogo
			game_end()
		break;
		
	}
}

desenha_menu = function()
{
		//Definindo a fonte
	draw_set_font(fnt_titulo);

	var _meio_telay = display_get_gui_height() / 2;
	var _meio_telax = display_get_gui_width() / 2;

	//alinhado o texto
	draw_set_valign(1)
   
	//pegando a altura da fonte
	var _alt = string_height("I")

	//Desenhando a opçao de jogar no meu menu


	//Usando um laço de repitiçao para desenhar todas as opçoes do menu
	//laço de repetiçao for usa um indice, uma condiçao de repetiçao e uma açao
	//Meu indicie começa com 0
	//Minha condiçao é enquanto o meu I for menor que 3
	//ao repetir ele vai aumentar o valor do i em 1
	for (var i = 0; i < array_length(menu); i++)
	{
		//Variavel da cor do texto
		var _cor = c_white;
	
		//Variavel da margem
		var _marg = 0;
	
		//Vou avisar para ele que a opçao atual fica na cor vermelha
		//cheando se o I é igual a minha opçao atual
		if( i == atual)
		{
			_cor = c_red
			_marg = margem
		}
	
		//Desenha o texto referente ao i
		draw_set_color(_cor);
		draw_text(_meio_telax - 50 + _marg, _meio_telay + i * _alt - 50, menu[i])
		draw_set_color(-1)
	}

	draw_set_valign(0)
	//Reseta a fonte
	draw_set_font(-1)


}
}