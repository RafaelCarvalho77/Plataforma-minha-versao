//Timer
timer = tempo

//Variaveis do estado
estado = noone;


contador_estado = function(_estado_destino = estado_setinha)
{
    timer--
     if(timer <= 0)
    {
       timer = tempo
       estado = _estado_destino
    }
}



#region Estados

estado_setinha = function()
{
    image_index = 0
    
    //Minha mascara de colisao volta ao normal
    mask_index = sprite_index
    contador_estado(estado_transicao_x)
    
}

estado_transicao_x = function()
{
     
    if(image_index >= 8)
    {
        estado = estado_x
    }
}

estado_x = function()
{
    image_index = 8
    
    //Quando estou no x a minha mascara de colizao vai ser o vazio
    mask_index = spr_vazio;
   contador_estado(estado_transicao_setinha)
}


estado_transicao_setinha = function()
{
    
    if(image_index >= 15)
    {
        estado = estado_setinha
    }
}

//Se o estado inicial for x eu coloco ele no estado X
if(estado_inicial == "estado_x")
{
    //Definindo o estado inical
    estado = estado_x;
}
else {
{
estado = estado_setinha
}
}


#endregion
