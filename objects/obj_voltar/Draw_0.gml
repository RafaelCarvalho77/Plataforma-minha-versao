draw_self();
 //Se eu nao devo desenhar texto eu saio do evento


//Criando o meu texto do scribble
var _txt = scribble("[wave][c_red]Esc para voltar atras").starting_format("fnt_dialogo")


//Ajustando a escala
_txt = _txt.scale(0.15);


_txt = _txt.line_spacing(20);





//Desenhando o texto do scribble
_txt.draw(230,158, typist);
