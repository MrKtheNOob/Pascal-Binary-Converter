program CB;
//une expression c'est la meme chose qu'un affectation ?une opération ?
//erreur sémantique: absence de primitive 
//erreur syntaxique: faute d'utilisation de primitive
uses SysUtils,StrUtils,Math;
//si une seule action pour if then pas besoin de begin end
//a = 10 ,a= -10, a=0
// sans 1er sinon 
//sans 2eme sinon
//sans sinon
function convertitPartieEntiere(input:integer):string;
var
    // number:integer;
    quotien:integer;
    reste:integer;
    resultat:string='';
    // nombreBinaire:string;
begin
writeln('____Conversion de la partie entière____');
repeat
    //divise par 2 
    quotien := input div 2;
    writeln(input,'/',2,'=',quotien);
    //garde le reste
    reste := input mod 2;
    writeln('Reste:',reste);
    //ajoute le reste (0 ou 1) au resultat 
    resultat := IntToStr(reste) + resultat ;
    //continue avec le quotien
    input := quotien;
until (quotien=0);
//return
convertitPartieEntiere := resultat;
end;



function convertitPartieDecimale(decimal:real):string;

const 
    depth:integer=5;
var 
    op:real;
    i:integer=0;
    resultat:string='';
begin
    writeln('____Conversion de la partie décimale____');
    op:=decimal;
    while (i < 5) and (Frac(op) <> 0) do // limit depth at 10
    begin
        write(op:0:depth,' * 2 = ');
        op:= op * 2;
        writeln(op:0:depth);
        resultat := resultat + IntToStr(trunc(op));// appends 0 or 1 to the result
        op := Frac(op); // inverse de trunc, conserve la partie decimal (0.quelquechose)
        i := i + 1;
    end;
    convertitPartieDecimale := resultat;
end;



var 
    input:string;
    s: string;
    inputAsNumber: real;
    code: integer;
    partieEntiere:integer;
    pDecimale:real;
    pEntiereConvertie:string;
    pDecimaleConvertie:string;
begin
    writeln('Entrer le nombre en base 10');
    readln(input);
    Val(input, inputAsNumber, code);
    if code<>0 then //<> is the same as "!=" 
        writeln('Erreur de conversion')
    else
        begin
            writeln('Nombre à convetir :',inputAsNumber:6:2);
            partieEntiere:=trunc(inputAsNumber);
            pdecimale:=inputAsNumber-partieEntiere;
            writeln('Partie entière ',partieEntiere);
            writeln('Partie décimale ',pDecimale:0:5);   

            pEntiereConvertie:=convertitPartieEntiere(partieEntiere);
            writeln('Partie entière convertie ',pEntiereConvertie);

            pDecimaleConvertie:=convertitPartieDecimale(pDecimale);
            writeln('Partie décimale convertie ',pDecimaleConvertie);
            writeln('Conversion complete : ',pEntiereConvertie+pDecimaleConvertie)
        end;
end.
    

