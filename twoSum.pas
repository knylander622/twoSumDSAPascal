program HelloWorld;
    type
        intArr = array[0..4] of Integer;
    var
        newArr: intArr;
        i: Integer;
    begin
        for i:= 0 to 4 do
        begin
            newArr[i] := i;
            Writeln('newArr value at index ', i, ': ', newArr[i]);
        end;
    end.