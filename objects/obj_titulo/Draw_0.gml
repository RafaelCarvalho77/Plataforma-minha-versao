draw_self();
 //Se eu nao devo desenhar texto eu saio do evento


//Criando o meu texto do scribble
var _txt = scribble("[rainbow][wave]O HOMEM TINTA").starting_format("fnt_dialogo");

//Ajustando a escala
_txt = _txt.scale(0.3);





//Desenhando o texto do scribble
_txt.draw(100,37, typist);