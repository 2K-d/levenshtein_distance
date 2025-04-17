package body Levenshtein_Distance is

   type Matrix is array (Natural range <>, Natural range <>) of Natural;

   function Minimum (Element1 : Integer; Element2 : Integer) return Integer is
   begin
      if Element1 > Element2 then
         return Element2;
      else
         return Element1;
      end if;
   end Minimum;

   function Minimum (
      Element1 : Integer;
      Element2 : Integer;
      Element3 : Integer
   ) return Integer is
   begin
      return Minimum (Minimum (Element1, Element2), Element3);
   end Minimum;

   function Distance (Word1 : String; Word2 : String) return Natural is
      Distance_Matrix : Matrix (0 .. Word1'Length, 0 .. Word2'Length)
         := (others => (others => 0));
   begin
      for I in Distance_Matrix'Range (1) loop
         Distance_Matrix (I, 0) := I;
      end loop;
      for J in Distance_Matrix'Range (2) loop
         Distance_Matrix (0, J) := J;
      end loop;
      for Char1 in Word1'Range loop
         for Char2 in Word2'Range loop
            Distance_Matrix (Char1, Char2) := Minimum (
               Distance_Matrix (Char1 - 1, Char2) + 1,
               Distance_Matrix (Char1, Char2 - 1) + 1,
               Distance_Matrix (Char1 - 1, Char2 - 1) +
               (if Word1 (Char1) = Word2 (Char2) then 0 else 1)
            );
         end loop;
      end loop;
      return Distance_Matrix (Word1'Length, Word2'Length);
   end Distance;
end Levenshtein_Distance;
