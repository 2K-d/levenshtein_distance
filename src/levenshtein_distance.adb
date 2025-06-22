package body Levenshtein_Distance is
   function Distance (Word1 : String; Word2 : String) return Natural is
      Distance_Matrix : array (0 .. Word1'Length, 0 .. Word2'Length) of Natural;
   begin
      for I in Distance_Matrix'Range (1) loop
         Distance_Matrix (I, 0) := I;
      end loop;
      for J in Distance_Matrix'Range (2) loop
         Distance_Matrix (0, J) := J;
      end loop;
      for J in Word2'Range loop
         for I in Word1'Range loop
            if Word1 (I) = Word2 (J) then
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
   begin
      return 1.0 - (Float (Distance (Word1, Word2)) / Float (Word1'Length + Word2'Length));
   end Ratio;
end Levenshtein_Distance;
