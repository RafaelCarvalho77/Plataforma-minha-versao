function screenshake (_treme = 0)
{
	//checando se a instancia do obj screenshake existe
	if(instance_exists(obj_screenshake))
	{
		//Checando se o valor de treme atual é maior do que obj screenshake
		//acesar o obj diretamente
		with(obj_screenshake)
		{
		//meu codigo vai rodar dentro desse objeto
		//se o treme novo for maior do que eu estou tremendo
		//ai eu mudo o valor dele caso contrario n faço nd
		if(_treme > treme)
		{
			treme = _treme;
		}
	
	}
	
	}
}