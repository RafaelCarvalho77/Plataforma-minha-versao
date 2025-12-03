
//tremendo a tela
//alterando a posiçao X e Y do viewport com base no valor treme

if(treme > 0.1)
{
	var _x = random_range(-treme, treme);
	var _y = random_range(-treme, treme)
	//alterando a posiçao do x do viewport
	view_set_xport(view_current, _x)
	view_set_xport(view_current, _y)
}
else // se chegar perto do zero eu zero o valor do treme
{
	treme = 0
	
	//garanto que a minha possicao da view reseta
	view_set_xport(view_current, 0)
	view_set_yport(view_current, 0)
}

//parando de tremer de pouquinho em pouqinho
treme = lerp(treme, 0, .1);

show_debug_message(treme)