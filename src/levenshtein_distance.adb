package body Levenshtein_Distance is
   function Distance (Word1 : String; Word2 : String) return Natural is
      --  Row I and column J stand for the first I characters of Word1 and
      --  the first J of Word2, whatever the strings' own bounds are.
      Distance_Matrix : array (0 .. Word1'Length, 0 .. Word2'Length) of Natural;
   begin
      for I in Distance_Matrix'Range (1) loop
         Distance_Matrix (I, 0) := I;
      end loop;
      for J in Distance_Matrix'Range (2) loop
         Distance_Matrix (0, J) := J;
      end loop;
      for J in 1 .. Word2'Length loop
         for I in 1 .. Word1'Length loop
            if Word1 (Word1'First + (I - 1)) = Word2 (Word2'First + (J - 1)) then
               Distance_Matrix (I, J) := Distance_Matrix (I - 1, J - 1);
            else
               Distance_Matrix (I, J) :=
                  Natural'Min
                    (Natural'Min (Distance_Matrix (I - 1, J) + 1, Distance_Matrix (I, J - 1) + 1),
                     Distance_Matrix (I - 1, J - 1) + 1);
            end if;
         end loop;
      end loop;
      return Distance_Matrix (Word1'Length, Word2'Length);
   end Distance;

   function Ratio (Word1 : String; Word2 : String) return Float is
      --  In Float, so the sum of two lengths cannot overflow.
      Total : constant Float := Float (Word1'Length) + Float (Word2'Length);
   begin
      if Total = 0.0 then
         return 1.0;  --  two empty strings are identical
      end if;
      return 1.0 - Float (Distance (Word1, Word2)) / Total;
   end Ratio;
end Levenshtein_Distance;
