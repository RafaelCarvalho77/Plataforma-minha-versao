

//if(other.chao == true)
//instance_destroy(id)
//avisando que o player é o meu alvo

if(other.chao == true)
{
  //Se ele ainda nao é o meu alvo
if(alvo == noone)
{
    //Coloco o player no estado correto
   other.estado_pega_powerup() 
    //Defino o meu alvo
   alvo = other.id 
    // Vou para a posiçao correta
    movendo();
    
    explosao();
    other.poder = true
    
}  
}



