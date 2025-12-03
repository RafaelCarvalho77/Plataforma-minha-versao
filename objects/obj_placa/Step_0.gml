//checando se eu colidi com o player

var _player = place_meeting(x,y, obj_player)

//Se eu colidi com o player eu vou criar a minha caixa de dialogo
if(_player)
{
    //Se eu ainda nao tenho caixa de dialogo
    if(!instance_exists(caixa_dialogo))
{
    //Agora eu vou criar minha caixa de dialogo
    caixa_dialogo = instance_create_layer(x, y - 10, "Dialogo", obj_caixa_dialogo)
    //Vou avisar cqual é o texto dela
    caixa_dialogo.texto = dialogo;
}
    

}
//Se eu nao estou colidido com o player
else
{
    
    //Se eu tenho caixa de dialogo
    if(instance_exists(caixa_dialogo))
{
    caixa_dialogo.destruir = true;
    //eu destruo a caixa de dialogo
    //instance_destroy(caixa_dialogo)
    
    
}
}
