program HelloWorld;
    type
        intArr = array[0..4] of Integer;
    var
        newArr: intArr = (4, 3, 2, 1, 0);
        l, r, i, j, temp: Integer;
        target: Integer = 5;
    begin
        for i:= 0 to 4 do
        begin
            //newArr[i] := i;
            Writeln('newArr value at index ', i, ': ', newArr[i]);
        end;
        Writeln; Writeln; Writeln;
        l := 0;
        r := Length(newArr) - 1;
        //First a bubble sort before starting the two sum search
        for i := 0 to r do
        begin
            for j := 0 to r - i - 1 do
            begin
                if (newArr[j] > newArr[j + 1]) then
                begin
                    Writeln('Swapping: ', newArr[j], ' and ', newArr[j + 1]);
                    temp := newArr[j + 1];
                    newArr[j + 1] := newArr[j];
                    newArr[j] := temp;
                    Writeln('New array post swap:');
                    Write('newArr[');
                    for l := 0 to r - 1 do
                    begin
                        Write(newArr[l], ', ');
                    end;
                    Write(newArr[r],']');
                end;
            end;
        end;
        //Two sum via double pointers
    end.