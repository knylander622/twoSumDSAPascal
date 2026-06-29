{ 
    Two Sum Pascal Algorithm
    Utilizes a bubble sort for the array to be in ascending order
    Then uses two pointers to check the values and increment/decrement the left and right pointers when appropriate
    Will find the sum of values that equal the target if present
    Time Complexity: O(n^2) due to nested loops sorting the array
    Space Complexity: O(1) does not require allocating any more values/space
}
program HelloWorld;
    type
        intArr = array[0..4] of Integer;
    var
        newArr: intArr = (8, 3, -2, 5, 6);
        l, r, i, j, temp: Integer;
        target: Integer = 8;
        match: boolean = false;
    begin
        for i:= 0 to 4 do
        begin
            //newArr[i] := i;
            Writeln('newArr value at index ', i, ': ', newArr[i]);
        end;
        Writeln;
        l := 0;
        r := Length(newArr) - 1;
        Write('Original Array: [');
        for i:=0 to Length(newArr) - 2 do
        begin
            Write(newArr[i], ', ');
        end;
        Writeln(newArr[Length(newArr) - 1], ']');
        Writeln;
        //First a bubble sort before starting the two sum search
        Writeln('Beginning bubble sort parse:');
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
                    Writeln(newArr[r],']'); Writeln;
                end;
            end;
        end;
        Write('Sorted Array: [');
        for i:=0 to Length(newArr) - 2 do
        begin
            Write(newArr[i], ', ');
        end;
        Writeln(newArr[Length(newArr) - 1], ']'); Writeln;
        Writeln('Two sum algorithm calculations:');
        //Two sum via double pointers
        l := 0;
        while(l < r) do
        begin
            if(newArr[l] + newArr[r] = target) then
            begin
                Writeln;
                Writeln('Two sum found: newArr[', l, '] + newArr[', r, '] = ', newArr[l], ' + ', newArr[r], ' = ', target);
                match := true;
                break;
            end
            else if(newArr[l] + newArr[r] < target) then
            begin
                Writeln('Addition mismatch: newArr[', l, '] + newArr[', r, '] = ', newArr[l], ' + ', newArr[r], ' = ', newArr[l] + newArr[r], ' < ', target, '. Incrementing left pointer');
                Inc(l);
            end
            else if(newArr[l] + newArr[r] > target) then
            begin
                Writeln('Addition mismatch: newArr[', l, '] + newArr[', r, '] = ', newArr[l], ' + ', newArr[r], ' = ', newArr[l] + newArr[r], ' > ', target, '. Decrementing right pointer');
                Dec(r);
            end
        end;
        if(match = false) then
        begin
            Writeln('No two sum found for target value: ', target);
        end;
    end.