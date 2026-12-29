program Console;
uses crt;

const
    UP = #38;
    DOWN = #40;
    ENTER = #13;
    ESC = #27;

var
    menuItems: array[1..7] of string;// пункты меню
    selected, n: Integer;// выбранный пункт
    ch: char;// клавиши
    running: boolean;// работа программы
    a, b, integral1, integral2, error1, error2: Real; // пределы, итеграл, итеграл численным методом, погрешность
// Отрисовка меню
procedure Menu(current: Integer);
begin
    clrscr;

    WriteLn('Меню');
    WriteLn('Используйте клавиши UP/DOWN и ENTER для выбора, ESC для выхода.');
    WriteLn('функция: F = 1*x^3+(-2)*x^2+(-3)*x+(10) || корень равен -2.');
    WriteLn;

    for var i: Integer := 1 to 7 do
        if i = current then
        begin
            TextColor(LightMagenta);
            WriteLn('> ', menuItems[i]);
        end
        else
        begin
            TextColor(White);
            WriteLn('  ', menuItems[i]);
        end;

    TextColor(White);
end;

//Ввод предела
procedure InputLimit;
begin
    clrscr;
    WriteLn('Вы выбрали: ', menuItems[selected]);
    WriteLn('Пределы интегрирования: x > -2, введите численные значения через пробел');
    repeat
        WriteLn('Ввод предела:');
        ReadLn(a, b);
        if(a < -2) or (b < -2) then
            WriteLn('Ошибка: пределы должны быть больше -2. Введите пределы снова.');
    until (a >= -2) and (b >= -2);
    if a > b then
    begin 
        var temp := a;
        a := b;
        b := temp;
    end;
    WriteLn('Пределы успешно сохранены!');
    writeLn('нажмите любую клавишу для продолжения...');
    ReadKey;
end;

//вычисление итеграла обычным методом
procedure CalculateIntegral(x1, x2: Real);
begin
    clrscr;
    WriteLn('Вы выбрали: ', menuItems[selected]);
    integral1 := (x2*x2*x2*x2)/4 - (2*x2*x2*x2)/3 - (3*x2*x2)/2 + 10*x2 - ((x1*x1*x1*x1)/4 - (2*x1*x1*x1)/3 - (3*x1*x1)/2 + 10*x1);
    WriteLn('Значение интеграла: ', integral1);
    writeLn('нажмите любую клавишу для продолжения...');
    ReadKey;
end;

//воод количесво трапеций
procedure Trapezoid;
begin
    clrscr;
    WriteLn('Вы выбрали: ', menuItems[selected]);
    WriteLn('Введи количесво трапеций');
    repeat 
        ReadLn(n);
        if n <= 0 then
            WriteLn('Значение должно быть больше 0');
    until(n > 0 );
    WriteLn('Количесво трапеций сохранено!');
    writeLn('нажмите любую клавишу для продолжения...');
    ReadKey;
end;

// Функция исходной кривой
function FunctionY(x: Real): Real;
begin
    Result := x*x*x - 2*x*x - 3*x + 10;
end;


// Вычисление интеграла методом трапеций
function NumericalMethod(var  n:Integer; a, b: Real): Real;
var
    h, sum: Real;
begin
    clrscr;

    WriteLn('Вы выбрали: ', menuItems[selected]);
    WriteLn('Вычисление интеграла методом трапеций');

    if n <= 0 then
        Result := 0
    else
    begin
        h := (b - a) / n;

        sum := (FunctionY(a) + FunctionY(b)) / 2;

        for var i := 1 to n - 1 do
            sum := sum + FunctionY(a + i * h);

        Result := h * sum;
    end;

    integral2 := Result;

    WriteLn('Значение интеграла: ', integral2:0:15);
    WriteLn;
    WriteLn('Нажмите любую клавишу для продолжения...');
    ReadKey;
end;

// Вычисление абсолютно погрешности
function CalculateError: Real;
begin
    clrscr;
    WriteLn('Вы выбрали: ', menuItems[selected]);

    error1 := Abs(integral1 - integral2);

    WriteLn('Абсолютная погрешность: ', error1:0:15);
    WriteLn;
    WriteLn('Нажмите любую клавишу для продолжения...');
    ReadKey;

    Result := error1;
end;

//вычисление относительно погрешности
function CalculateErrorOtns: Real;
begin
    clrscr;
    WriteLn('Вы выбрали: ', menuItems[selected]);

    if integral2 = 0 then
        error2 := 0
    else
        error2 := integral1/integral2*100;
    WriteLn('Абсолютная погрешность: ', error2:0:2,'%');
    WriteLn;
    WriteLn('Нажмите любую клавишу для продолжения...');
    ReadKey;

    Result := error2;
end;

begin
    // Инициализация переменных до ввода данных пользователя
    
    selected := 0;
    n := 0;
    ch := #0;
    running := false;
    a := 0;
    b := 0;
    integral1 := 0;
    integral2 := 0;
    error1 := 0;
    error2 := 0;

    // Пункты меню
    menuItems[1] := 'Ввод предела';
    menuItems[2] := 'Счёт интеграла';
    menuItems[3] := 'Количесво трапеций';
    menuItems[4] := 'Вычисление численным методом';
    menuItems[5] := 'Абсолютна погрешность';
    menuItems[6] := 'Относительная погрешность';
    menuItems[7] := 'Выход';

    selected := 1;
    running := true;

    
    while running do
    begin
        Menu(selected);

        ch := ReadKey;

        if ch = #0 then
            ch := ReadKey;

        if ch = UP then
        begin
            if selected > 1 then
                Dec(selected)
            else
                selected := 7;
        end
        else if ch = DOWN then
        begin
            if selected < 7 then
                Inc(selected)
            else
                selected := 1;
        end
        else if ch = ENTER then
        begin
            case selected of
                1: InputLimit;
                2: CalculateIntegral(a, b);
                3: Trapezoid;
                4: NumericalMethod(n, a, b);
                5: CalculateError;
                6: CalculateErrorOtns;
                7: running := false;
            end;
        end
        else if ch = ESC then
            running := false;
    end;


    clrscr;
    WriteLn('Программа завершена.');
end.