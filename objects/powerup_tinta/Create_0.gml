
//Identificando quem é o player
alvo = noone;

//animaçao subir e descer
y_base = y;        // posição original
tempo = 0;         // contador
altura = 2;        // quanto vai subir/descer
vel = 0.05;        // velocidade da animação

//Indo para a cabeça do player
movendo = function()
{
    //Eu so rodo se somente se eu tiver um alvo
    if(!alvo) return; 
    //se eu estou sem alvo o codigo daqui para baixo nao roda
    
    //Esse codigo so roda se eu tenho alvo
    x = alvo.x
    y = alvo.y - 34
}


//Explosao de particulas
explosao = function()
{
    repeat(30)
    {
       var _part = instance_create_layer(x, y, "Efeites", obj_part_powerup);
        
        audio_play_sound(snd_powerup,0,0)
        
        _part.speed = random_range(2, 5)
        _part.direction = random_range (0, 359)
        
        //Dando um alvo para o meu alvo
        _part.alvo = alvo
        
    }
}

