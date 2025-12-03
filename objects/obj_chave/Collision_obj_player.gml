if(other.chao == true)
{
  //Se ele ainda nao é o meu alvo
if(alvo_chave == noone)
{
    //Coloco o player no estado correto
   other.estado_pega_chave()
    //Defino o meu alvo
   alvo_chave = other.id 
    // Vou para a posiçao correta
    movendo();
    
  
    
}  
}